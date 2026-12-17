<script setup>
/**
 * EnglishDocumentsManagePage.vue：英语学习模块的页面组件。
 * 职责范围：按“一级分类（知识领域）→ 二级主题”筛选并管理世界文章，支持搜索、分页、发布/撤回与删除。
 * 主要依赖：vue、vue-router、../../../../shared/composables/paginationScroll、../../../../shared/http、../../../../shared/viewMode、../../api/englishApi、../../api/englishRwApi。
 */

import { computed, onMounted, ref } from 'vue'
import { RouterLink, useRouter } from 'vue-router'
import { usePaginationScroll } from '../../../../shared/composables/paginationScroll'
import { errorMessage } from '../../../../shared/http'
import { accountPath } from '../../../../shared/viewMode'
import { deleteReading, listReading, setReadingPublished } from '../../api/englishApi'
import { getTaxonomy } from '../../api/englishRwApi'

const PAGE_SIZE = 20
const router = useRouter()
const heading = '世界文章管理'
const introduction = '按两级分类管理世界文章、双语对齐、人工精读与版本历史。'
const englishLabel = 'WORLD LIBRARY'

/** 分类树（后台接口，含停用项，展示时只保留启用项）。 */
const terms = ref([])
const taxonomyError = ref('')
/** 用于统计各分类文章数的全量世界文章（按后台列表分页拉取）。 */
const allArticles = ref([])
const countsLoaded = ref(false)

const selectedRootId = ref('')
const selectedTopicId = ref('')

const page = ref({ items: [], total: 0, page: 1, size: PAGE_SIZE, totalPages: 0 })
const search = ref('')
const appliedSearch = ref('')
const currentPage = ref(1)
const loading = ref(true)
const busy = ref(false)
const error = ref('')
const notice = ref('')
const pendingDelete = ref(null)

const topicTerms = computed(() => terms.value.filter((term) => term.dimension === 'TOPIC'))
const topicRoots = computed(() => topicTerms.value.filter((term) => !term.parentId && term.enabled !== false))
const topicNodeMap = computed(() => {
  const map = new Map()
  for (const root of topicTerms.value) {
    map.set(String(root.id), root)
    for (const child of root.children || []) map.set(String(child.id), child)
  }
  return map
})
const activeRoot = computed(() => topicRoots.value.find((root) => String(root.id) === selectedRootId.value) || null)
const activeTopics = computed(() => (activeRoot.value?.children || []).filter((topic) => topic.enabled !== false))
const activeTopic = computed(() => activeTopics.value.find((topic) => String(topic.id) === selectedTopicId.value) || null)

/**
 * 统计一级分类与二级主题下的世界文章数。
 * 规则与后台阅读列表的 topicId 过滤一致：主主题与“其他主题”都会计入，且子主题同时计入所属一级分类。
 */
const topicCounts = computed(() => {
  const rootCounts = new Map()
  const childCounts = new Map()
  for (const article of allArticles.value) {
    const ids = new Set(
      [article.primaryTopicId, ...(article.otherTopicIds || [])]
        .filter((id) => id !== null && id !== undefined && id !== '')
        .map(String),
    )
    const roots = new Set()
    for (const id of ids) {
      const node = topicNodeMap.value.get(id)
      if (!node) continue
      if (node.parentId) {
        const parent = topicNodeMap.value.get(String(node.parentId))
        if (parent) roots.add(String(parent.id))
        childCounts.set(id, (childCounts.get(id) || 0) + 1)
      } else {
        roots.add(String(node.id))
      }
    }
    for (const rootId of roots) rootCounts.set(rootId, (rootCounts.get(rootId) || 0) + 1)
  }
  return { rootCounts, childCounts }
})

function rootCount(id) {
  return topicCounts.value.rootCounts.get(String(id)) || 0
}

function topicCount(id) {
  return topicCounts.value.childCounts.get(String(id)) || 0
}

const totalArticles = computed(() => (countsLoaded.value ? allArticles.value.length : Number(page.value.total || 0)))
const totalPages = computed(() => Math.max(1, Number(page.value.totalPages) || Math.ceil(Number(page.value.total || 0) / PAGE_SIZE) || 1))
const resultsTitle = computed(() => activeTopic.value?.name || activeRoot.value?.name || '全部文章')
const hasActiveFilters = computed(() => Boolean(selectedRootId.value || selectedTopicId.value || appliedSearch.value))

function categoriesFor(item) {
  const ids = [item.primaryTopicId, ...(item.otherTopicIds || [])]
    .filter((id) => id !== null && id !== undefined && id !== '')
    .map(String)
  const labels = []
  for (const id of ids) {
    const node = topicNodeMap.value.get(id)
    if (!node) continue
    if (node.parentId) {
      const parent = topicNodeMap.value.get(String(node.parentId))
      labels.push(parent ? `${parent.name} / ${node.name}` : node.name)
    } else {
      labels.push(node.name)
    }
  }
  return [...new Set(labels)]
}

const articleCards = computed(() => (page.value.items || []).map((item) => ({
  ...item,
  categoryLabels: categoriesFor(item),
})))

async function loadTaxonomy() {
  taxonomyError.value = ''
  try {
    const tree = await getTaxonomy(true)
    terms.value = Array.isArray(tree) ? tree : []
  } catch (cause) {
    terms.value = []
    taxonomyError.value = errorMessage(cause) || '分类体系暂时无法读取。'
  }
}

async function loadCounts() {
  try {
    const first = await listReading({ page: 1, size: 50 }, true)
    const items = [...(first.items || [])]
    const total = Number(first.total || items.length || 0)
    const size = Number(first.size) || 50
    const pages = Math.max(1, Math.ceil(total / size))
    for (let next = 2; next <= pages; next += 1) {
      const result = await listReading({ page: next, size }, true)
      items.push(...(result.items || []))
    }
    allArticles.value = items
    countsLoaded.value = true
  } catch {
    allArticles.value = []
    countsLoaded.value = false
  }
}

async function load() {
  loading.value = true
  error.value = ''
  try {
    const topicId = selectedTopicId.value || selectedRootId.value || undefined
    const result = await listReading({
      page: currentPage.value,
      size: PAGE_SIZE,
      search: appliedSearch.value || undefined,
      topicId,
    }, true)
    page.value = { items: [], total: 0, page: currentPage.value, size: PAGE_SIZE, totalPages: 0, ...result }
  } catch (cause) {
    error.value = errorMessage(cause)
  } finally {
    loading.value = false
  }
}

async function refresh() {
  await Promise.all([load(), loadCounts()])
}

function selectAll() {
  if (!selectedRootId.value && !selectedTopicId.value) return
  selectedRootId.value = ''
  selectedTopicId.value = ''
  currentPage.value = 1
  load()
}

function selectRoot(root) {
  const id = String(root.id)
  selectedRootId.value = selectedRootId.value === id ? '' : id
  selectedTopicId.value = ''
  currentPage.value = 1
  load()
}

function selectAllTopics() {
  if (!selectedTopicId.value) return
  selectedTopicId.value = ''
  currentPage.value = 1
  load()
}

function selectTopic(topic) {
  const id = String(topic.id)
  selectedTopicId.value = selectedTopicId.value === id ? '' : id
  currentPage.value = 1
  load()
}

function submitSearch() {
  appliedSearch.value = search.value.trim()
  currentPage.value = 1
  load()
}

function clearSearchInput() {
  search.value = ''
  if (appliedSearch.value) {
    appliedSearch.value = ''
    currentPage.value = 1
    load()
  }
}

function clearFilters() {
  selectedRootId.value = ''
  selectedTopicId.value = ''
  search.value = ''
  appliedSearch.value = ''
  currentPage.value = 1
  load()
}

function goToPage(next) {
  if (next < 1 || next > totalPages.value || next === currentPage.value) return
  currentPage.value = next
  load()
}

async function changeStatus(item) {
  if (busy.value) return
  busy.value = true
  error.value = ''
  try {
    await setReadingPublished(item.id, item.publishStatus !== 'PUBLISHED')
    notice.value = item.publishStatus === 'PUBLISHED' ? '内容已撤回。' : '内容已发布。'
    await refresh()
  } catch (cause) {
    error.value = errorMessage(cause)
  } finally {
    busy.value = false
  }
}

async function remove(item) {
  if (busy.value) return
  busy.value = true
  error.value = ''
  try {
    await deleteReading(item.id)
    pendingDelete.value = null
    notice.value = '内容已删除。'
    if (page.value.items.length === 1 && currentPage.value > 1) currentPage.value -= 1
    await refresh()
  } catch (cause) {
    error.value = errorMessage(cause)
  } finally {
    busy.value = false
  }
}

onMounted(async () => {
  await Promise.all([loadTaxonomy(), loadCounts()])
  await load()
})
usePaginationScroll(() => currentPage.value, () => loading.value)
</script>

<template>
  <main class="english-docs-admin">
    <nav class="english-docs-admin__crumb"><RouterLink :to="accountPath('/english/manage')">英语工作台</RouterLink> / {{ heading }}</nav>

    <header class="english-docs-admin__hero">
      <div>
        <p class="public-eyebrow">{{ englishLabel }} · CONTENT MANAGEMENT</p>
        <h1>{{ heading }}</h1>
        <p>{{ introduction }}</p>
      </div>
      <div class="english-docs-admin__hero-side">
        <div class="english-docs-admin__count"><strong>{{ totalArticles }}</strong><span>篇世界文章</span></div>
        <RouterLink :to="accountPath('/english/manage/taxonomy')" class="english-docs-admin__taxonomy">管理分类体系</RouterLink>
        <RouterLink :to="accountPath('/english/manage/editor/world/new')" class="english-docs-admin__create">＋ 新建世界文章</RouterLink>
      </div>
    </header>

    <section class="english-docs-admin__filters" aria-label="世界文章分类筛选">
      <div class="english-docs-admin__filter-head">
        <div><p class="public-eyebrow">TOPIC SYSTEM</p><h2>分类筛选</h2></div>
        <p>按“一级分类 → 二级主题”逐层查看世界文章</p>
      </div>
      <p v-if="taxonomyError" class="english-docs-admin__filter-error" role="status">{{ taxonomyError }} <RouterLink :to="accountPath('/english/manage/taxonomy')">去管理分类体系</RouterLink></p>
      <template v-else>
        <div class="english-docs-admin__filter-row">
          <span class="english-docs-admin__filter-label">一级分类</span>
          <div class="english-docs-admin__chips" role="group" aria-label="一级分类">
            <button type="button" class="english-docs-admin__chip" :class="{ active: !selectedRootId && !selectedTopicId }" :aria-pressed="!selectedRootId && !selectedTopicId" @click="selectAll">全部 <em>{{ totalArticles }}</em></button>
            <button v-for="root in topicRoots" :key="root.id" type="button" class="english-docs-admin__chip" :class="{ active: selectedRootId === String(root.id) }" :aria-pressed="selectedRootId === String(root.id)" @click="selectRoot(root)">{{ root.name }} <em>{{ rootCount(root.id) }}</em></button>
          </div>
        </div>
        <div class="english-docs-admin__filter-row">
          <span class="english-docs-admin__filter-label">二级主题</span>
          <div v-if="activeRoot" class="english-docs-admin__chips" role="group" aria-label="二级主题">
            <button type="button" class="english-docs-admin__chip" :class="{ active: !selectedTopicId }" :aria-pressed="!selectedTopicId" @click="selectAllTopics">全部主题</button>
            <button v-for="topic in activeTopics" :key="topic.id" type="button" class="english-docs-admin__chip" :class="{ active: selectedTopicId === String(topic.id) }" :aria-pressed="selectedTopicId === String(topic.id)" @click="selectTopic(topic)">{{ topic.name }} <em>{{ topicCount(topic.id) }}</em></button>
          </div>
          <p v-else class="english-docs-admin__filter-hint">选择一级分类后，可继续筛选主题</p>
        </div>
      </template>
    </section>

    <section class="english-docs-admin__catalog">
      <div class="english-docs-admin__toolbar">
        <div>
          <p class="public-eyebrow">CONTENT CATALOG</p>
          <div class="english-docs-admin__title-line"><h2>{{ resultsTitle }}</h2><span class="english-docs-admin__result-count">共 {{ page.total }} 篇</span></div>
          <p v-if="appliedSearch" class="english-docs-admin__search-note">搜索“{{ appliedSearch }}”</p>
        </div>
        <form class="english-docs-admin__search" role="search" @submit.prevent="submitSearch">
          <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.6-3.6"/></svg>
          <input v-model="search" type="search" placeholder="搜索文章标题…" aria-label="搜索文章标题" autocomplete="off">
          <button v-if="search" type="button" class="english-docs-admin__search-clear" aria-label="清空搜索" @click="clearSearchInput">×</button>
          <button type="submit" class="english-docs-admin__search-submit">搜索</button>
        </form>
      </div>

      <p v-if="error" class="english-docs-admin__error" role="alert">{{ error }}</p>
      <p v-if="notice" class="english-docs-admin__notice" role="status">{{ notice }}</p>
      <p v-if="loading" class="english-docs-admin__empty">正在读取内容…</p>
      <div v-else-if="articleCards.length" class="english-docs-admin__grid">
        <article
          v-for="item in articleCards"
          :key="item.id"
          class="english-docs-admin__card"
          tabindex="0"
          :aria-label="`编辑文章：${item.title}`"
          @click="router.push(accountPath('/english/manage/editor/world/' + item.id))"
          @keydown.enter.self="router.push(accountPath('/english/manage/editor/world/' + item.id))"
        >
          <div class="english-docs-admin__card-top">
            <span class="english-docs-admin__kind">WORLD</span>
            <div class="english-docs-admin__card-badges">
              <span v-if="item.primaryTopicId === null || item.primaryTopicId === undefined" class="english-docs-admin__unclassified">未分类</span>
              <span class="english-docs-admin__status" :class="{ published: item.publishStatus === 'PUBLISHED' }">{{ item.publishStatus === 'PUBLISHED' ? '已发布' : item.publishStatus === 'WITHDRAWN' ? '已撤回' : '草稿' }}</span>
            </div>
          </div>
          <h3>{{ item.title }}</h3>
          <p>{{ item.summary || '暂无摘要' }}</p>
          <div v-if="item.categoryLabels.length" class="english-docs-admin__categories">
            <span v-for="label in item.categoryLabels.slice(0, 3)" :key="label" class="english-docs-admin__category">{{ label }}</span>
            <span v-if="item.categoryLabels.length > 3" class="english-docs-admin__category">+{{ item.categoryLabels.length - 3 }}</span>
          </div>
          <div class="english-docs-admin__actions" @click.stop>
            <RouterLink :to="accountPath('/english/manage/editor/world/' + item.id)">编辑</RouterLink>
            <button type="button" :disabled="busy" @click="changeStatus(item)">{{ item.publishStatus === 'PUBLISHED' ? '撤回' : '发布' }}</button>
            <button type="button" :disabled="busy" class="english-docs-admin__delete" @click="pendingDelete = item.id">删除</button>
          </div>
          <div v-if="pendingDelete === item.id" class="english-docs-admin__confirm" role="alert" @click.stop>
            <p>确定删除「{{ item.title }}」？删除后将从列表和公开页面移除。</p>
            <div class="english-docs-admin__actions">
              <button type="button" :disabled="busy" @click="pendingDelete = null">取消</button>
              <button type="button" :disabled="busy" class="english-docs-admin__delete" @click="remove(item)">确认删除</button>
            </div>
          </div>
        </article>
      </div>
      <div v-else class="english-docs-admin__empty">
        <p>{{ hasActiveFilters ? '当前分类或搜索条件下暂无文章。' : '暂无内容。' }}</p>
        <button v-if="hasActiveFilters" type="button" class="english-docs-admin__clear" @click="clearFilters">清除筛选</button>
      </div>

      <nav v-if="totalPages > 1" class="english-docs-admin__pager" aria-label="分页">
        <button type="button" :disabled="currentPage <= 1" @click="goToPage(currentPage - 1)">上一页</button>
        <span>{{ currentPage }} / {{ totalPages }}</span>
        <button type="button" :disabled="currentPage >= totalPages" @click="goToPage(currentPage + 1)">下一页</button>
      </nav>
    </section>
  </main>
</template>

<style scoped>
.english-docs-admin{max-width:1450px;margin:auto;padding:25px 0 80px}
.english-docs-admin__crumb{margin-bottom:22px;color:var(--text-muted);font-size:13px}
.english-docs-admin__crumb a{color:var(--primary)}
.english-docs-admin__hero{display:flex;justify-content:space-between;align-items:end;gap:30px;margin-bottom:28px}
.english-docs-admin__hero h1{margin:8px 0;font-size:clamp(34px,4vw,46px)}
.english-docs-admin__hero p:last-child{margin:0;color:var(--text-secondary);line-height:1.7}
.english-docs-admin__hero-side{display:flex;align-items:end;gap:14px;flex-shrink:0;flex-wrap:wrap}
.english-docs-admin__count{display:grid;min-width:100px;padding:11px 18px;border:1px solid var(--border);border-radius:16px;background:var(--bg-surface);text-align:center}
.english-docs-admin__count strong{color:var(--primary);font-size:30px;line-height:1.2}
.english-docs-admin__count span{color:var(--text-muted);font-size:12px}
.english-docs-admin__create,.english-docs-admin__taxonomy{display:inline-flex;align-items:center;padding:11px 18px;border-radius:9px;white-space:nowrap;font-size:14px;line-height:1.4}
.english-docs-admin__create{background:var(--primary);color:var(--on-primary)}
.english-docs-admin__taxonomy{border:1px solid var(--border);background:var(--bg-surface);color:var(--primary)}
.english-docs-admin__create:hover{background:var(--primary-hover)}
.english-docs-admin__taxonomy:hover{border-color:var(--primary)}

.english-docs-admin__filters{display:grid;gap:16px;margin-bottom:26px;padding:22px 24px;border:1px solid var(--border);border-radius:18px;background:var(--bg-surface)}
.english-docs-admin__filter-head{display:flex;align-items:end;justify-content:space-between;gap:16px;flex-wrap:wrap}
.english-docs-admin__filter-head h2{margin:4px 0 0;font-size:21px}
.english-docs-admin__filter-head>p{margin:0;color:var(--text-muted);font-size:13px;line-height:1.6}
.english-docs-admin__filter-row{display:grid;grid-template-columns:82px minmax(0,1fr);gap:14px;align-items:start}
.english-docs-admin__filter-label{padding-top:7px;color:var(--text-muted);font-size:13px;font-weight:650;white-space:nowrap}
.english-docs-admin__chips{display:flex;flex-wrap:wrap;gap:9px}
.english-docs-admin .english-docs-admin__chip{display:inline-flex;align-items:center;gap:6px;padding:7px 14px;border:1px solid var(--border);border-radius:999px;background:var(--bg-page);color:var(--text-secondary);font:inherit;font-size:13px;line-height:1.5;cursor:pointer;transition:color 160ms ease,background-color 160ms ease,border-color 160ms ease}
.english-docs-admin .english-docs-admin__chip em{font-style:normal;font-size:12px;color:var(--text-muted)}
.english-docs-admin .english-docs-admin__chip:hover{border-color:var(--primary);color:var(--primary)}
.english-docs-admin .english-docs-admin__chip.active{border-color:var(--primary);background:var(--primary);color:var(--on-primary);font-weight:650}
.english-docs-admin .english-docs-admin__chip.active em{color:var(--on-primary);opacity:.85}
.english-docs-admin__filter-hint{margin:0;padding:8px 12px;border:1px dashed var(--border-strong);border-radius:10px;color:var(--text-muted);font-size:13px;line-height:1.6}
.english-docs-admin__filter-error{margin:0;padding:10px 14px;border:1px solid var(--accent);border-radius:10px;color:var(--accent);font-size:13px;line-height:1.6}
.english-docs-admin__filter-error a{color:var(--primary);margin-left:6px}

.english-docs-admin__catalog{padding-top:24px;border-top:1px solid var(--border)}
.english-docs-admin__toolbar{display:flex;justify-content:space-between;align-items:end;gap:20px;margin-bottom:19px;flex-wrap:wrap}
.english-docs-admin__title-line{display:flex;align-items:baseline;gap:10px;flex-wrap:wrap}
.english-docs-admin__toolbar h2{margin:5px 0 0;font-size:23px}
.english-docs-admin__result-count{color:var(--text-muted);font-size:13px}
.english-docs-admin__search-note{margin:5px 0 0;color:var(--text-muted);font-size:13px}
.english-docs-admin__search{display:flex;align-items:center;gap:8px;box-sizing:border-box;width:min(100%,430px);height:46px;padding:0 6px 0 15px;border:1px solid var(--border);border-radius:999px;background:var(--bg-surface);color:var(--text-muted);transition:border-color .18s ease,box-shadow .18s ease}
.english-docs-admin__search:focus-within{border-color:var(--primary);box-shadow:0 0 0 3px var(--primary-soft)}
.english-docs-admin__search>svg{width:18px;height:18px;flex-shrink:0;fill:none;stroke:currentColor;stroke-width:1.7;stroke-linecap:round}
.english-docs-admin .english-docs-admin__search input{box-sizing:border-box;flex:1;min-width:0;height:100%;margin:0;padding:0;border:0;border-radius:0;background:transparent;color:var(--text-primary);font:inherit;font-size:14px;outline:none;box-shadow:none;appearance:none}
.english-docs-admin__search input::placeholder{color:var(--text-muted);opacity:.85}
.english-docs-admin__search input::-webkit-search-cancel-button{display:none}
.english-docs-admin .english-docs-admin__search-clear{display:grid;place-items:center;width:28px;height:28px;padding:0;border:0;border-radius:50%;background:transparent;color:var(--text-muted);font:inherit;font-size:17px;line-height:1;cursor:pointer}
.english-docs-admin .english-docs-admin__search-clear:hover{background:var(--bg-subtle);color:var(--primary)}
.english-docs-admin .english-docs-admin__search-submit{height:34px;padding:0 16px;border:0;border-radius:999px;background:var(--primary);color:var(--on-primary);font:inherit;font-size:13px;font-weight:600;white-space:nowrap;cursor:pointer;transition:background-color .18s ease}
.english-docs-admin .english-docs-admin__search-submit:hover{background:var(--primary-hover)}

.english-docs-admin__grid{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:14px}
.english-docs-admin__card{display:flex;min-height:265px;flex-direction:column;padding:21px;border:1px solid var(--border);border-radius:17px;background:var(--bg-surface);box-shadow:0 2px 8px rgb(0 0 0/.025)}
.english-docs-admin__card:hover{border-color:var(--primary)}
.english-docs-admin__card-top{display:flex;justify-content:space-between;align-items:center;gap:8px}
.english-docs-admin__card-badges{display:flex;align-items:center;gap:8px}
.english-docs-admin__kind{padding:5px 9px;border:1px solid var(--border-strong);border-radius:999px;color:var(--accent);font-size:11px;font-weight:700}
.english-docs-admin__status{color:var(--text-muted);font-size:12px;white-space:nowrap}
.english-docs-admin__status.published{color:var(--primary)}
.english-docs-admin__unclassified{padding:3px 8px;border-radius:999px;background:var(--bg-subtle);color:var(--text-muted);font-size:11px}
.english-docs-admin__card h3{margin:17px 0 8px;font-size:19px;line-height:1.35}
.english-docs-admin__card>p{margin:0;color:var(--text-secondary);font-size:13px;line-height:1.7}
.english-docs-admin__categories{display:flex;flex-wrap:wrap;gap:6px;margin:12px 0 0}
.english-docs-admin__category{padding:4px 9px;border-radius:999px;background:var(--primary-soft);color:var(--primary);font-size:11px;line-height:1.5}
.english-docs-admin__actions{display:flex;gap:7px;margin-top:auto;padding-top:15px;border-top:1px solid var(--border)}
.english-docs-admin__actions a{padding:8px 12px;border:1px solid var(--border-strong);border-radius:8px;color:var(--primary);font-size:13px;line-height:1.5}
.english-docs-admin__actions button{padding:8px 12px;border:1px solid var(--border-strong);border-radius:8px;background:var(--bg-surface);color:var(--text-primary);font:inherit;font-size:13px;line-height:1.5;cursor:pointer}
.english-docs-admin__actions button:hover:not(:disabled){border-color:var(--primary);color:var(--primary)}
.english-docs-admin__actions button:disabled{opacity:.45;cursor:default}
.english-docs-admin__actions .english-docs-admin__delete{margin-left:auto;color:var(--accent)}
.english-docs-admin__confirm{margin-top:12px;padding:12px;border:1px solid var(--border);border-radius:10px;background:var(--bg-page)}
.english-docs-admin__confirm p{margin:0;color:var(--text-secondary);font-size:13px;line-height:1.6}
.english-docs-admin__confirm .english-docs-admin__actions{margin-top:8px;padding-top:0;border-top:0}
.english-docs-admin__confirm .english-docs-admin__delete{margin-left:0}

.english-docs-admin__empty{grid-column:1/-1;padding:55px 10px;color:var(--text-muted);text-align:center}
.english-docs-admin__empty p{margin:0}
.english-docs-admin .english-docs-admin__clear{margin-top:12px;padding:8px 14px;border:1px solid var(--border-strong);border-radius:8px;background:var(--bg-surface);color:var(--primary);font:inherit;font-size:13px;cursor:pointer}
.english-docs-admin__error,.english-docs-admin__notice{margin:0 0 14px;padding:12px 16px;border-radius:10px;line-height:1.7}
.english-docs-admin__error{border:1px solid var(--accent);color:var(--accent)}
.english-docs-admin__notice{background:var(--primary-soft);color:var(--primary)}

.english-docs-admin__pager{display:flex;justify-content:center;align-items:center;gap:12px;margin-top:26px;color:var(--text-muted);font-size:13px}
.english-docs-admin__pager button{padding:8px 13px;border:1px solid var(--border-strong);border-radius:8px;background:var(--bg-surface);color:var(--text-primary);font:inherit;cursor:pointer}
.english-docs-admin__pager button:hover:not(:disabled){border-color:var(--primary);color:var(--primary)}
.english-docs-admin__pager button:disabled{opacity:.45;cursor:default}

@media(max-width:1100px){
  .english-docs-admin__grid{grid-template-columns:repeat(2,minmax(0,1fr))}
  .english-docs-admin__hero{align-items:start;flex-direction:column}
}
@media(max-width:720px){
  .english-docs-admin__grid{grid-template-columns:1fr}
  .english-docs-admin__filter-row{grid-template-columns:1fr;gap:6px}
  .english-docs-admin__filter-label{padding-top:0}
  .english-docs-admin__filters{padding:18px}
  .english-docs-admin__toolbar{align-items:start}
}
</style>