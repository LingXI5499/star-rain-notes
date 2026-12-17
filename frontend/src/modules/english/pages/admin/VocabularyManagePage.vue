<script setup>
/**
 * VocabularyManagePage.vue：英语学习模块的单词管理页面。
 * 职责范围：以单词卡片 / 列表为主体，支持搜索、按主题筛选、分页与单词 / 主题的增删改查。
 * 主要依赖：../../api/englishApi、../../../../shared/composables/paginationScroll、../../../../shared/http、../../../../shared/viewMode。
 */

import { computed, onBeforeUnmount, onMounted, reactive, ref } from 'vue'
import { RouterLink } from 'vue-router'
import { usePaginationScroll } from '../../../../shared/composables/paginationScroll'
import { errorMessage } from '../../../../shared/http'
import { accountPath } from '../../../../shared/viewMode'
import {
  createVocabularyTheme, createVocabularyWord, deleteVocabularyTheme, deleteVocabularyWord,
  getVocabularyThemes, getVocabularyWords, updateVocabularyTheme, updateVocabularyWord,
} from '../../api/englishApi'

const VIEW_STORAGE_KEY = 'star-rain:english:vocabulary-admin-view'
const PAGE_SIZES = [12, 24, 48, 96]

function readViewMode() {
  try {
    return localStorage.getItem(VIEW_STORAGE_KEY) === 'list' ? 'list' : 'card'
  } catch {
    return 'card'
  }
}

/**
 * 解析存储的例句数据。
 * 兼容 JSON 数组、JSON 字符串数组、旧版纯文本与空值，统一返回 { sentence, translation } 列表。
 * @param {*} raw 原始例句字段
 * @returns {{ sentence: string, translation: string }[]}
 */
function parseExamples(raw) {
  if (raw === null || raw === undefined) return []
  const normalize = (item) => {
    if (item === null || item === undefined) return { sentence: '', translation: '' }
    if (typeof item === 'string') {
      const [sentence, translation] = splitExample(item)
      return { sentence, translation }
    }
    if (typeof item === 'object') {
      return {
        sentence: String(item.sentence ?? item.english ?? item.text ?? '').trim(),
        translation: String(item.translation ?? item.chinese ?? '').trim(),
      }
    }
    return { sentence: String(item).trim(), translation: '' }
  }
  const clean = (items) => items
    .map(normalize)
    .filter((item) => item.sentence || item.translation)

  if (Array.isArray(raw)) return clean(raw)
  if (typeof raw === 'object') return clean([raw])

  const text = String(raw).trim()
  if (!text || text === '[]') return []
  try {
    const parsed = JSON.parse(text)
    if (Array.isArray(parsed)) return clean(parsed)
    if (parsed && typeof parsed === 'object') return clean([parsed])
  } catch {
    // 旧数据可能直接存成多行文本，按行还原例句。
  }
  return clean(text.split(/\r?\n/))
}

/**
 * 将一行例句按 | 或 ｜ 拆成英文与中文。
 * @param {string} line 单行文本
 * @returns {[string, string]}
 */
function splitExample(line) {
  const text = String(line ?? '').trim()
  const index = text.search(/[|｜]/)
  if (index === -1) return [text, '']
  return [text.slice(0, index).trim(), text.slice(index + 1).trim()]
}

/**
 * 将例句数据转为编辑框中的逐行文本。
 * @param {*} raw 原始例句字段
 * @returns {string}
 */
function examplesToText(raw) {
  return parseExamples(raw)
    .map((item) => item.translation ? `${item.sentence} | ${item.translation}` : item.sentence)
    .join('\n')
}

const themes = ref([])
const words = ref({ items: [], total: 0, page: 1, size: 24, totalPages: 0 })
const activeLayer = ref('')
const activeTheme = ref('')
const page = ref(1)
const pageSize = ref(24)
const search = ref('')
const appliedSearch = ref('')
const viewMode = ref(readViewMode())
const displayMode = ref('all')
const loading = ref(true)
const wordLoading = ref(false)
let wordRequest = 0
const busy = ref(false)
const error = ref('')
const notice = ref('')

const themeManagerOpen = ref(false)
const themeFormOpen = ref(false)
const themeManagerNotice = ref('')
const themeError = ref('')
const themeForm = reactive({ id: '', layer: '', layerOrder: 0, name: '', sortOrder: 0 })

const wordFormOpen = ref(false)
const wordError = ref('')
const wordForm = reactive({
  id: '', themeId: '', word: '', partOfSpeech: '', phoneticUs: '', phoneticUk: '',
  translation: '', sceneMeaning: '', inflections: '', examples: '', sortOrder: 0,
})

const confirmBusy = ref(false)
const confirmState = reactive({ open: false, kind: '', target: null, title: '', message: '', error: '' })

const groupedThemes = computed(() => {
  const map = new Map()
  for (const theme of themes.value) {
    const layer = theme.layer || '未分层'
    if (!map.has(layer)) map.set(layer, [])
    map.get(layer).push(theme)
  }
  return [...map].map(([name, items]) => ({ name, items }))
})

const layerGroups = computed(() => groupedThemes.value.map((group) => ({
  name: group.name,
  items: group.items,
  wordCount: group.items.reduce((sum, theme) => sum + Number(theme.wordCount || 0), 0),
})))
const activeLayerThemes = computed(() => activeLayer.value
  ? layerGroups.value.find((group) => group.name === activeLayer.value)?.items || []
  : [])
const themeMap = computed(() => new Map(themes.value.map((theme) => [String(theme.id), theme])))
const activeThemeInfo = computed(() => activeTheme.value ? themeMap.value.get(String(activeTheme.value)) || null : null)
const totalWordCount = computed(() => themes.value.reduce((sum, theme) => sum + Number(theme.wordCount || 0), 0))
const resultsTitle = computed(() => activeThemeInfo.value?.name || activeLayer.value || '全部词汇')
const hasActiveFilters = computed(() => Boolean(activeLayer.value || activeTheme.value || appliedSearch.value))
const totalPages = computed(() => {
  const total = Number(words.value.total || 0)
  return Math.max(1, Number(words.value.totalPages) || Math.ceil(total / pageSize.value) || 1)
})

const visiblePages = computed(() => {
  const total = totalPages.value
  if (total <= 7) return Array.from({ length: total }, (_, index) => index + 1)
  const current = page.value
  const start = Math.max(2, current - 1)
  const end = Math.min(total - 1, current + 1)
  const items = [1]
  if (start > 2) items.push('…prev')
  for (let number = start; number <= end; number += 1) items.push(number)
  if (end < total - 1) items.push('…next')
  items.push(total)
  return items
})

const wordCards = computed(() => (words.value.items || []).map((word) => {
  const examplesParsed = parseExamples(word.examples)
  const examplesVisible = examplesParsed.filter((example) =>
    (displayMode.value !== 'zh' && example.sentence) || (displayMode.value !== 'en' && example.translation))
  return {
    ...word,
    theme: themeMap.value.get(String(word.themeId)) || null,
    examplesParsed,
    examplesVisible,
  }
}))

async function fetchAllWordsForTheme(themeId, searchTerm) {
  const first = await getVocabularyWords({ themeId, search: searchTerm, page: 1, size: 100 })
  const items = [...(first.items || [])]
  const pages = Math.max(1, Number(first.totalPages) || Math.ceil(Number(first.total || 0) / 100))
  for (let next = 2; next <= pages; next += 1) {
    const result = await getVocabularyWords({ themeId, search: searchTerm, page: next, size: 100 })
    items.push(...(result.items || []))
  }
  return items
}

async function loadThemes() {
  const result = await getVocabularyThemes()
  themes.value = Array.isArray(result) ? result : []
  if (activeLayer.value && !themes.value.some((theme) => theme.layer === activeLayer.value)) {
    activeLayer.value = ''
    activeTheme.value = ''
  } else if (activeTheme.value && !themeMap.value.has(String(activeTheme.value))) {
    activeTheme.value = ''
  }
}

async function loadWords() {
  const request = ++wordRequest
  wordLoading.value = true
  try {
    const searchTerm = appliedSearch.value || undefined
    if (!activeTheme.value && activeLayer.value) {
      const layer = layerGroups.value.find((group) => group.name === activeLayer.value)
      const themeIds = (layer?.items || [])
        .filter((theme) => Number(theme.wordCount || 0) > 0)
        .map((theme) => String(theme.id))
      const lists = await Promise.all(themeIds.map((themeId) => fetchAllWordsForTheme(themeId, searchTerm)))
      if (request !== wordRequest) return
      const allItems = lists.flat()
      const start = (page.value - 1) * pageSize.value
      words.value = {
        items: allItems.slice(start, start + pageSize.value),
        total: allItems.length,
        page: page.value,
        size: pageSize.value,
        totalPages: Math.ceil(allItems.length / pageSize.value),
      }
      return
    }
    const result = await getVocabularyWords({
      themeId: activeTheme.value || undefined,
      search: searchTerm,
      page: page.value,
      size: pageSize.value,
    })
    if (request === wordRequest) {
      words.value = {
        items: [],
        total: 0,
        page: page.value,
        size: pageSize.value,
        totalPages: 0,
        ...result,
      }
    }
  } finally {
    if (request === wordRequest) wordLoading.value = false
  }
}

async function load() {
  loading.value = true
  error.value = ''
  try {
    await Promise.all([loadThemes(), loadWords()])
  } catch (cause) {
    error.value = errorMessage(cause)
  } finally {
    loading.value = false
  }
}

function reloadWords() {
  error.value = ''
  notice.value = ''
  loadWords().catch((cause) => { error.value = errorMessage(cause) })
}

function applySearch() {
  appliedSearch.value = search.value.trim()
  page.value = 1
  reloadWords()
}

function clearSearch() {
  search.value = ''
  if (appliedSearch.value) applySearch()
}

function selectLayer(layer) {
  activeLayer.value = layer ? String(layer) : ''
  activeTheme.value = ''
  page.value = 1
  reloadWords()
}

function selectTheme(id) {
  if (!id) {
    activeTheme.value = ''
  } else {
    activeTheme.value = String(id)
    const theme = themeMap.value.get(String(id))
    if (theme) activeLayer.value = theme.layer || ''
  }
  page.value = 1
  reloadWords()
}

function clearFilters() {
  search.value = ''
  appliedSearch.value = ''
  activeLayer.value = ''
  activeTheme.value = ''
  page.value = 1
  reloadWords()
}

function setDisplayMode(mode) {
  displayMode.value = ['en', 'zh'].includes(mode) ? mode : 'all'
}

function changeView(mode) {
  viewMode.value = mode === 'list' ? 'list' : 'card'
  try {
    localStorage.setItem(VIEW_STORAGE_KEY, viewMode.value)
  } catch {
    // 无法写入本地存储时仅保留当前会话内切换。
  }
}

function changePageSize() {
  page.value = 1
  reloadWords()
}

function goPage(target) {
  if (wordLoading.value || target < 1 || target > totalPages.value || target === page.value) return
  page.value = target
  reloadWords()
}

function closeWordForm() {
  if (busy.value) return
  wordFormOpen.value = false
  wordError.value = ''
}

function openWord(word = null) {
  error.value = ''
  notice.value = ''
  if (!word && !themes.value.length) {
    openThemeManager()
    openTheme()
    themeManagerNotice.value = '请先创建一个主题，再添加单词。'
    return
  }
  const fallbackThemeId = activeTheme.value
    || String(activeLayerThemes.value[0]?.id || '')
    || String(themes.value[0]?.id || '')
  const source = word || {}
  Object.assign(wordForm, {
    id: source.id ? String(source.id) : '',
    themeId: source.themeId ? String(source.themeId) : fallbackThemeId,
    word: source.word || '',
    partOfSpeech: source.partOfSpeech || '',
    phoneticUs: source.phoneticUs || '',
    phoneticUk: source.phoneticUk || '',
    translation: source.translation || '',
    sceneMeaning: source.sceneMeaning || '',
    inflections: source.inflections || '',
    examples: examplesToText(source.examples),
    sortOrder: Number.isFinite(Number(source.sortOrder)) ? Number(source.sortOrder) : 0,
  })
  wordError.value = ''
  wordFormOpen.value = true
}

async function saveWord() {
  if (busy.value) return
  const trimmedWord = wordForm.word.trim()
  const trimmedTranslation = wordForm.translation.trim()
  if (!wordForm.themeId) {
    wordError.value = '请选择主题。'
    return
  }
  if (!trimmedWord) {
    wordError.value = '请填写单词。'
    return
  }
  if (!trimmedTranslation) {
    wordError.value = '请填写释义。'
    return
  }
  busy.value = true
  wordError.value = ''
  try {
    const examples = wordForm.examples
      .split(/\r?\n/)
      .map((line) => line.trim())
      .filter(Boolean)
      .map((line) => {
        const [sentence, translation] = splitExample(line)
        return { sentence, translation }
      })
      .filter((item) => item.sentence || item.translation)
    const payload = {
      themeId: String(wordForm.themeId),
      word: trimmedWord,
      partOfSpeech: wordForm.partOfSpeech.trim(),
      phoneticUs: wordForm.phoneticUs.trim(),
      phoneticUk: wordForm.phoneticUk.trim(),
      translation: trimmedTranslation,
      sceneMeaning: wordForm.sceneMeaning.trim(),
      inflections: wordForm.inflections.trim(),
      examples: JSON.stringify(examples),
      sortOrder: Number(wordForm.sortOrder) || 0,
    }
    const editing = Boolean(wordForm.id)
    if (editing) await updateVocabularyWord(wordForm.id, payload)
    else await createVocabularyWord(payload)

    const savedThemeId = String(wordForm.themeId)
    const savedTheme = themeMap.value.get(savedThemeId)
    wordFormOpen.value = false
    if (!editing) page.value = 1
    if (savedTheme) {
      if (activeLayer.value && activeLayer.value !== savedTheme.layer) {
        activeLayer.value = savedTheme.layer || ''
        activeTheme.value = savedThemeId
        page.value = 1
      } else if (activeTheme.value && activeTheme.value !== savedThemeId) {
        activeTheme.value = savedThemeId
        page.value = 1
      }
    } else if (activeTheme.value && activeTheme.value !== savedThemeId) {
      activeTheme.value = savedThemeId
      page.value = 1
    }
    await loadThemes()
    await loadWords()
    notice.value = editing ? `单词「${trimmedWord}」已更新。` : `单词「${trimmedWord}」已创建。`
  } catch (cause) {
    wordError.value = errorMessage(cause)
  } finally {
    busy.value = false
  }
}

function openThemeManager() {
  themeManagerOpen.value = true
  themeFormOpen.value = false
  themeManagerNotice.value = ''
  themeError.value = ''
}

function closeThemeManager() {
  if (busy.value) return
  themeManagerOpen.value = false
  themeFormOpen.value = false
  themeError.value = ''
}

function openTheme(theme = null) {
  themeError.value = ''
  themeManagerNotice.value = ''
  if (theme) {
    Object.assign(themeForm, {
      id: String(theme.id),
      layer: theme.layer || '',
      layerOrder: Number(theme.layerOrder) || 0,
      name: theme.name || '',
      sortOrder: Number(theme.sortOrder) || 0,
    })
  } else {
    const defaultLayer = activeLayer.value || activeThemeInfo.value?.layer || groupedThemes.value[0]?.name || ''
    const sameLayerTheme = themes.value.find((item) => item.layer === defaultLayer)
    Object.assign(themeForm, {
      id: '',
      layer: defaultLayer,
      layerOrder: Number(sameLayerTheme?.layerOrder) || 0,
      name: '',
      sortOrder: 0,
    })
  }
  themeFormOpen.value = true
}

function cancelThemeForm() {
  if (busy.value) return
  themeFormOpen.value = false
  themeError.value = ''
}

async function saveTheme() {
  if (busy.value) return
  const layer = themeForm.layer.trim()
  const name = themeForm.name.trim()
  if (!layer || !name) {
    themeError.value = '请填写词层和主题名称。'
    return
  }
  busy.value = true
  themeError.value = ''
  themeManagerNotice.value = ''
  try {
    const payload = {
      layer,
      layerOrder: Number(themeForm.layerOrder) || 0,
      name,
      sortOrder: Number(themeForm.sortOrder) || 0,
    }
    const editing = Boolean(themeForm.id)
    if (editing) await updateVocabularyTheme(themeForm.id, payload)
    else await createVocabularyTheme(payload)
    themeFormOpen.value = false
    await loadThemes()
    themeManagerNotice.value = editing ? `主题「${name}」已更新。` : `主题「${name}」已创建。`
    notice.value = themeManagerNotice.value
  } catch (cause) {
    themeError.value = errorMessage(cause)
  } finally {
    busy.value = false
  }
}

function askRemoveWord(word) {
  error.value = ''
  notice.value = ''
  Object.assign(confirmState, {
    open: true,
    kind: 'word',
    target: word,
    title: '删除单词',
    message: `确定删除单词「${word.word}」吗？删除后无法恢复。`,
    error: '',
  })
}

function askRemoveTheme(theme) {
  if (Number(theme.wordCount || 0) > 0) return
  themeManagerNotice.value = ''
  Object.assign(confirmState, {
    open: true,
    kind: 'theme',
    target: theme,
    title: '删除主题',
    message: `确定删除空主题「${theme.name}」吗？删除后无法恢复。`,
    error: '',
  })
}

function closeConfirm() {
  if (confirmBusy.value) return
  confirmState.open = false
  confirmState.error = ''
}

async function confirmAction() {
  if (confirmBusy.value) return
  confirmBusy.value = true
  confirmState.error = ''
  try {
    if (confirmState.kind === 'word') {
      const word = confirmState.target
      await deleteVocabularyWord(word.id)
      if (page.value > 1 && words.value.items.length <= 1) page.value -= 1
      await loadThemes()
      await loadWords()
      notice.value = `单词「${word.word}」已删除。`
    } else if (confirmState.kind === 'theme') {
      const theme = confirmState.target
      await deleteVocabularyTheme(theme.id)
      if (activeTheme.value === String(theme.id)) {
        activeTheme.value = ''
        page.value = 1
      }
      await loadThemes()
      await loadWords()
      themeManagerNotice.value = `主题「${theme.name}」已删除。`
      notice.value = themeManagerNotice.value
    }
    confirmState.open = false
  } catch (cause) {
    confirmState.error = errorMessage(cause)
  } finally {
    confirmBusy.value = false
  }
}

function onKeydown(event) {
  if (event.key !== 'Escape' || busy.value || confirmBusy.value) return
  if (confirmState.open) closeConfirm()
  else if (wordFormOpen.value) closeWordForm()
  else if (themeManagerOpen.value) {
    if (themeFormOpen.value) cancelThemeForm()
    else closeThemeManager()
  }
}

onMounted(() => window.addEventListener('keydown', onKeydown))
onBeforeUnmount(() => window.removeEventListener('keydown', onKeydown))

load()
usePaginationScroll(() => page.value, () => wordLoading.value)
</script>

<template>
  <main class="vocab-admin">
    <nav class="vocab-admin__breadcrumb">
      <RouterLink :to="accountPath('/english/manage')">英语工作台</RouterLink>
      <span>/</span>
      <strong>单词管理</strong>
    </nav>

    <header class="vocab-admin__hero">
      <div>
        <p class="public-eyebrow">VOCABULARY · 内容管理</p>
        <h1>单词管理</h1>
        <p>搜索、筛选并直接维护单词；主题归类收进「主题管理」，让单词本身成为页面主体。</p>
        <div class="vocab-admin__stats" aria-label="词汇统计">
          <span><strong>{{ totalWordCount }}</strong> 个单词</span>
          <span><strong>{{ themes.length }}</strong> 个主题</span>
        </div>
      </div>
      <div class="vocab-admin__hero-actions">
        <button type="button" @click="openThemeManager">主题管理 <span class="vocab-admin__pill">{{ themes.length }}</span></button>
        <button type="button" class="is-primary" @click="openWord()">＋ 新建单词</button>
      </div>
    </header>

    <p v-if="error" class="vocab-admin__banner vocab-admin__banner--error" role="alert">{{ error }}</p>
    <p v-if="notice" class="vocab-admin__banner vocab-admin__banner--notice" role="status">{{ notice }}</p>

    <section class="vocab-admin__filters" aria-label="两级分类筛选">
      <div class="vocab-admin__filter-row">
        <span class="vocab-admin__filter-label">一级分类</span>
        <nav class="vocab-admin__chips" aria-label="一级分类">
          <button type="button" :class="{ 'is-active': !activeLayer }" :aria-pressed="!activeLayer" @click="selectLayer('')">全部 <small>{{ totalWordCount }}</small></button>
          <button
            v-for="group in layerGroups"
            :key="group.name"
            type="button"
            :class="{ 'is-active': activeLayer === group.name }"
            :aria-pressed="activeLayer === group.name"
            @click="selectLayer(group.name)"
          >{{ group.name }} <small>{{ group.wordCount }}</small></button>
        </nav>
      </div>
      <div class="vocab-admin__filter-row">
        <span class="vocab-admin__filter-label">二级主题</span>
        <nav class="vocab-admin__chips" aria-label="二级主题">
          <button
            type="button"
            class="vocab-admin__chip-plain"
            :class="{ 'is-active': Boolean(activeLayer && !activeTheme) }"
            :aria-pressed="Boolean(activeLayer && !activeTheme)"
            :disabled="!activeLayer"
            @click="selectTheme('')"
          >全部主题</button>
          <template v-if="activeLayer">
            <button
              v-for="theme in activeLayerThemes"
              :key="theme.id"
              type="button"
              :class="{ 'is-active': activeTheme === String(theme.id) }"
              :aria-pressed="activeTheme === String(theme.id)"
              @click="selectTheme(theme.id)"
            >{{ theme.name }} <small>{{ theme.wordCount }}</small></button>
          </template>
          <span v-else class="vocab-admin__filter-hint">选择一级分类后，可继续筛选主题</span>
        </nav>
      </div>
    </section>

    <div class="vocab-admin__results">
      <h2>{{ resultsTitle }}</h2>
      <span role="status" aria-live="polite">{{ wordLoading ? '正在读取单词…' : `共 ${words.total.toLocaleString()} 条词汇` }}</span>
    </div>

    <div class="vocab-admin__tools">
      <form class="vocab-admin__search-block" role="search" @submit.prevent="applySearch">
        <label for="vocab-admin-search" class="vocab-admin__search-label">搜索单词或释义</label>
        <div class="vocab-admin__search">
          <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.6-3.6"/></svg>
          <input id="vocab-admin-search" v-model="search" type="search" placeholder="搜索单词或中文释义…" aria-label="搜索单词或释义" autocomplete="off">
          <button v-if="search" type="button" class="vocab-admin__search-clear" aria-label="清空搜索" @click="clearSearch">×</button>
          <button type="submit" class="vocab-admin__search-submit">搜索</button>
        </div>
      </form>
      <div class="vocab-admin__tools-actions">
        <div v-if="viewMode === 'card'" class="vocab-admin__display" role="group" aria-label="词卡显示语言">
          <button type="button" :class="{ 'is-active': displayMode === 'all' }" :aria-pressed="displayMode === 'all'" @click="setDisplayMode('all')">全部</button>
          <button type="button" :class="{ 'is-active': displayMode === 'en' }" :aria-pressed="displayMode === 'en'" @click="setDisplayMode('en')">英文</button>
          <button type="button" :class="{ 'is-active': displayMode === 'zh' }" :aria-pressed="displayMode === 'zh'" @click="setDisplayMode('zh')">中文</button>
        </div>
        <div class="vocab-admin__view" role="group" aria-label="视图切换">
          <button type="button" :class="{ 'is-active': viewMode === 'card' }" :aria-pressed="viewMode === 'card'" @click="changeView('card')">
            <svg viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="3" width="7" height="7" rx="1.5"/><rect x="14" y="3" width="7" height="7" rx="1.5"/><rect x="3" y="14" width="7" height="7" rx="1.5"/><rect x="14" y="14" width="7" height="7" rx="1.5"/></svg>
            卡片
          </button>
          <button type="button" :class="{ 'is-active': viewMode === 'list' }" :aria-pressed="viewMode === 'list'" @click="changeView('list')">
            <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M9 6h12M9 12h12M9 18h12M4 6h.01M4 12h.01M4 18h.01"/></svg>
            列表
          </button>
        </div>
      </div>
    </div>

    <div v-if="loading" class="vocab-admin__state" aria-live="polite">
      <h2>正在读取单词…</h2>
      <p>请稍候，马上就好。</p>
    </div>

    <div v-else-if="!wordCards.length" class="vocab-admin__state">
      <div class="vocab-admin__state-icon" aria-hidden="true">Aa</div>
      <h2>{{ error ? '暂时无法读取单词' : (appliedSearch ? '没有找到匹配的单词' : (activeLayer || activeTheme ? '当前分类下还没有单词' : '还没有单词')) }}</h2>
      <p v-if="error">请检查服务是否已启动，然后重新加载。</p>
      <p v-else-if="appliedSearch">换个关键词，或者重置筛选条件再试试。</p>
      <p v-else-if="activeLayer || activeTheme">可以切换到其他分类，或直接向当前分类添加单词。</p>
      <p v-else-if="themes.length">点击「新建单词」，把想整理的词汇加进来；卡片和列表可随时切换。</p>
      <p v-else>目前还没有主题与单词。先创建一个主题，再向其中添加单词。</p>
      <div class="vocab-admin__state-actions">
        <button v-if="error" type="button" @click="load">重新加载</button>
        <template v-else>
          <button v-if="hasActiveFilters" type="button" @click="clearFilters">重置筛选</button>
          <button type="button" class="is-primary" @click="openWord()">{{ themes.length ? '＋ 新建单词' : '＋ 新建主题' }}</button>
        </template>
      </div>
    </div>

    <div v-else-if="viewMode === 'card'" class="vocab-admin__word-grid" :class="{ 'is-loading': wordLoading }" :aria-busy="wordLoading">
      <article v-for="item in wordCards" :key="item.id" class="vocab-admin__word-card">
        <header class="word-card__top">
          <div class="word-card__badges">
            <span v-if="item.theme" class="word-card__theme" :title="`${item.theme.layer} › ${item.theme.name}`">{{ item.theme.name }}</span>
            <span v-else class="word-card__theme word-card__theme--muted">未分类</span>
            <span v-if="item.theme" class="word-card__layer" :title="item.theme.layer">{{ item.theme.layer }}</span>
          </div>
          <div class="word-card__actions">
            <button type="button" @click="openWord(item)">编辑</button>
            <button type="button" class="danger" @click="askRemoveWord(item)">删除</button>
          </div>
        </header>

        <div class="word-card__main">
          <div class="word-card__title">
            <template v-if="displayMode !== 'zh'">
              <h2>{{ item.word }}</h2>
              <span v-if="item.partOfSpeech" class="word-card__pos">{{ item.partOfSpeech }}</span>
            </template>
            <template v-else>
              <h2 class="is-zh-title">{{ item.translation || '释义待补充' }}</h2>
            </template>
          </div>
          <div v-if="displayMode !== 'zh' && (item.phoneticUs || item.phoneticUk)" class="word-card__phonetics">
            <span v-if="item.phoneticUs">美 {{ item.phoneticUs }}</span>
            <span v-if="item.phoneticUk">英 {{ item.phoneticUk }}</span>
          </div>
          <p v-if="displayMode === 'all'" class="word-card__translation">{{ item.translation }}</p>
          <p v-if="displayMode !== 'en' && item.sceneMeaning" class="word-card__extra">
            <span>本主题用法</span>{{ item.sceneMeaning }}
          </p>
          <p v-if="displayMode !== 'zh' && item.inflections" class="word-card__extra">
            <span>词形</span>{{ item.inflections }}
          </p>
          <ul v-if="item.examplesVisible.length" class="word-card__examples">
            <li v-for="(example, index) in item.examplesVisible.slice(0, 2)" :key="index">
              <p v-if="displayMode !== 'zh' && example.sentence">{{ example.sentence }}</p>
              <p v-if="displayMode !== 'en' && example.translation" class="is-zh">{{ example.translation }}</p>
            </li>
          </ul>
          <p v-if="item.examplesVisible.length > 2" class="word-card__more">还有 {{ item.examplesVisible.length - 2 }} 条例句，点击编辑查看全部</p>
        </div>

        <footer class="word-card__footer">
          <span>排序 {{ item.sortOrder ?? 0 }}</span>
          <span v-if="item.memoryCount">累计记忆 {{ item.memoryCount }} 次</span>
        </footer>
      </article>
    </div>

    <div v-else class="vocab-admin__table-wrap" :class="{ 'is-loading': wordLoading }" :aria-busy="wordLoading">
      <table class="vocab-admin__table">
        <thead>
          <tr>
            <th>单词</th>
            <th>词性</th>
            <th>释义</th>
            <th>主题</th>
            <th>用法 / 词形</th>
            <th>排序</th>
            <th>操作</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="item in wordCards" :key="item.id">
            <td>
              <strong class="table-word">{{ item.word }}</strong>
              <div v-if="item.phoneticUs || item.phoneticUk" class="table-phonetic">
                <span v-if="item.phoneticUs">美 {{ item.phoneticUs }}</span>
                <span v-if="item.phoneticUk">英 {{ item.phoneticUk }}</span>
              </div>
            </td>
            <td>
              <span v-if="item.partOfSpeech" class="table-pos">{{ item.partOfSpeech }}</span>
              <span v-else class="table-muted">—</span>
            </td>
            <td class="table-translation">{{ item.translation }}</td>
            <td>
              <template v-if="item.theme">
                <span class="table-theme-layer">{{ item.theme.layer }}</span>
                <span class="table-theme-name">{{ item.theme.name }}</span>
              </template>
              <span v-else class="table-muted">未分类</span>
            </td>
            <td>
              <template v-if="item.sceneMeaning || item.inflections">
                <p v-if="item.sceneMeaning" class="table-note"><span>用法</span>{{ item.sceneMeaning }}</p>
                <p v-if="item.inflections" class="table-note"><span>词形</span>{{ item.inflections }}</p>
              </template>
              <span v-else class="table-muted">—</span>
            </td>
            <td class="table-sort">{{ item.sortOrder ?? 0 }}</td>
            <td>
              <div class="table-actions">
                <button type="button" @click="openWord(item)">编辑</button>
                <button type="button" class="danger" @click="askRemoveWord(item)">删除</button>
              </div>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <footer v-if="!loading && words.total > 0" class="vocab-admin__pager" aria-label="词汇分页">
      <span class="vocab-admin__pager-info">第 {{ page }} / {{ totalPages }} 页 · 共 {{ words.total }} 条</span>
      <div class="vocab-admin__pager-controls">
        <label class="vocab-admin__page-size">
          每页
          <select v-model.number="pageSize" aria-label="每页显示数量" @change="changePageSize">
            <option v-for="size in PAGE_SIZES" :key="size" :value="size">{{ size }}</option>
          </select>
          条
        </label>
        <button type="button" :disabled="wordLoading || page <= 1" @click="goPage(page - 1)">上一页</button>
        <template v-for="item in visiblePages" :key="item">
          <span v-if="typeof item === 'string'" class="vocab-admin__pager-gap">…</span>
          <button v-else type="button" :class="{ 'is-active': item === page }" :aria-current="item === page ? 'page' : undefined" :disabled="wordLoading" @click="goPage(item)">{{ item }}</button>
        </template>
        <button type="button" :disabled="wordLoading || page >= totalPages" @click="goPage(page + 1)">下一页</button>
      </div>
    </footer>

    <!-- 主题管理：把分类收进独立弹窗，主界面只保留单词内容 -->
    <div v-if="themeManagerOpen" class="vocab-admin__overlay" role="presentation" @click.self="closeThemeManager">
      <section class="vocab-admin__dialog vocab-admin__dialog--manager" role="dialog" aria-modal="true" aria-labelledby="vocab-theme-manager-title">
        <header class="vocab-admin__dialog-head">
          <div>
            <h2 id="vocab-theme-manager-title">主题管理</h2>
            <p>按词层归类主题；主题只用于筛选与组织单词。</p>
          </div>
          <button type="button" class="vocab-admin__icon-btn" aria-label="关闭主题管理" @click="closeThemeManager">×</button>
        </header>

        <p v-if="themeManagerNotice" class="vocab-admin__manager-notice" role="status">{{ themeManagerNotice }}</p>

        <form v-if="themeFormOpen" class="vocab-admin__theme-form" @submit.prevent="saveTheme">
          <h3>{{ themeForm.id ? '编辑主题' : '新建主题' }}</h3>
          <p v-if="themeError" class="vocab-admin__form-error" role="alert">{{ themeError }}</p>
          <div class="vocab-admin__form-grid">
            <label>词层<input v-model="themeForm.layer" required maxlength="100" placeholder="例如：T01·基础概念、数量与描述"></label>
            <label>主题名称<input v-model="themeForm.name" required maxlength="200" placeholder="例如：数量与描述"></label>
            <label>词层顺序<input v-model.number="themeForm.layerOrder" type="number"></label>
            <label>主题顺序<input v-model.number="themeForm.sortOrder" type="number"></label>
          </div>
          <div class="vocab-admin__form-actions">
            <button type="button" :disabled="busy" @click="cancelThemeForm">取消</button>
            <button type="submit" class="is-primary" :disabled="busy">{{ busy ? '保存中…' : '保存主题' }}</button>
          </div>
        </form>

        <div v-else class="vocab-admin__manager-toolbar">
          <span>共 {{ themes.length }} 个主题</span>
          <button type="button" class="is-primary" @click="openTheme()">＋ 新建主题</button>
        </div>

        <div class="vocab-admin__manager-list">
          <article v-for="group in groupedThemes" :key="group.name" class="manager-group">
            <h3>{{ group.name }} <span>{{ group.items.length }} 个主题</span></h3>
            <ul>
              <li v-for="theme in group.items" :key="theme.id">
                <div class="manager-group__info">
                  <strong>{{ theme.name }}</strong>
                  <span>{{ theme.wordCount }} 个单词 · 排序 {{ theme.sortOrder }}</span>
                </div>
                <div class="manager-group__actions">
                  <button type="button" @click="openTheme(theme)">编辑</button>
                  <button
                    type="button"
                    class="danger"
                    :disabled="Number(theme.wordCount || 0) > 0"
                    :title="Number(theme.wordCount || 0) > 0 ? '主题下还有单词，请先删除或移动到其他主题' : '删除空主题'"
                    @click="askRemoveTheme(theme)"
                  >删除</button>
                </div>
              </li>
            </ul>
          </article>
          <p v-if="!themes.length" class="vocab-admin__manager-empty">暂无主题，点击「新建主题」开始创建。</p>
        </div>
      </section>
    </div>

    <!-- 单词新增 / 编辑弹窗 -->
    <div v-if="wordFormOpen" class="vocab-admin__overlay" role="presentation" @click.self="closeWordForm">
      <form class="vocab-admin__dialog vocab-admin__dialog--wide" role="dialog" aria-modal="true" aria-labelledby="vocab-word-dialog-title" @submit.prevent="saveWord">
        <header class="vocab-admin__dialog-head">
          <div>
            <h2 id="vocab-word-dialog-title">{{ wordForm.id ? '编辑单词' : '新建单词' }}</h2>
            <p>{{ wordForm.id ? '修改后保存，前台词卡会同步更新。' : '填写单词信息并归入一个主题。' }}</p>
          </div>
          <button type="button" class="vocab-admin__icon-btn" aria-label="关闭单词编辑" @click="closeWordForm">×</button>
        </header>

        <p v-if="wordError" class="vocab-admin__form-error" role="alert">{{ wordError }}</p>

        <div class="vocab-admin__form-grid vocab-admin__form-grid--word">
          <label class="span-2">
            主题
            <select v-model="wordForm.themeId" required>
              <optgroup v-for="group in groupedThemes" :key="group.name" :label="group.name">
                <option v-for="theme in group.items" :key="theme.id" :value="String(theme.id)">{{ theme.name }}</option>
              </optgroup>
            </select>
          </label>
          <label>单词<input v-model="wordForm.word" required maxlength="200" autocomplete="off" placeholder="例如：ability"></label>
          <label>词性<input v-model="wordForm.partOfSpeech" maxlength="50" placeholder="例如：n. / v. / adj."></label>
          <label>美式音标<input v-model="wordForm.phoneticUs" maxlength="100" placeholder="/əˈbɪləti/"></label>
          <label>英式音标<input v-model="wordForm.phoneticUk" maxlength="100" placeholder="/əˈbɪləti/"></label>
          <label class="span-2">释义<textarea v-model="wordForm.translation" required rows="2" maxlength="1000" placeholder="中文释义，可填写多条义项"></textarea></label>
          <label class="span-2">本主题用法<textarea v-model="wordForm.sceneMeaning" rows="2" maxlength="1000" placeholder="该词在本主题语境下的用法（显示在词卡「本主题用法」一行）"></textarea></label>
          <label class="span-2">词形变化<input v-model="wordForm.inflections" maxlength="1000" placeholder="例如：复数 abilities；过去式 abandoned"></label>
          <label class="span-2">
            例句
            <textarea v-model="wordForm.examples" rows="4" placeholder="每行一句，用 | 分隔英文与中文，例如：&#10;This is an example. | 这是一个例句。"></textarea>
            <small>每行一条，英文和中文之间用 | 分隔；只填英文也可以。</small>
          </label>
          <label>排序<input v-model.number="wordForm.sortOrder" type="number"></label>
        </div>

        <div class="vocab-admin__form-actions">
          <button type="button" :disabled="busy" @click="closeWordForm">取消</button>
          <button type="submit" class="is-primary" :disabled="busy">{{ busy ? '保存中…' : (wordForm.id ? '保存修改' : '创建单词') }}</button>
        </div>
      </form>
    </div>

    <!-- 删除确认弹窗 -->
    <div v-if="confirmState.open" class="vocab-admin__overlay vocab-admin__overlay--top" role="presentation" @click.self="closeConfirm">
      <section class="vocab-admin__dialog vocab-admin__dialog--confirm" role="alertdialog" aria-modal="true" aria-labelledby="vocab-confirm-title">
        <h2 id="vocab-confirm-title">{{ confirmState.title }}</h2>
        <p class="vocab-admin__confirm-text">{{ confirmState.message }}</p>
        <p v-if="confirmState.error" class="vocab-admin__form-error" role="alert">{{ confirmState.error }}</p>
        <div class="vocab-admin__form-actions">
          <button type="button" :disabled="confirmBusy" @click="closeConfirm">取消</button>
          <button type="button" class="is-danger-solid" :disabled="confirmBusy" @click="confirmAction">{{ confirmBusy ? '处理中…' : '确认删除' }}</button>
        </div>
      </section>
    </div>
  </main>
</template>

<style scoped>
.vocab-admin {
  max-width: 1450px;
  margin: auto;
  padding: 25px 0 70px;
}

.vocab-admin__breadcrumb {
  display: flex;
  gap: 9px;
  margin-bottom: 20px;
  color: var(--text-muted);
  font-size: 13px;
}

.vocab-admin__breadcrumb a {
  color: var(--primary);
}

.vocab-admin__hero {
  display: flex;
  justify-content: space-between;
  align-items: flex-end;
  gap: 20px;
  margin-bottom: 22px;
}

.vocab-admin__hero h1 {
  margin: 7px 0;
  font-size: clamp(30px, 4vw, 38px);
}

.vocab-admin__hero p {
  margin: 6px 0 0;
  color: var(--text-muted);
  font-size: 13px;
}

.vocab-admin__stats {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin-top: 12px;
}

.vocab-admin__stats span {
  padding: 4px 10px;
  border: 1px solid var(--border);
  border-radius: 999px;
  background: var(--bg-surface);
  color: var(--text-secondary);
  font-size: 12px;
}

.vocab-admin__stats strong {
  color: var(--text-primary);
  font-variant-numeric: tabular-nums;
}

.vocab-admin__hero-actions {
  display: flex;
  gap: 9px;
  flex-shrink: 0;
}

.vocab-admin button {
  padding: 8px 13px;
  border: 1px solid var(--border-strong);
  border-radius: 9px;
  color: var(--text-primary);
  background: var(--bg-surface);
  font: inherit;
  cursor: pointer;
  transition: border-color .15s, background .15s, color .15s, opacity .15s;
}

.vocab-admin button:hover:not(:disabled) {
  border-color: var(--primary);
  background: var(--primary-soft);
  color: var(--primary);
}

.vocab-admin button:focus-visible {
  outline: 2px solid var(--primary);
  outline-offset: 2px;
}

.vocab-admin button:disabled {
  opacity: .45;
  cursor: not-allowed;
}

.vocab-admin button.is-primary {
  border-color: var(--primary);
  background: var(--primary);
  color: var(--on-primary);
  font-weight: 600;
}

.vocab-admin button.is-primary:hover:not(:disabled) {
  border-color: var(--primary);
  background: var(--primary);
  color: var(--on-primary);
  filter: brightness(1.04);
}

.vocab-admin button.danger {
  color: var(--accent);
}

.vocab-admin button.danger:hover:not(:disabled) {
  border-color: var(--accent);
  background: color-mix(in srgb, var(--accent) 10%, transparent);
  color: var(--accent);
}

.vocab-admin button.is-danger-solid {
  border-color: var(--accent);
  background: var(--accent);
  color: #fff;
  font-weight: 600;
}

.vocab-admin button.is-danger-solid:hover:not(:disabled) {
  border-color: var(--accent);
  background: var(--accent);
  color: #fff;
  filter: brightness(1.05);
}

.vocab-admin__pill {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 20px;
  height: 20px;
  margin-left: 3px;
  padding: 0 6px;
  border-radius: 999px;
  background: var(--primary-soft);
  color: var(--primary);
  font-size: 11px;
  font-variant-numeric: tabular-nums;
}

.vocab-admin__banner {
  margin: 0 0 14px;
  padding: 12px 14px;
  border-radius: 10px;
  font-size: 13px;
}

.vocab-admin__banner--error {
  color: #a13b2b;
  background: #fff0e8;
}

.vocab-admin__banner--notice {
  color: var(--primary);
  background: var(--primary-soft);
}

.vocab-admin__filters {
  margin-bottom: 28px;
  padding: 4px 0;
  border-block: 1px solid var(--border);
}

.vocab-admin__filter-row {
  display: grid;
  grid-template-columns: 80px minmax(0, 1fr);
  gap: 12px;
  padding: 12px 0;
}

.vocab-admin__filter-row + .vocab-admin__filter-row {
  border-top: 1px solid var(--border);
}

.vocab-admin__filter-label {
  padding-top: 4px;
  color: var(--text-muted);
  font-size: 12px;
  line-height: 24px;
}

.vocab-admin__chips {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 4px;
}

.vocab-admin .vocab-admin__chips button {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 8px 12px;
  border: 0;
  border-radius: 8px;
  background: transparent;
  color: var(--text-secondary);
  font-size: 14px;
  line-height: 20px;
}

.vocab-admin .vocab-admin__chips button:hover:not(:disabled) {
  border: 0;
  background: var(--bg-subtle);
  color: var(--primary);
}

.vocab-admin .vocab-admin__chips button.is-active {
  border: 0;
  background: var(--primary-soft);
  color: var(--primary);
  font-weight: 600;
}

.vocab-admin__chips small {
  color: var(--text-muted);
  font-size: 12px;
  font-weight: 400;
  line-height: 16px;
  font-variant-numeric: tabular-nums;
}

.vocab-admin__filter-hint {
  padding: 8px;
  color: var(--text-muted);
  font-size: 12px;
}

.vocab-admin__results {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 16px;
  margin-bottom: 14px;
}

.vocab-admin__results h2 {
  margin: 0;
  color: var(--text-primary);
  font-size: 24px;
  font-weight: 700;
  line-height: 32px;
  overflow-wrap: anywhere;
}

.vocab-admin__results > span {
  flex-shrink: 0;
  color: var(--text-muted);
  font-size: 12px;
  line-height: 20px;
  font-variant-numeric: tabular-nums;
}

.vocab-admin__tools {
  display: flex;
  justify-content: space-between;
  align-items: flex-end;
  flex-wrap: wrap;
  gap: 18px;
  margin-bottom: 18px;
}

.vocab-admin__search-block {
  display: block;
  flex: 1 1 320px;
  max-width: 460px;
  min-width: 240px;
}

.vocab-admin__search-label {
  position: absolute;
  width: 1px;
  height: 1px;
  margin: -1px;
  padding: 0;
  overflow: hidden;
  clip: rect(0 0 0 0);
  clip-path: inset(50%);
  white-space: nowrap;
  border: 0;
}

.vocab-admin__search {
  display: flex;
  align-items: center;
  gap: 8px;
  box-sizing: border-box;
  width: 100%;
  min-width: 0;
  height: 46px;
  padding: 0 6px 0 15px;
  border: 1px solid var(--border);
  border-radius: 999px;
  background: var(--bg-surface);
  color: var(--text-muted);
  transition: border-color .18s ease, box-shadow .18s ease;
}

.vocab-admin__search:focus-within {
  border-color: var(--primary);
  box-shadow: 0 0 0 3px var(--primary-soft);
}

.vocab-admin__search > svg {
  width: 18px;
  height: 18px;
  flex-shrink: 0;
  fill: none;
  stroke: currentColor;
  stroke-width: 1.7;
  stroke-linecap: round;
}

.vocab-admin .vocab-admin__search input {
  box-sizing: border-box;
  flex: 1;
  min-width: 0;
  height: 100%;
  margin: 0;
  padding: 0;
  border: 0;
  border-radius: 0;
  outline: 0;
  background: transparent;
  box-shadow: none;
  color: var(--text-primary);
  font: inherit;
  font-size: 14px;
  appearance: none;
}

.vocab-admin__search input::placeholder {
  color: var(--text-muted);
  opacity: .85;
}

.vocab-admin__search input::-webkit-search-cancel-button {
  display: none;
}

.vocab-admin .vocab-admin__search-clear {
  display: grid;
  place-items: center;
  width: 28px;
  height: 28px;
  padding: 0;
  border: 0;
  border-radius: 50%;
  background: transparent;
  color: var(--text-muted);
  font: inherit;
  font-size: 17px;
  line-height: 1;
  cursor: pointer;
}

.vocab-admin .vocab-admin__search-clear:hover:not(:disabled) {
  border: 0;
  background: var(--bg-subtle);
  color: var(--primary);
}

.vocab-admin .vocab-admin__search-submit {
  height: 34px;
  padding: 0 16px;
  border: 0;
  border-radius: 999px;
  background: var(--primary);
  color: var(--on-primary);
  font: inherit;
  font-size: 13px;
  font-weight: 600;
  white-space: nowrap;
  cursor: pointer;
  transition: background-color .18s ease;
}

.vocab-admin .vocab-admin__search-submit:hover:not(:disabled) {
  border: 0;
  background: var(--primary-hover);
  color: var(--on-primary);
}

.vocab-admin__tools-actions {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 10px;
}

.vocab-admin__display {
  display: flex;
  flex-shrink: 0;
  gap: 4px;
}

.vocab-admin .vocab-admin__display button {
  padding: 8px 12px;
  border: 1px solid var(--border);
  border-radius: 8px;
  background: var(--bg-surface);
  color: var(--text-secondary);
  font-size: 13px;
  line-height: 20px;
}

.vocab-admin .vocab-admin__display button:hover:not(:disabled) {
  border-color: var(--primary);
  background: var(--primary-soft);
  color: var(--primary);
}

.vocab-admin .vocab-admin__display button.is-active {
  border-color: var(--primary);
  background: var(--primary-soft);
  color: var(--primary);
  font-weight: 600;
}

.vocab-admin__view {
  display: inline-flex;
  flex-shrink: 0;
  padding: 3px;
  border: 1px solid var(--border);
  border-radius: 10px;
  background: var(--bg-page);
}

.vocab-admin .vocab-admin__view button {
  display: inline-flex;
  align-items: center;
  gap: 5px;
  padding: 7px 11px;
  border: 0;
  border-radius: 7px;
  background: transparent;
  color: var(--text-secondary);
  font-size: 12px;
}

.vocab-admin .vocab-admin__view button:hover:not(:disabled) {
  border: 0;
  background: var(--bg-surface);
  color: var(--text-primary);
}

.vocab-admin .vocab-admin__view button.is-active {
  background: var(--bg-surface);
  color: var(--primary);
  box-shadow: 0 1px 4px rgb(0 0 0 / .07);
  font-weight: 600;
}

.vocab-admin__view svg {
  width: 15px;
  height: 15px;
  fill: none;
  stroke: currentColor;
  stroke-width: 1.7;
  stroke-linecap: round;
  stroke-linejoin: round;
}

.vocab-admin__page-size {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  flex-shrink: 0;
  color: var(--text-muted);
  font-size: 12px;
  white-space: nowrap;
}

.vocab-admin__page-size select {
  padding: 5px 22px 5px 8px;
  border: 1px solid var(--border-strong);
  border-radius: 8px;
  background: var(--bg-page);
  color: var(--text-primary);
  font: inherit;
  font-size: 12px;
}

.vocab-admin__page-size select:focus-visible {
  outline: 2px solid var(--primary);
  outline-offset: 1px;
}

.vocab-admin__state {
  display: grid;
  justify-items: center;
  gap: 8px;
  padding: 56px 24px;
  border: 1px dashed var(--border-strong);
  border-radius: 18px;
  background: var(--bg-surface);
  text-align: center;
}

.vocab-admin__state-icon {
  display: grid;
  place-items: center;
  width: 52px;
  height: 52px;
  border-radius: 15px;
  background: var(--primary-soft);
  color: var(--primary);
  font-size: 20px;
  font-weight: 700;
  letter-spacing: -.03em;
}

.vocab-admin__state h2 {
  margin: 4px 0 0;
  font-size: 19px;
}

.vocab-admin__state p {
  max-width: 440px;
  margin: 0;
  color: var(--text-muted);
  font-size: 13px;
  line-height: 1.7;
}

.vocab-admin__state-actions {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 8px;
  margin-top: 8px;
}

.vocab-admin__word-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  gap: 14px;
  align-items: stretch;
  transition: opacity .15s;
}

.vocab-admin__word-grid.is-loading,
.vocab-admin__table-wrap.is-loading {
  opacity: .55;
  pointer-events: none;
}

.vocab-admin__word-card {
  display: flex;
  flex-direction: column;
  gap: 14px;
  min-width: 0;
  padding: 17px 18px 13px;
  border: 1px solid var(--border);
  border-radius: 16px;
  background: var(--bg-surface);
  box-shadow: 0 2px 8px rgb(0 0 0 / .03);
  transition: border-color .16s, box-shadow .16s, transform .16s;
}

.vocab-admin__word-card:hover {
  border-color: var(--border-strong);
  box-shadow: 0 8px 24px rgb(0 0 0 / .07);
  transform: translateY(-1px);
}

.word-card__top {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 10px;
}

.word-card__badges {
  display: flex;
  flex-wrap: wrap;
  gap: 5px;
  min-width: 0;
}

.word-card__theme,
.word-card__layer {
  display: inline-block;
  max-width: 190px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  padding: 3px 8px;
  border-radius: 999px;
  font-size: 11px;
  line-height: 1.5;
}

.word-card__theme {
  background: var(--primary-soft);
  color: var(--primary);
  font-weight: 600;
}

.word-card__theme--muted {
  border: 1px solid var(--border);
  background: var(--bg-page);
  color: var(--text-muted);
  font-weight: 500;
}

.word-card__layer {
  max-width: 170px;
  border: 1px solid var(--border);
  color: var(--text-muted);
}

.word-card__actions {
  display: flex;
  flex-shrink: 0;
  gap: 3px;
}

.vocab-admin .word-card__actions button {
  padding: 4px 7px;
  border-color: transparent;
  border-radius: 7px;
  background: transparent;
  color: var(--text-secondary);
  font-size: 12px;
}

.vocab-admin .word-card__actions button:hover:not(:disabled) {
  border-color: var(--border);
  background: var(--bg-page);
  color: var(--primary);
}

.vocab-admin .word-card__actions button.danger:hover:not(:disabled) {
  border-color: var(--border);
  background: color-mix(in srgb, var(--accent) 8%, transparent);
  color: var(--accent);
}

.word-card__main {
  display: grid;
  gap: 8px;
  min-width: 0;
}

.word-card__title {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  gap: 8px;
}

.word-card__title h2 {
  margin: 0;
  color: var(--text-primary);
  font-size: 24px;
  line-height: 1.25;
  overflow-wrap: anywhere;
}

.word-card__title h2.is-zh-title {
  font-size: 20px;
  line-height: 1.45;
}

.word-card__pos {
  padding: 1px 7px;
  border-radius: 5px;
  background: var(--bg-page);
  color: var(--accent);
  font-size: 12px;
  font-style: italic;
}

.word-card__phonetics {
  display: flex;
  flex-wrap: wrap;
  gap: 4px 12px;
  color: var(--text-muted);
  font-size: 12px;
}

.word-card__translation {
  margin: 0;
  color: var(--text-primary);
  font-size: 15px;
  line-height: 1.65;
  white-space: pre-line;
  overflow-wrap: anywhere;
}

.word-card__extra {
  display: grid;
  gap: 2px;
  margin: 0;
  color: var(--text-secondary);
  font-size: 13px;
  line-height: 1.65;
  white-space: pre-line;
  overflow-wrap: anywhere;
}

.word-card__extra span {
  color: var(--text-muted);
  font-size: 11px;
  letter-spacing: .04em;
}

.word-card__examples {
  display: grid;
  gap: 7px;
  margin: 2px 0 0;
  padding: 10px 0 0;
  border-top: 1px dashed var(--border);
  list-style: none;
}

.word-card__examples li {
  display: grid;
  gap: 2px;
  color: var(--text-secondary);
  font-size: 13px;
  line-height: 1.55;
}

.word-card__examples p {
  margin: 0;
  overflow-wrap: anywhere;
}

.word-card__examples .is-zh {
  color: var(--text-muted);
}

.word-card__more {
  margin: 0;
  color: var(--text-muted);
  font-size: 12px;
}

.word-card__footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 10px;
  margin-top: auto;
  padding-top: 10px;
  border-top: 1px solid var(--border);
  color: var(--text-muted);
  font-size: 11px;
}

.vocab-admin__table-wrap {
  overflow-x: auto;
  border: 1px solid var(--border);
  border-radius: 16px;
  background: var(--bg-surface);
  box-shadow: 0 2px 8px rgb(0 0 0 / .03);
  transition: opacity .15s;
}

.vocab-admin__table {
  width: 100%;
  min-width: 960px;
  border-collapse: collapse;
  font-size: 13px;
}

.vocab-admin__table th {
  padding: 12px 14px;
  border-bottom: 1px solid var(--border);
  background: var(--bg-page);
  color: var(--text-muted);
  font-size: 12px;
  font-weight: 600;
  text-align: left;
  white-space: nowrap;
}

.vocab-admin__table td {
  padding: 13px 14px;
  border-bottom: 1px solid var(--border);
  color: var(--text-secondary);
  vertical-align: top;
}

.vocab-admin__table tbody tr:last-child td {
  border-bottom: 0;
}

.vocab-admin__table tbody tr:hover td {
  background: color-mix(in srgb, var(--primary-soft) 45%, transparent);
}

.table-word {
  display: block;
  color: var(--text-primary);
  font-size: 16px;
  line-height: 1.35;
}

.table-phonetic {
  display: flex;
  flex-wrap: wrap;
  gap: 2px 8px;
  margin-top: 5px;
  color: var(--text-muted);
  font-size: 11px;
}

.table-pos {
  display: inline-block;
  padding: 2px 6px;
  border-radius: 5px;
  background: var(--bg-page);
  color: var(--accent);
  font-size: 12px;
  font-style: italic;
}

.table-translation {
  min-width: 170px;
  max-width: 260px;
  color: var(--text-primary) !important;
  line-height: 1.6;
  white-space: pre-line;
  overflow-wrap: anywhere;
}

.table-theme-layer,
.table-theme-name {
  display: block;
  line-height: 1.5;
}

.table-theme-layer {
  color: var(--text-muted);
  font-size: 11px;
}

.table-theme-name {
  color: var(--text-primary);
  font-weight: 600;
}

.table-note {
  display: grid;
  gap: 1px;
  max-width: 250px;
  margin: 0 0 6px;
  line-height: 1.55;
  white-space: pre-line;
  overflow-wrap: anywhere;
}

.table-note:last-child {
  margin-bottom: 0;
}

.table-note span {
  color: var(--text-muted);
  font-size: 11px;
}

.table-muted {
  color: var(--text-muted);
}

.table-sort {
  color: var(--text-muted);
  font-variant-numeric: tabular-nums;
}

.table-actions {
  display: flex;
  gap: 6px;
  white-space: nowrap;
}

.vocab-admin .table-actions button {
  padding: 5px 9px;
  border-radius: 7px;
  font-size: 12px;
}

.vocab-admin__pager {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 12px;
  margin-top: 18px;
}

.vocab-admin__pager-info {
  color: var(--text-muted);
  font-size: 12px;
}

.vocab-admin__pager-controls {
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  gap: 6px;
}

.vocab-admin .vocab-admin__pager-controls button {
  min-width: 36px;
  padding: 6px 10px;
  font-size: 12px;
}

.vocab-admin .vocab-admin__pager-controls button.is-active {
  border-color: var(--primary);
  background: var(--primary);
  color: var(--on-primary);
  font-weight: 600;
}

.vocab-admin__pager-gap {
  padding: 0 2px;
  color: var(--text-muted);
  font-size: 12px;
}

.vocab-admin__overlay {
  position: fixed;
  z-index: 90;
  inset: 0;
  display: grid;
  place-items: center;
  padding: 20px;
  background: #0008;
  backdrop-filter: blur(2px);
}

.vocab-admin__overlay--top {
  z-index: 110;
}

.vocab-admin__dialog {
  display: grid;
  gap: 14px;
  width: min(100%, 460px);
  max-height: 90vh;
  overflow: auto;
  padding: 24px;
  border: 1px solid var(--border);
  border-radius: 18px;
  background: var(--bg-surface);
  box-shadow: 0 20px 60px rgb(0 0 0 / .22);
}

.vocab-admin__dialog--wide {
  width: min(100%, 700px);
}

.vocab-admin__dialog--manager {
  width: min(100%, 740px);
}

.vocab-admin__dialog--confirm {
  width: min(100%, 420px);
}

.vocab-admin__dialog-head {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 16px;
}

.vocab-admin__dialog h2 {
  margin: 0;
  font-size: 21px;
}

.vocab-admin__dialog-head p {
  margin: 5px 0 0;
  color: var(--text-muted);
  font-size: 12px;
  line-height: 1.6;
}

.vocab-admin .vocab-admin__icon-btn {
  flex-shrink: 0;
  width: 32px;
  height: 32px;
  padding: 0;
  border-color: transparent;
  border-radius: 9px;
  background: transparent;
  color: var(--text-muted);
  font-size: 22px;
  line-height: 1;
}

.vocab-admin .vocab-admin__icon-btn:hover:not(:disabled) {
  border-color: var(--border);
  background: var(--bg-page);
  color: var(--text-primary);
}

.vocab-admin__manager-notice {
  margin: 0;
  padding: 10px 12px;
  border-radius: 9px;
  background: var(--primary-soft);
  color: var(--primary);
  font-size: 13px;
  line-height: 1.5;
}

.vocab-admin__form-error {
  margin: 0;
  padding: 10px 12px;
  border-radius: 9px;
  background: #fff0e8;
  color: #a13b2b;
  font-size: 13px;
  line-height: 1.5;
}

.vocab-admin__theme-form {
  display: grid;
  gap: 12px;
  padding: 14px;
  border: 1px solid var(--border);
  border-radius: 13px;
  background: var(--bg-page);
}

.vocab-admin__theme-form h3 {
  margin: 0;
  font-size: 15px;
}

.vocab-admin__manager-toolbar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 12px;
  padding: 10px 12px;
  border: 1px solid var(--border);
  border-radius: 11px;
  background: var(--bg-page);
  color: var(--text-muted);
  font-size: 12px;
}

.vocab-admin__manager-list {
  display: grid;
  gap: 12px;
}

.manager-group {
  padding: 12px 14px;
  border: 1px solid var(--border);
  border-radius: 12px;
}

.manager-group h3 {
  display: flex;
  justify-content: space-between;
  align-items: baseline;
  gap: 10px;
  margin: 0 0 6px;
  color: var(--text-primary);
  font-size: 13px;
}

.manager-group h3 span {
  color: var(--text-muted);
  font-size: 11px;
  font-weight: 400;
  white-space: nowrap;
}

.manager-group ul {
  margin: 0;
  padding: 0;
  list-style: none;
}

.manager-group li {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 12px;
  padding: 9px 0;
  border-top: 1px solid var(--border);
}

.manager-group__info {
  display: grid;
  gap: 2px;
  min-width: 0;
}

.manager-group__info strong {
  color: var(--text-primary);
  font-size: 13px;
  font-weight: 600;
  overflow-wrap: anywhere;
}

.manager-group__info span {
  color: var(--text-muted);
  font-size: 11px;
}

.manager-group__actions {
  display: flex;
  flex-shrink: 0;
  gap: 6px;
}

.vocab-admin .manager-group__actions button {
  padding: 5px 9px;
  border-radius: 7px;
  font-size: 12px;
}

.vocab-admin__manager-empty {
  margin: 0;
  padding: 22px 14px;
  border: 1px dashed var(--border-strong);
  border-radius: 12px;
  color: var(--text-muted);
  font-size: 13px;
  text-align: center;
}

.vocab-admin__form-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 12px;
}

.vocab-admin__form-grid--word {
  grid-template-columns: repeat(2, minmax(0, 1fr));
}

.vocab-admin__form-grid .span-2 {
  grid-column: 1 / -1;
}

.vocab-admin__dialog label {
  display: grid;
  gap: 6px;
  color: var(--text-secondary);
  font-size: 12px;
  font-weight: 600;
}

.vocab-admin__dialog label small {
  color: var(--text-muted);
  font-size: 11px;
  font-weight: 400;
  line-height: 1.5;
}

.vocab-admin__dialog input,
.vocab-admin__dialog select,
.vocab-admin__dialog textarea {
  width: 100%;
  padding: 9px 11px;
  border: 1px solid var(--border-strong);
  border-radius: 8px;
  background: var(--bg-page);
  color: var(--text-primary);
  font: inherit;
  font-size: 13px;
  font-weight: 400;
  box-sizing: border-box;
}

.vocab-admin__dialog input:focus-visible,
.vocab-admin__dialog select:focus-visible,
.vocab-admin__dialog textarea:focus-visible {
  outline: 2px solid var(--primary);
  outline-offset: 1px;
  border-color: var(--primary);
}

.vocab-admin__dialog textarea {
  resize: vertical;
  line-height: 1.6;
}

.vocab-admin__form-actions {
  display: flex;
  justify-content: flex-end;
  gap: 8px;
  margin-top: 2px;
}

.vocab-admin__confirm-text {
  margin: 0;
  color: var(--text-secondary);
  font-size: 13px;
  line-height: 1.7;
}

@media (max-width: 760px) {
  .vocab-admin__hero {
    align-items: flex-start;
    flex-direction: column;
  }

  .vocab-admin__hero-actions {
    width: 100%;
  }

  .vocab-admin__hero-actions button {
    flex: 1;
  }

  .vocab-admin__tools {
    align-items: stretch;
  }

  .vocab-admin__search-block {
    flex-basis: 100%;
    max-width: none;
  }

  .vocab-admin__tools-actions {
    justify-content: space-between;
  }

  .vocab-admin__results {
    align-items: flex-start;
    flex-direction: column;
    gap: 4px;
  }
}

@media (max-width: 560px) {
  .vocab-admin__filter-row {
    grid-template-columns: 1fr;
    gap: 4px;
  }

  .vocab-admin__filter-label {
    padding-top: 0;
  }

  .vocab-admin__word-grid {
    grid-template-columns: 1fr;
  }

  .vocab-admin__form-grid,
  .vocab-admin__form-grid--word {
    grid-template-columns: 1fr;
  }

  .vocab-admin__dialog {
    padding: 18px;
  }

  .vocab-admin__dialog--wide {
    max-height: 94vh;
  }

  .manager-group li {
    align-items: flex-start;
    flex-direction: column;
  }

  .manager-group__actions {
    align-self: flex-end;
  }
}

@media (prefers-reduced-motion: reduce) {
  .vocab-admin button,
  .vocab-admin__word-card,
  .vocab-admin__search,
  .vocab-admin__word-grid,
  .vocab-admin__table-wrap {
    transition: none;
  }

  .vocab-admin__word-card:hover {
    transform: none;
  }
}
</style>