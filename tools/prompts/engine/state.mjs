/**
 * URL 查询状态归一化与规范化：q、category、subcategory、tag、tech、environment、sort、page。
 * 非法值安全回退到默认值，不抛异常、不保留未知参数。
 */
import { MAX_QUERY_LENGTH, SEARCH_SORTS } from './constants.mjs'
import { codePointLength } from './text.mjs'

function firstScalar(value) {
  if (Array.isArray(value)) {
    const found = value.find(item => typeof item === 'string' || typeof item === 'number')
    return found === undefined ? '' : String(found)
  }
  if (typeof value === 'string') return value
  if (typeof value === 'number' && Number.isFinite(value)) return String(value)
  return ''
}

export function normalizeSearchState(raw = {}, catalog = {}) {
  const input = raw && typeof raw === 'object' ? raw : {}
  const categories = Array.isArray(catalog.categories) ? catalog.categories : []
  const tags = Array.isArray(catalog.tags) ? catalog.tags : []
  const environments = Array.isArray(catalog.environments) ? catalog.environments : []

  const categoryIds = new Set(categories.map(category => category.id))
  const tagIds = new Set(tags.map(tag => tag.id))
  const techIds = new Set(tags.filter(tag => tag.kind === 'technology').map(tag => tag.id))
  const environmentIds = new Set(environments.map(item => item.id))

  let q = firstScalar(input.q).replace(/[\u0000-\u001f\u007f]/g, ' ').trim()
  if (codePointLength(q) > MAX_QUERY_LENGTH) q = Array.from(q).slice(0, MAX_QUERY_LENGTH).join('')

  let category = firstScalar(input.category)
  if (!categoryIds.has(category)) category = 'all'

  let subcategory = firstScalar(input.subcategory)
  if (category === 'all') subcategory = ''
  else {
    const parent = categories.find(item => item.id === category)
    if (!parent || !(parent.children || []).some(child => child.id === subcategory)) subcategory = ''
  }

  let tag = firstScalar(input.tag)
  if (!tagIds.has(tag)) tag = ''

  let tech = firstScalar(input.tech)
  if (!techIds.has(tech)) tech = ''

  let environment = firstScalar(input.environment)
  if (!environmentIds.has(environment)) environment = ''

  const hasQuery = q.length > 0
  let sort = firstScalar(input.sort)
  if (!SEARCH_SORTS.includes(sort)) sort = ''
  if (!sort) sort = hasQuery ? 'relevance' : 'featured'
  if (!hasQuery && sort === 'relevance') sort = 'featured'

  const rawPage = Array.isArray(input.page) ? input.page[0] : input.page
  let page = 1
  if (typeof rawPage === 'number' && Number.isSafeInteger(rawPage)) page = rawPage
  else if (typeof rawPage === 'string' && /^\d{1,9}$/.test(rawPage.trim())) page = Number(rawPage.trim())
  if (!Number.isSafeInteger(page) || page < 1) page = 1

  return { q, category, subcategory, tag, tech, environment, sort, page }
}

/** 规范化后的 URL query：只包含非默认值，键顺序固定。 */
export function buildSearchQuery(state = {}) {
  const query = {}
  const q = typeof state.q === 'string' ? state.q.trim() : ''
  if (q) query.q = q
  if (state.category && state.category !== 'all') query.category = state.category
  if (state.subcategory) query.subcategory = state.subcategory
  if (state.tag) query.tag = state.tag
  if (state.tech) query.tech = state.tech
  if (state.environment) query.environment = state.environment
  const hasQuery = q.length > 0
  const defaultSort = hasQuery ? 'relevance' : 'featured'
  if (state.sort && state.sort !== defaultSort) query.sort = state.sort
  const page = Number(state.page)
  if (Number.isSafeInteger(page) && page > 1) query.page = String(page)
  return query
}

export function searchStateKey(state = {}) {
  const query = buildSearchQuery(state)
  const params = new URLSearchParams()
  for (const key of ['q', 'category', 'subcategory', 'tag', 'tech', 'environment', 'sort', 'page']) {
    if (query[key] !== undefined) params.set(key, query[key])
  }
  return params.toString()
}

export function hasActiveFilters(state = {}) {
  return Boolean(state.q || (state.category && state.category !== 'all') || state.subcategory || state.tag || state.tech || state.environment)
}
