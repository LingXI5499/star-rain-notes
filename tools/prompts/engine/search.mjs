/**
 * 多路召回 + 相关度排序检索：
 *   1. 精确/前缀扫描（标题、别名）；
 *   2. 倒排索引召回（术语、二元组、单字）；
 *   3. Fuse.js 逐词模糊召回（轻量字段，threshold 0.34，前 100 条）；
 *   4. 同义词/缩写/拼音单跳扩展。
 * 打分：fieldMatch 加权平均 × (0.5 + 0.5 × coverage) + 标题/别名完整匹配奖励。
 */
import Fuse from 'fuse.js'
import { FIELD_GROUPS, FIELD_LABELS, MAX_SUGGESTIONS, PAGE_SIZE } from './constants.mjs'
import { codePointLength, isAsciiOnly, normalizeText } from './text.mjs'
import { normalizeQuery } from './dictionary.mjs'
import { normalizeFieldTexts } from './indexer.mjs'

const FUSE_KEY_GROUP = {
  title: 'title',
  aliases: 'aliases',
  description: 'tasks',
  tasks: 'tasks',
  problems: 'tasks',
  tags: 'meta',
}

const cacheStore = new WeakMap()
function getCache(index) {
  let cache = cacheStore.get(index)
  if (!cache) {
    cache = { docFields: new WeakMap(), fuse: new Map(), invertedKeys: null, docMap: null }
    cacheStore.set(index, cache)
  }
  return cache
}

function fieldsOf(doc, cache) {
  let fields = cache.docFields.get(doc)
  if (!fields) {
    fields = normalizeFieldTexts(doc)
    cache.docFields.set(doc, fields)
  }
  return fields
}

export function filterDocuments(documents = [], filters = {}) {
  const { category = 'all', subcategory = '', tag = '', tech = '', environment = '' } = filters
  return documents.filter(doc => {
    if (category && category !== 'all' && doc.category !== category) return false
    if (subcategory && doc.subcategory !== subcategory) return false
    if (tag && !(doc.tags || []).includes(tag)) return false
    if (tech && !(doc.tech || []).includes(tech)) return false
    if (environment && !(doc.environment || []).includes(environment)) return false
    return true
  })
}

function containsToken(fieldText, token) {
  if (!fieldText || !token) return false
  if (!isAsciiOnly(token)) return fieldText.includes(token)
  let from = 0
  while (from <= fieldText.length - token.length) {
    const index = fieldText.indexOf(token, from)
    if (index === -1) return false
    const before = index > 0 ? fieldText[index - 1] : ''
    const after = fieldText[index + token.length] || ''
    const beforeOk = !before || !/[a-z0-9]/.test(before)
    const afterOk = !after || !/[a-z0-9]/.test(after)
    if (beforeOk && afterOk) return true
    from = index + 1
  }
  return false
}

function prefixMatch(fieldText, token) {
  if (!isAsciiOnly(token) || token.length < 2) return false
  const words = fieldText.match(/[a-z0-9][a-z0-9+#._/-]*/g) || []
  return words.some(word => word.length > token.length && word.startsWith(token))
}

function buildFuse(eligible) {
  const rows = eligible.map(doc => ({
    id: doc.id,
    title: normalizeText([doc.title, doc.titleEn].filter(Boolean).join(' ')),
    aliases: normalizeText((doc.aliases || []).join(' ')),
    description: normalizeText(doc.description),
    tasks: normalizeText((doc.tasks || []).join(' ')),
    problems: normalizeText((doc.problems || []).join(' ')),
    tags: normalizeText((doc.tagLabels || []).join(' ')),
  }))
  return new Fuse(rows, {
    keys: ['title', 'aliases', 'description', 'tasks', 'problems', 'tags'],
    includeScore: true,
    includeMatches: true,
    threshold: 0.34,
    ignoreLocation: true,
    minMatchCharLength: 2,
    shouldSort: true,
  })
}

function getFuse(index, eligible, signature, cache) {
  let fuse = cache.fuse.get(signature)
  if (!fuse) {
    fuse = buildFuse(eligible)
    cache.fuse.set(signature, fuse)
  }
  return fuse
}

function fuzzyEligibleToken(term) {
  // 短词与含特殊符号的技术词（C++、C#、.NET、Node.js）只走精确/前缀，不做模糊匹配以免误召回
  if (!/^[a-z0-9\u3400-\u9fff ]+$/.test(term)) return false
  if (/^[\x20-\x7e]+$/.test(term)) return term.length >= 4
  return codePointLength(term) >= 2
}

function fuzzyScores(index, eligible, query, signature, cache) {
  const result = new Map()
  const tokens = query.coreTokens.filter(token => token.term.length <= 64 && fuzzyEligibleToken(token.term))
  if (!tokens.length || query.phraseFallback) return result
  const fuse = getFuse(index, eligible, signature, cache)
  for (const token of tokens) {
    let hits
    try {
      hits = fuse.search(token.term, { limit: 100 })
    } catch {
      hits = []
    }
    for (const hit of hits) {
      const rawScore = typeof hit.score === 'number' ? hit.score : 1
      const quality = Math.max(0, (1 - rawScore) * 0.55)
      if (quality <= 0.08) continue
      let byDoc = result.get(hit.item.id)
      if (!byDoc) {
        byDoc = {}
        result.set(hit.item.id, byDoc)
      }
      let byToken = byDoc[token.term]
      if (!byToken) {
        byToken = {}
        byDoc[token.term] = byToken
      }
      for (const match of hit.matches || []) {
        const group = FUSE_KEY_GROUP[match.key]
        if (!group) continue
        byToken[group] = Math.max(byToken[group] || 0, quality)
      }
    }
  }
  return result
}

function invertedLookup(index, eligibleIds, query, cache) {
  const found = new Set()
  const inverted = index.inverted || {}
  if (!cache.invertedKeys) cache.invertedKeys = Object.keys(inverted).sort()
  const add = (token) => {
    const row = inverted[token]
    if (!row) return
    for (const id of Object.keys(row)) if (eligibleIds.has(id)) found.add(id)
  }
  for (const token of query.coreTokens) {
    add(token.term)
    for (const expansion of token.expansions || []) add(expansion)
    if (isAsciiOnly(token.term) && token.term.length >= 2) {
      for (const key of cache.invertedKeys) {
        if (key.length > token.term.length && key.startsWith(token.term)) add(key)
      }
    }
  }
  return found
}

function exactAndPrefixLookup(eligible, query, cache) {
  const found = new Set()
  for (const doc of eligible) {
    const fields = fieldsOf(doc, cache)
    for (const token of query.coreTokens) {
      const terms = [token.term, ...(token.expansions || [])]
      if (terms.some(term => containsToken(fields.title, term) || containsToken(fields.aliases, term) || prefixMatch(fields.title, term) || prefixMatch(fields.aliases, term))) {
        found.add(doc.id)
        break
      }
    }
  }
  return found
}

function scoreDocument(doc, query, fuzzyByToken, cache) {
  const fields = fieldsOf(doc, cache)
  const fieldMatch = {}
  const matched = new Set()
  let matchedTokens = 0
  for (const group of FIELD_GROUPS) fieldMatch[group.key] = 0
  for (const token of query.coreTokens) {
    let tokenMatched = false
    for (const group of FIELD_GROUPS) {
      const text = fields[group.key]
      let quality = 0
      if (containsToken(text, token.term)) quality = 1
      else if (prefixMatch(text, token.term)) quality = 0.8
      else {
        for (const expansion of token.expansions || []) {
          if (containsToken(text, expansion)) {
            quality = 0.65
            break
          }
        }
      }
      const fuzzy = fuzzyByToken && fuzzyByToken[token.term] && fuzzyByToken[token.term][group.key]
      if (fuzzy) quality = Math.max(quality, fuzzy)
      if (quality > 0) {
        fieldMatch[group.key] += quality
        matched.add(group.key)
        tokenMatched = true
      }
    }
    if (tokenMatched) matchedTokens += 1
  }
  if (!matchedTokens) return null
  const tokenCount = query.coreTokens.length
  const coverage = matchedTokens / tokenCount
  // 多词查询要求覆盖至少 60% 核心词，避免单个通用字/词带来伪相关结果
  if (!query.phraseFallback && tokenCount > 1 && coverage < 0.6) return null
  // 只在正文命中（弱字段）时要求全部核心词覆盖，避免随机短语被零散字词凑出伪相关
  if (!query.phraseFallback && matched.size === 1 && matched.has('body') && coverage < 1) return null
  let base = 0
  for (const group of FIELD_GROUPS) base += group.weight * (fieldMatch[group.key] / tokenCount)
  let bonus = 0
  const normalizedQuery = query.normalized
  const titleNorm = normalizeText(doc.title)
  const titleEnNorm = doc.titleEn ? normalizeText(doc.titleEn) : ''
  if (normalizedQuery === titleNorm || (titleEnNorm && normalizedQuery === titleEnNorm)) bonus += 100
  else if (codePointLength(normalizedQuery) >= 2 && (titleNorm.startsWith(normalizedQuery) || (titleEnNorm && titleEnNorm.startsWith(normalizedQuery)))) bonus += 15
  const aliasNorms = (doc.aliases || []).map(normalizeText)
  if (aliasNorms.includes(normalizedQuery)) bonus += 40
  const score = base * (0.5 + 0.5 * coverage) + bonus
  return {
    doc,
    score,
    coverage,
    matchedFields: FIELD_GROUPS.map(group => group.key).filter(key => matched.has(key)),
  }
}

function compareText(a, b) {
  return a < b ? -1 : a > b ? 1 : 0
}

function compareFeatured(a, b) {
  const fa = a.featured ? 1 : 0
  const fb = b.featured ? 1 : 0
  if (fa !== fb) return fb - fa
  if (fa && fb) {
    const oa = a.featuredOrder === null || a.featuredOrder === undefined ? Number.MAX_SAFE_INTEGER : a.featuredOrder
    const ob = b.featuredOrder === null || b.featuredOrder === undefined ? Number.MAX_SAFE_INTEGER : b.featuredOrder
    if (oa !== ob) return oa - ob
  }
  return compareText(String(b.updatedAt || ''), String(a.updatedAt || '')) || compareText(a.slug, b.slug)
}

function sortBrowse(docs, sort) {
  if (sort === 'latest') {
    return [...docs].sort((a, b) => compareText(String(b.updatedAt || ''), String(a.updatedAt || '')) || compareText(a.slug, b.slug))
  }
  return [...docs].sort(compareFeatured)
}

function sortHits(hits, sort) {
  if (sort === 'latest') {
    return hits.sort((a, b) => compareText(String(b.doc.updatedAt || ''), String(a.doc.updatedAt || '')) || b.score - a.score || compareText(a.doc.slug, b.doc.slug))
  }
  if (sort === 'featured') {
    return hits.sort((a, b) => compareFeatured(a.doc, b.doc) || b.score - a.score)
  }
  return hits.sort((a, b) => b.score - a.score
    || Number(Boolean(b.doc.featured)) - Number(Boolean(a.doc.featured))
    || compareText(String(b.doc.updatedAt || ''), String(a.doc.updatedAt || ''))
    || compareText(a.doc.slug, b.doc.slug))
}

function paginate(items, page, pageSize) {
  const total = items.length
  const pageCount = total === 0 ? 0 : Math.ceil(total / pageSize)
  const currentPage = pageCount === 0 ? 1 : Math.max(1, Math.min(Number(page) || 1, pageCount))
  const start = (currentPage - 1) * pageSize
  return { total, page: currentPage, pageSize, pageCount, items: items.slice(start, start + pageSize) }
}

/**
 * 检索入口。
 * @param {object} index search-index.json
 * @param {object} state 已归一化的 SearchState（q/category/subcategory/tag/tech/environment/sort/page）
 */
export function searchPrompts(index, state = {}) {
  const documents = Array.isArray(index?.documents) ? index.documents : []
  const cache = getCache(index)
  const normalizedState = {
    q: typeof state.q === 'string' ? state.q.trim() : '',
    category: state.category || 'all',
    subcategory: state.subcategory || '',
    tag: state.tag || '',
    tech: state.tech || '',
    environment: state.environment || '',
    sort: state.sort || (state.q && String(state.q).trim() ? 'relevance' : 'featured'),
    page: Number.isSafeInteger(Number(state.page)) && Number(state.page) > 0 ? Number(state.page) : 1,
  }
  const filters = {
    category: normalizedState.category,
    subcategory: normalizedState.subcategory,
    tag: normalizedState.tag,
    tech: normalizedState.tech,
    environment: normalizedState.environment,
  }
  const eligible = filterDocuments(documents, filters)
  const query = normalizeQuery(normalizedState.q, index?.dictionary || {})

  if (!query.coreTokens.length) {
    const browseState = { ...normalizedState, q: '' }
    const result = browsePrompts(documents, browseState)
    return { ...result, state: { ...result.state, q: normalizedState.q, page: result.page } }
  }

  const signature = [filters.category, filters.subcategory, filters.tag, filters.tech, filters.environment].join('|')
  const fuzzyMap = fuzzyScores(index, eligible, query, signature, cache)
  const eligibleIds = new Set(eligible.map(doc => doc.id))
  // 多路召回结果参与候选合并；规模在数百条以内时对全部合法候选评分，避免长尾召回被截断
  const recalled = new Set([
    ...exactAndPrefixLookup(eligible, query, cache),
    ...invertedLookup(index, eligibleIds, query, cache),
    ...fuzzyMap.keys(),
  ])
  const hits = []
  for (const doc of eligible) {
    if (!recalled.has(doc.id) && eligible.length > 500) continue
    const hit = scoreDocument(doc, query, fuzzyMap.get(doc.id), cache)
    if (hit) hits.push(hit)
  }
  const sort = normalizedState.sort === 'latest' || normalizedState.sort === 'featured' ? normalizedState.sort : 'relevance'
  const sorted = sortHits(hits, sort)
  const page = paginate(sorted.map(hit => ({ slug: hit.doc.slug, matchedFields: hit.matchedFields })), normalizedState.page, PAGE_SIZE)
  return {
    ...page,
    state: { ...normalizedState, sort, page: page.page },
    query: { normalized: query.normalized, truncated: query.truncated, tokens: query.coreTokens.map(token => token.term), phraseFallback: query.phraseFallback },
  }
}

/**
 * 无关键词浏览：只依赖目录卡片（不需要加载搜索索引）。
 * 空查询默认精选排序（featuredOrder → updatedAt → slug），latest 按 updatedAt 降序。
 */
export function browsePrompts(cards = [], state = {}) {
  const normalizedState = {
    q: '',
    category: state.category || 'all',
    subcategory: state.subcategory || '',
    tag: state.tag || '',
    tech: state.tech || '',
    environment: state.environment || '',
    sort: state.sort === 'latest' ? 'latest' : 'featured',
    page: Number.isSafeInteger(Number(state.page)) && Number(state.page) > 0 ? Number(state.page) : 1,
  }
  const eligible = filterDocuments(Array.isArray(cards) ? cards : [], normalizedState)
  const sorted = sortBrowse(eligible, normalizedState.sort)
  const page = paginate(sorted.map(doc => ({ slug: doc.slug, matchedFields: [] })), normalizedState.page, PAGE_SIZE)
  return { ...page, state: { ...normalizedState, page: page.page } }
}

/**
 * 搜索建议：复用同一检索结果，返回最多 limit 条，带真实匹配原因。
 */
export function suggestPrompts(index, q, filters = {}, limit = MAX_SUGGESTIONS) {
  const text = typeof q === 'string' ? q.trim() : ''
  if (!text) return []
  const result = searchPrompts(index, {
    q: text,
    category: filters.category || 'all',
    subcategory: filters.subcategory || '',
    tag: filters.tag || '',
    tech: filters.tech || '',
    environment: filters.environment || '',
    sort: 'relevance',
    page: 1,
  })
  const cache = getCache(index)
  if (!cache.docMap) cache.docMap = new Map((index.documents || []).map(doc => [doc.slug, doc]))
  return result.items.slice(0, limit).map(item => {
    const doc = cache.docMap.get(item.slug)
    return {
      slug: item.slug,
      title: doc?.title || item.slug,
      description: doc?.description || '',
      category: doc?.category || '',
      subcategory: doc?.subcategory || '',
      categoryLabel: doc?.categoryLabel || '',
      subcategoryLabel: doc?.subcategoryLabel || '',
      type: doc?.type || 'prompt',
      matchedFields: item.matchedFields,
      matchedLabels: item.matchedFields.map(key => FIELD_LABELS[key] || key),
    }
  })
}

export function describeMatchedFields(matchedFields = []) {
  return matchedFields.map(key => FIELD_LABELS[key] || key)
}
