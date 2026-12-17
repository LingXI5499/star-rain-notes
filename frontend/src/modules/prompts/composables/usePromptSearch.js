/**
 * usePromptSearch：提示词库列表页的 URL 状态、防抖搜索、建议与索引加载。
 * 路由 query 是唯一状态源：输入 → 防抖后 router.replace；分类/筛选/分页 → router.push。
 * 空查询直接浏览目录（不加载搜索索引）；搜索索引懒加载、失败可重试，generation 防止旧结果覆盖新结果。
 */
import { computed, onBeforeUnmount, ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useViewMode } from '../../../shared/viewMode'
import { getCatalog, loadSearchIndex, resetSearchIndexCache, PromptDataError } from '../lib/promptRepository'
import {
  MAX_SUGGESTIONS, browsePrompts, buildSearchQuery, hasActiveFilters, normalizeSearchState,
  searchPrompts, searchStateKey, suggestPrompts,
} from '../generated/engine/index.mjs'

export const RECOMMENDED_KEYWORDS = ['SQL优化', 'AI Coding', 'RAG', 'Agent', '代码审查', '接口联调', '简历优化', '会议纪要']
const DEBOUNCE_MS = 140
const catalog = getCatalog()

export function usePromptSearch() {
  const route = useRoute()
  const router = useRouter()
  const { contentPath } = useViewMode()

  const state = computed(() => normalizeSearchState(route.query, catalog))
  const input = ref(state.value.q)
  const composing = ref(false)
  const suggestions = ref([])
  const suggestOpen = ref(false)
  const activeSuggestion = ref(-1)
  const result = ref(browsePrompts(catalog.cards, state.value))
  const loading = ref(false)
  const updating = ref(false)
  const error = ref(null)

  let searchGeneration = 0
  let suggestGeneration = 0
  let debounceTimer = null
  let suggestTimer = null
  let indexLoaded = false

  const cardsBySlug = computed(() => new Map(catalog.cards.map(card => [card.slug, card])))
  const categoryById = computed(() => new Map(catalog.categories.map(category => [category.id, category])))
  const tagById = computed(() => new Map(catalog.tags.map(tag => [tag.id, tag])))
  const environmentById = computed(() => new Map(catalog.environments.map(item => [item.id, item])))
  const categoryCounts = computed(() => {
    const counts = { all: catalog.cards.length }
    for (const card of catalog.cards) counts[card.category] = (counts[card.category] || 0) + 1
    return counts
  })
  const activeFilters = computed(() => hasActiveFilters(state.value))
  const activeSubcategories = computed(() => {
    const category = categoryById.value.get(state.value.category)
    return category ? category.children : []
  })

  async function runSearch(nextState) {
    const generation = ++searchGeneration
    error.value = null
    if (!nextState.q) {
      loading.value = false
      updating.value = false
      result.value = browsePrompts(catalog.cards, nextState)
      return
    }
    if (indexLoaded) updating.value = true
    else loading.value = true
    try {
      const index = await loadSearchIndex()
      indexLoaded = true
      if (generation !== searchGeneration) return
      result.value = searchPrompts(index, nextState)
    } catch (failure) {
      if (generation !== searchGeneration) return
      const failureError = failure instanceof PromptDataError ? failure : new PromptDataError('LOAD_FAILED', '搜索索引加载失败，请重试')
      error.value = { code: failureError.code, message: failureError.message }
    } finally {
      if (generation === searchGeneration) {
        loading.value = false
        updating.value = false
      }
    }
  }

  function closeSuggestions() {
    suggestOpen.value = false
    activeSuggestion.value = -1
    clearTimeout(suggestTimer)
  }

  const ALLOWED_QUERY_KEYS = ['q', 'category', 'subcategory', 'tag', 'tech', 'environment', 'sort', 'page']
  function queryNeedsCleanup(query, normalizedState) {
    const built = buildSearchQuery(normalizedState)
    const keys = Object.keys(query || {})
    if (keys.some(key => !ALLOWED_QUERY_KEYS.includes(key))) return true
    for (const key of keys) {
      const raw = Array.isArray(query[key]) ? query[key][0] : query[key]
      if (String(raw ?? '') !== String(built[key] ?? '')) return true
    }
    return false
  }

  watch(() => route.query, () => {
    if (!composing.value && input.value !== state.value.q) input.value = state.value.q
    closeSuggestions()
    suggestions.value = []
    if (queryNeedsCleanup(route.query, state.value)) {
      // 非法/多余参数安全归一化并清理 URL，避免无效筛选状态残留
      router.replace({ path: contentPath('/prompts'), query: buildSearchQuery(state.value) })
      return
    }
    void runSearch(state.value)
  }, { immediate: true, deep: true })

  function commitQuery() {
    clearTimeout(debounceTimer)
    const nextQ = input.value.replace(/[\u0000-\u001f\u007f]/g, ' ').trim()
    const raw = { ...route.query, page: undefined }
    if (nextQ) raw.q = nextQ
    else delete raw.q
    const next = normalizeSearchState(raw, catalog)
    if (!composing.value && input.value !== next.q) input.value = next.q
    if (searchStateKey(next) === searchStateKey(state.value)) return
    router.replace({ path: contentPath('/prompts'), query: buildSearchQuery(next) })
  }

  function scheduleCommit() {
    clearTimeout(debounceTimer)
    debounceTimer = setTimeout(() => {
      if (!composing.value) commitQuery()
    }, DEBOUNCE_MS)
  }

  async function refreshSuggestions() {
    const text = input.value.trim()
    const generation = ++suggestGeneration
    if (!text) {
      suggestions.value = []
      suggestOpen.value = false
      return
    }
    try {
      const index = await loadSearchIndex()
      indexLoaded = true
      if (generation !== suggestGeneration || input.value.trim() !== text || composing.value) return
      suggestions.value = suggestPrompts(index, text, state.value, MAX_SUGGESTIONS)
      suggestOpen.value = true
      activeSuggestion.value = -1
    } catch {
      if (generation === suggestGeneration) {
        suggestions.value = []
        suggestOpen.value = false
      }
    }
  }

  function scheduleSuggest() {
    clearTimeout(suggestTimer)
    if (!input.value.trim()) {
      suggestions.value = []
      suggestOpen.value = false
      return
    }
    suggestTimer = setTimeout(() => { void refreshSuggestions() }, DEBOUNCE_MS)
  }

  function onInput(value) {
    input.value = value
    if (composing.value) return
    scheduleCommit()
    scheduleSuggest()
  }

  function onCompositionStart() {
    composing.value = true
    clearTimeout(debounceTimer)
  }

  function onCompositionEnd(value) {
    composing.value = false
    input.value = value
    scheduleCommit()
    scheduleSuggest()
  }

  function onFocus() {
    if (input.value.trim() && suggestions.value.length) suggestOpen.value = true
  }

  function onBlur() {
    setTimeout(() => {
      suggestOpen.value = false
      activeSuggestion.value = -1
    }, 120)
  }

  function moveSuggestion(delta) {
    if (!suggestOpen.value || !suggestions.value.length) return
    const count = suggestions.value.length
    activeSuggestion.value = activeSuggestion.value < 0
      ? (delta > 0 ? 0 : count - 1)
      : (activeSuggestion.value + delta + count) % count
  }

  function selectSuggestion(item) {
    if (!item) return
    closeSuggestions()
    router.push(contentPath(`/prompts/${item.slug}`))
  }

  function onEnter() {
    if (suggestOpen.value && activeSuggestion.value >= 0 && suggestions.value[activeSuggestion.value]) {
      selectSuggestion(suggestions.value[activeSuggestion.value])
      return
    }
    closeSuggestions()
    commitQuery()
  }

  function onEscape() {
    closeSuggestions()
  }

  function applyPatch(patch, mode = 'push') {
    const raw = { ...route.query, ...patch, page: undefined }
    if (Object.prototype.hasOwnProperty.call(patch, 'category')) delete raw.subcategory
    if (Object.prototype.hasOwnProperty.call(patch, 'q') && !patch.q) delete raw.q
    if (Object.prototype.hasOwnProperty.call(patch, 'subcategory') && !patch.subcategory) delete raw.subcategory
    for (const key of ['tag', 'tech', 'environment']) {
      if (Object.prototype.hasOwnProperty.call(patch, key) && !patch[key]) delete raw[key]
    }
    const next = normalizeSearchState(raw, catalog)
    const target = { path: contentPath('/prompts'), query: buildSearchQuery(next) }
    if (mode === 'replace') router.replace(target)
    else router.push(target)
  }

  function selectCategory(id) {
    applyPatch({ category: id })
  }

  function changeFilter(key, value) {
    applyPatch({ [key]: value })
  }

  function resetFilters() {
    router.push({ path: contentPath('/prompts'), query: {} })
  }

  function setPage(page) {
    applyPatch({ page })
  }

  function pickKeyword(keyword) {
    input.value = keyword
    closeSuggestions()
    clearTimeout(debounceTimer)
    commitQuery()
  }

  async function retry() {
    resetSearchIndexCache()
    indexLoaded = false
    await runSearch(state.value)
  }

  onBeforeUnmount(() => {
    clearTimeout(debounceTimer)
    clearTimeout(suggestTimer)
    searchGeneration += 1
    suggestGeneration += 1
  })

  return {
    catalog, state, input, composing, suggestions, suggestOpen, activeSuggestion,
    result, loading, updating, error, cardsBySlug, categoryById, tagById, environmentById,
    categoryCounts, activeFilters, activeSubcategories, contentPath,
    onInput, onCompositionStart, onCompositionEnd, onFocus, onBlur, moveSuggestion,
    selectSuggestion, onEnter, onEscape, selectCategory, changeFilter, resetFilters,
    setPage, pickKeyword, retry, commitQuery,
  }
}
