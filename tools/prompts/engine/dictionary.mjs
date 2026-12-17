/**
 * 词典构造与查询分词。
 * - 专业术语/同义词/缩写/拼音采用最长匹配优先；
 * - 其余中文使用 Intl.Segmenter('zh-CN', { granularity: 'word' })，无支持时回退为二元组；
 * - 构建索引与查询使用同一套分词规则。
 */
import { normalizeText } from './text.mjs'

const stopwordCache = new WeakMap()

export function buildDictionary({ synonyms = {}, abbreviations = {}, pinyin = {}, terms = [], stopwords = [] } = {}) {
  const normalizeMap = (map) => {
    const output = {}
    for (const key of Object.keys(map).sort()) {
      const normalizedKey = normalizeText(key)
      if (!normalizedKey) continue
      const values = Array.from(new Set((map[key] || []).map(normalizeText).filter(Boolean)))
      if (values.length) output[normalizedKey] = values
    }
    return output
  }
  const termSet = new Set()
  for (const term of terms) {
    const normalized = normalizeText(term)
    if (normalized) termSet.add(normalized)
  }
  for (const map of [synonyms, abbreviations, pinyin]) {
    for (const key of Object.keys(map)) {
      const normalized = normalizeText(key)
      if (normalized) termSet.add(normalized)
    }
  }
  return {
    terms: [...termSet].sort((a, b) => b.length - a.length || a.localeCompare(b)),
    stopwords: [...new Set(stopwords.map(normalizeText).filter(Boolean))].sort(),
    synonyms: normalizeMap(synonyms),
    abbreviations: normalizeMap(abbreviations),
    pinyin: normalizeMap(pinyin),
  }
}

function stopwordSetOf(dictionary) {
  if (!dictionary || !Array.isArray(dictionary.stopwords)) return new Set()
  let cached = stopwordCache.get(dictionary.stopwords)
  if (!cached) {
    cached = new Set(dictionary.stopwords)
    stopwordCache.set(dictionary.stopwords, cached)
  }
  return cached
}

function isAsciiAlnum(char) {
  return char >= 'a' && char <= 'z' || char >= '0' && char <= '9'
}

function matchTermAt(text, index, terms) {
  for (const term of terms) {
    if (!term || !text.startsWith(term, index)) continue
    const first = term[0]
    const last = term[term.length - 1]
    const before = index > 0 ? text[index - 1] : ''
    const after = text[index + term.length] || ''
    // 英文/数字边界：java 不能命中 javascript，sql 不能命中 mysql
    if (isAsciiAlnum(first) && before && isAsciiAlnum(before)) continue
    if (isAsciiAlnum(last) && after && isAsciiAlnum(after)) continue
    return term
  }
  return ''
}

let segmenter
function getSegmenter() {
  if (segmenter !== undefined) return segmenter
  try {
    segmenter = typeof Intl !== 'undefined' && typeof Intl.Segmenter === 'function'
      ? new Intl.Segmenter('zh-CN', { granularity: 'word' })
      : null
  } catch {
    segmenter = null
  }
  return segmenter
}

function isCjk(char) {
  return /[\u3400-\u9fff\uf900-\ufaff]/.test(char)
}

function pushSegment(text, tokens) {
  const segmenterInstance = getSegmenter()
  if (segmenterInstance) {
    for (const part of segmenterInstance.segment(text)) {
      if (!part.isWordLike) continue
      const term = normalizeText(part.segment)
      if (term) tokens.push({ term, kind: 'word' })
    }
    return
  }
  // 回退：中文二元组 + 单字，英文数字原样
  const runs = text.match(/[a-z0-9]+|[\u3400-\u9fff]+/g) || []
  for (const run of runs) {
    if (isCjk(run[0])) {
      if (run.length === 1) tokens.push({ term: run, kind: 'word' })
      else for (let i = 0; i < run.length - 1; i++) tokens.push({ term: run.slice(i, i + 2), kind: 'word' })
    } else tokens.push({ term: run, kind: 'word' })
  }
}

function splitResidual(buffer, tokens) {
  const pattern = /[a-z0-9][a-z0-9+#._/-]*/g
  let cursor = 0
  let match
  while ((match = pattern.exec(buffer)) !== null) {
    if (match.index > cursor) pushSegment(buffer.slice(cursor, match.index), tokens)
    tokens.push({ term: match[0], kind: 'latin' })
    cursor = match.index + match[0].length
  }
  if (cursor < buffer.length) pushSegment(buffer.slice(cursor), tokens)
}

/**
 * 对文本分词，返回 [{ term, kind }]，保留停用词（由调用方决定是否过滤）。
 * @param {string} text 原始文本
 * @param {{ terms: string[] }} dictionary 词典（terms 已按长度降序）
 */
export function tokenizeText(text, dictionary = { terms: [] }) {
  const source = normalizeText(text)
  const terms = dictionary.terms || []
  const tokens = []
  let buffer = ''
  let index = 0
  const flush = () => {
    if (buffer) {
      splitResidual(buffer, tokens)
      buffer = ''
    }
  }
  while (index < source.length) {
    const term = matchTermAt(source, index, terms)
    if (term) {
      flush()
      tokens.push({ term, kind: 'term' })
      index += term.length
    } else {
      buffer += source[index]
      index += 1
    }
  }
  flush()
  return tokens
}

export function expandToken(term, dictionary = {}) {
  const expansions = new Set()
  for (const map of [dictionary.synonyms, dictionary.abbreviations, dictionary.pinyin]) {
    if (!map) continue
    const list = map[term]
    if (Array.isArray(list)) {
      for (const value of list) if (value && value !== term) expansions.add(value)
    }
  }
  return [...expansions]
}

/**
 * 抽取用于倒排索引的词项：词典术语 + 英文数字词 + 中文二元组/单字 + 分词结果。
 */
export function extractIndexTokens(text, dictionary, { bigrams = true } = {}) {
  const source = normalizeText(text)
  if (!source) return []
  const output = new Set()
  for (const token of tokenizeText(source, dictionary)) {
    if (token.term) output.add(token.term)
  }
  // 连续中文片段补充二元组，避免分词差异导致漏召回；正文只保留词项以控制索引体积
  if (bigrams) {
    const runs = source.match(/[\u3400-\u9fff]+/g) || []
    for (const run of runs) {
      for (let i = 0; i < run.length - 1; i++) output.add(run.slice(i, i + 2))
    }
  }
  return [...output].sort()
}

/**
 * 查询预处理：归一化、截断、分词、去停用词、去重、单跳扩展。
 * @returns {{ raw: string, normalized: string, truncated: boolean, coreTokens: {term:string, expansions:string[]}[], phraseFallback: boolean }}
 */
export function normalizeQuery(raw, dictionary = { terms: [], stopwords: [] }, { maxLength = 100, maxTokens = 20 } = {}) {
  const rawString = typeof raw === 'string' ? raw : ''
  const chars = Array.from(rawString)
  const truncated = chars.length > maxLength
  const limited = truncated ? chars.slice(0, maxLength).join('') : rawString
  const normalized = normalizeText(limited)
  if (!normalized) {
    return { raw: rawString, normalized: '', truncated, coreTokens: [], phraseFallback: false }
  }
  const stops = stopwordSetOf(dictionary)
  const seen = new Set()
  const coreTokens = []
  for (const token of tokenizeText(normalized, dictionary)) {
    const term = token.term
    if (!term || stops.has(term) || seen.has(term)) continue
    seen.add(term)
    if (coreTokens.length >= maxTokens) break
    coreTokens.push({ term, expansions: expandToken(term, dictionary) })
  }
  if (!coreTokens.length) {
    return {
      raw: rawString,
      normalized,
      truncated,
      coreTokens: [{ term: normalized, expansions: [] }],
      phraseFallback: true,
    }
  }
  return { raw: rawString, normalized, truncated, coreTokens, phraseFallback: false }
}
