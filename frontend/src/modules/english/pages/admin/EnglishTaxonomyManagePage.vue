<script setup>
/**
 * EnglishTaxonomyManagePage.vue：世界与随笔共享分类体系管理页。
 * 职责范围：按“主题 / 文体 / 用途”三个维度展示一级分类与二级分类，支持搜索、新增、编辑与停用。
 * 主要依赖：vue、vue-router、../../../../shared/ui/PublicSelect、../../../../shared/viewMode、../../../../shared/http、../../api/englishRwApi。
 */

import { computed, nextTick, onMounted, ref, watch } from 'vue'
import { RouterLink } from 'vue-router'
import PublicSelect from '../../../../shared/ui/PublicSelect.vue'
import { accountPath } from '../../../../shared/viewMode'
import { errorMessage } from '../../../../shared/http'
import { getTaxonomy, createTerm, updateTerm, disableTerm } from '../../api/englishRwApi'

const DIMENSIONS = [
  { value: 'TOPIC', label: '主题分类', description: '世界文章的一级分类（知识领域）与二级主题' },
  { value: 'GENRE', label: '文体', description: '文章体裁与细分文体' },
  { value: 'PURPOSE', label: '用途', description: '写作与表达目的，仅一级分类' },
]

const terms = ref([])
const error = ref('')
const notice = ref('')
const formError = ref('')
const busy = ref(false)
const loading = ref(true)
const search = ref('')
const activeDimension = ref('TOPIC')
const activeRootId = ref('')
const pending = ref(null)
const formOpen = ref(false)
const editing = ref(null)
const formPanel = ref(null)
const form = ref(blankForm())

function blankForm(overrides = {}) {
  return { dimension: 'TOPIC', parentId: null, name: '', nameEn: '', slug: '', description: '', sortOrder: 0, ...overrides }
}

function childLabelFor(dimension) {
  if (dimension === 'TOPIC') return '二级主题'
  if (dimension === 'GENRE') return '二级文体'
  return '下级分类'
}

function sortTerms(items) {
  return [...items].sort((a, b) => (Number(a.sortOrder) || 0) - (Number(b.sortOrder) || 0) || Number(a.id) - Number(b.id))
}

const dimensionTabs = computed(() => DIMENSIONS.map((dimension) => {
  const items = terms.value.filter((term) => term.dimension === dimension.value)
  return {
    ...dimension,
    roots: items.filter((term) => !term.parentId).length,
    children: items.reduce((sum, term) => sum + (term.children?.length || 0), 0),
  }
}))

const activeDimensionMeta = computed(() => DIMENSIONS.find((item) => item.value === activeDimension.value) || DIMENSIONS[0])
const childLabel = computed(() => childLabelFor(activeDimension.value))
const keyword = computed(() => search.value.trim().toLowerCase())

const dimensionRoots = computed(() => sortTerms(
  terms.value.filter((term) => term.dimension === activeDimension.value && !term.parentId),
))

function matches(term) {
  return [term.name, term.nameEn, term.slug].join(' ').toLowerCase().includes(keyword.value)
}

const visibleRoots = computed(() => {
  if (!keyword.value) return dimensionRoots.value
  return dimensionRoots.value.filter((root) => matches(root) || (root.children || []).some(matches))
})

const activeRoot = computed(() => dimensionRoots.value.find((root) => String(root.id) === activeRootId.value) || null)
const activeChildren = computed(() => {
  if (!activeRoot.value) return []
  const children = Array.isArray(activeRoot.value.children) ? activeRoot.value.children : []
  if (!keyword.value) return children
  return children.filter(matches)
})

const formParents = computed(() => [
  { value: '', label: '无（作为一级分类）' },
  ...dimensionRootsFor(form.value.dimension)
    .filter((root) => root.enabled && String(root.id) !== String(editing.value ?? ''))
    .map((root) => ({ value: String(root.id), label: root.name })),
])

function dimensionRootsFor(dimension) {
  return sortTerms(terms.value.filter((term) => term.dimension === dimension && !term.parentId))
}

const formTitle = computed(() => {
  if (editing.value) return '编辑分类'
  if (form.value.parentId) return `新增${childLabelFor(form.value.dimension)}`
  return '新增一级分类'
})

const totalCounts = computed(() => {
  const roots = terms.value.filter((term) => !term.parentId).length
  const children = terms.value.reduce((sum, term) => sum + (term.children?.length || 0), 0)
  return { roots, children }
})

watch(search, () => {
  if (activeRoot.value && keyword.value && !visibleRoots.value.some((root) => String(root.id) === activeRootId.value)) {
    activeRootId.value = ''
  }
})

async function load() {
  loading.value = true
  error.value = ''
  try {
    const tree = await getTaxonomy(true)
    terms.value = Array.isArray(tree) ? tree : []
    if (activeRootId.value && !dimensionRoots.value.some((root) => String(root.id) === activeRootId.value)) {
      activeRootId.value = ''
    }
  } catch (cause) {
    error.value = errorMessage(cause)
  } finally {
    loading.value = false
  }
}

onMounted(load)

function selectDimension(value) {
  if (activeDimension.value === value) return
  activeDimension.value = value
  activeRootId.value = ''
  search.value = ''
  pending.value = null
  reset()
}

function selectRoot(root) {
  const id = String(root.id)
  activeRootId.value = activeRootId.value === id ? '' : id
  pending.value = null
}

function reset() {
  editing.value = null
  formError.value = ''
  formOpen.value = false
  form.value = blankForm({ dimension: activeDimension.value })
}

async function focusForm() {
  formOpen.value = true
  await nextTick()
  formPanel.value?.scrollIntoView?.({ behavior: 'smooth', block: 'center' })
}

function openCreateRoot() {
  editing.value = null
  formError.value = ''
  const roots = dimensionRootsFor(activeDimension.value)
  const nextSort = roots.length ? Math.max(...roots.map((root) => Number(root.sortOrder) || 0)) + 1 : 0
  form.value = blankForm({ dimension: activeDimension.value, parentId: null, sortOrder: nextSort })
  pending.value = null
  focusForm()
}

function openCreateChild() {
  if (!activeRoot.value || !activeRoot.value.enabled || activeDimension.value === 'PURPOSE') return
  editing.value = null
  formError.value = ''
  const children = activeRoot.value.children || []
  const nextSort = children.length ? Math.max(...children.map((child) => Number(child.sortOrder) || 0)) + 1 : 0
  form.value = blankForm({
    dimension: activeDimension.value,
    parentId: String(activeRoot.value.id),
    sortOrder: nextSort,
  })
  pending.value = null
  focusForm()
}

function edit(term) {
  pending.value = null
  formError.value = ''
  editing.value = term.id
  form.value = {
    id: term.id,
    dimension: term.dimension,
    parentId: term.parentId ? String(term.parentId) : null,
    name: term.name || '',
    nameEn: term.nameEn || '',
    slug: term.slug || '',
    description: term.description || '',
    sortOrder: Number(term.sortOrder) || 0,
  }
  focusForm()
}

function setFormDimension(value) {
  if (editing.value) return
  form.value = { ...form.value, dimension: value, parentId: null }
}

async function save() {
  if (busy.value) return
  busy.value = true
  formError.value = ''
  error.value = ''
  notice.value = ''
  try {
    const payload = {
      dimension: form.value.dimension,
      parentId: form.value.parentId ? String(form.value.parentId) : null,
      name: String(form.value.name || '').trim(),
      nameEn: String(form.value.nameEn || '').trim(),
      slug: String(form.value.slug || '').trim(),
      description: String(form.value.description || '').trim(),
      sortOrder: Number(form.value.sortOrder) || 0,
    }
    const wasEditing = Boolean(editing.value)
    const editedId = editing.value
    const editedIsRoot = wasEditing && !form.value.parentId
    const saved = wasEditing ? await updateTerm(editedId, payload) : await createTerm(payload)
    const savedDimension = payload.dimension
    const savedParentId = payload.parentId
    const savedId = saved?.id ?? editedId
    reset()
    activeDimension.value = savedDimension
    if (wasEditing) {
      if (editedIsRoot) activeRootId.value = String(savedId)
      else if (activeRootId.value && String(activeRootId.value) !== String(savedParentId)) activeRootId.value = ''
      else if (!activeRootId.value) activeRootId.value = String(savedParentId)
    } else if (savedParentId) {
      activeRootId.value = String(savedParentId)
    } else if (savedId) {
      activeRootId.value = String(savedId)
    }
    await load()
    notice.value = wasEditing ? '分类已更新。' : '分类已新增。'
  } catch (cause) {
    formError.value = errorMessage(cause)
  } finally {
    busy.value = false
  }
}

async function disable() {
  if (!pending.value || busy.value) return
  busy.value = true
  error.value = ''
  notice.value = ''
  try {
    const name = pending.value.name
    await disableTerm(pending.value.id)
    pending.value = null
    await load()
    notice.value = `“${name}”已停用，历史引用仍然保留。`
  } catch (cause) {
    error.value = errorMessage(cause)
  } finally {
    busy.value = false
  }
}
</script>

<template>
  <main class="taxonomy-admin">
    <nav class="taxonomy-admin__crumb"><RouterLink :to="accountPath('/english/manage/world')">← 世界管理</RouterLink><span>/</span><span>分类体系</span></nav>

    <header class="taxonomy-admin__hero">
      <div>
        <p class="public-eyebrow">WORLD &amp; ESSAYS TAXONOMY</p>
        <h1>世界与随笔分类</h1>
        <p>主题、文体与用途由世界文章和随笔共享。停用分类会保留历史引用。</p>
      </div>
      <div class="taxonomy-admin__stats" aria-label="分类统计">
        <div class="taxonomy-admin__stat"><strong>{{ totalCounts.roots }}</strong><span>一级分类</span></div>
        <div class="taxonomy-admin__stat"><strong>{{ totalCounts.children }}</strong><span>二级分类</span></div>
      </div>
    </header>

    <p v-if="error" class="taxonomy-admin__alert taxonomy-admin__alert--error" role="alert">{{ error }}</p>
    <p v-if="notice" class="taxonomy-admin__alert taxonomy-admin__alert--notice" role="status">{{ notice }}</p>

    <section class="taxonomy-admin__panel">
      <div class="taxonomy-admin__panel-head">
        <div>
          <p class="public-eyebrow">CLASSIFICATION SYSTEM</p>
          <h2>分类体系</h2>
          <p>{{ activeDimensionMeta.description }}</p>
        </div>
        <button type="button" class="taxonomy-admin__btn taxonomy-admin__btn--primary" @click="openCreateRoot">＋ 新增一级分类</button>
      </div>

      <div class="taxonomy-admin__tabs" role="tablist" aria-label="分类维度">
        <button
          v-for="tab in dimensionTabs"
          :key="tab.value"
          type="button"
          role="tab"
          class="taxonomy-admin__tab"
          :class="{ active: activeDimension === tab.value }"
          :aria-selected="activeDimension === tab.value"
          @click="selectDimension(tab.value)"
        >
          <strong>{{ tab.label }}</strong>
          <span>{{ tab.roots }} 个一级<template v-if="tab.value !== 'PURPOSE'"> · {{ tab.children }} 个二级</template></span>
        </button>
      </div>

      <div class="taxonomy-admin__toolbar">
        <div class="taxonomy-admin__search" role="search">
          <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.6-3.6"/></svg>
          <input v-model="search" type="search" :placeholder="`搜索${activeDimensionMeta.label}的名称、英文名或标识…`" aria-label="搜索分类" autocomplete="off">
          <button v-if="search" type="button" class="taxonomy-admin__search-clear" aria-label="清空搜索" @click="search = ''">×</button>
        </div>
        <span class="taxonomy-admin__toolbar-count">当前显示 {{ visibleRoots.length }} 个一级分类</span>
      </div>

      <p v-if="loading" class="taxonomy-admin__hint">正在读取分类体系…</p>
      <div v-else class="taxonomy-admin__browser">
        <div class="taxonomy-admin__row">
          <span class="taxonomy-admin__label">一级分类</span>
          <div class="taxonomy-admin__chips" role="group" aria-label="一级分类">
            <button
              v-for="root in visibleRoots"
              :key="root.id"
              type="button"
              class="taxonomy-admin__chip"
              :class="{ active: activeRootId === String(root.id), off: !root.enabled }"
              :aria-pressed="activeRootId === String(root.id)"
              @click="selectRoot(root)"
            >
              {{ root.name }}
              <em v-if="activeDimension !== 'PURPOSE'">{{ root.children?.length || 0 }}</em>
              <small v-if="!root.enabled">已停用</small>
            </button>
            <p v-if="!visibleRoots.length" class="taxonomy-admin__hint">没有匹配的一级分类。</p>
          </div>
        </div>

        <div class="taxonomy-admin__row">
          <span class="taxonomy-admin__label">{{ activeDimension === 'PURPOSE' ? '用途详情' : childLabel }}</span>
          <div v-if="activeRoot && activeDimension !== 'PURPOSE'" class="taxonomy-admin__children">
            <div class="taxonomy-admin__children-head">
              <span><strong>{{ activeRoot.name }}</strong> 下的{{ childLabel }}<template v-if="keyword">（搜索筛选）</template></span>
              <button type="button" class="taxonomy-admin__btn taxonomy-admin__btn--small" :disabled="!activeRoot.enabled" @click="openCreateChild">＋ 新增{{ childLabel }}</button>
            </div>
            <p v-if="!activeRoot.enabled" class="taxonomy-admin__hint">该一级分类已停用，启用后才能继续新增下级分类。</p>
            <div v-if="activeChildren.length" class="taxonomy-admin__child-list">
              <div v-for="child in activeChildren" :key="child.id" class="taxonomy-admin__child-row">
                <div class="taxonomy-admin__child-main">
                  <strong>{{ child.name }}</strong>
                  <span>{{ child.nameEn }}</span>
                  <code>{{ child.slug }}</code>
                </div>
                <span class="taxonomy-admin__badge" :class="{ off: !child.enabled }">{{ child.enabled ? '启用' : '已停用' }}</span>
                <div class="taxonomy-admin__row-actions">
                  <button type="button" class="taxonomy-admin__btn taxonomy-admin__btn--small" @click="edit(child)">编辑</button>
                  <button type="button" class="taxonomy-admin__btn taxonomy-admin__btn--small" :disabled="!child.enabled" @click="pending = child">停用</button>
                </div>
              </div>
            </div>
            <p v-else class="taxonomy-admin__hint">{{ keyword ? `没有匹配的${childLabel}。` : `该分类下暂无${childLabel}。` }}</p>
          </div>
          <p v-else class="taxonomy-admin__hint">{{ activeDimension === 'PURPOSE' ? '点击上方一级分类，可在下方查看详情、编辑或停用。' : `选择一级分类后，查看并管理${childLabel}。` }}</p>
        </div>
      </div>
    </section>

    <section v-if="activeRoot" class="taxonomy-admin__panel taxonomy-admin__detail">
      <div class="taxonomy-admin__detail-head">
        <div>
          <p class="public-eyebrow">CURRENT CATEGORY</p>
          <h2>{{ activeRoot.name }} <span class="taxonomy-admin__badge" :class="{ off: !activeRoot.enabled }">{{ activeRoot.enabled ? '启用' : '已停用' }}</span></h2>
          <p class="taxonomy-admin__detail-en">{{ activeRoot.nameEn }}</p>
        </div>
        <div class="taxonomy-admin__detail-actions">
          <button type="button" class="taxonomy-admin__btn" @click="edit(activeRoot)">编辑一级分类</button>
          <button type="button" class="taxonomy-admin__btn taxonomy-admin__btn--danger" :disabled="!activeRoot.enabled" @click="pending = activeRoot">停用</button>
        </div>
      </div>
      <dl class="taxonomy-admin__detail-grid">
        <div><dt>稳定标识</dt><dd><code>{{ activeRoot.slug }}</code></dd></div>
        <div><dt>排序</dt><dd>{{ activeRoot.sortOrder ?? 0 }}</dd></div>
        <div><dt>下级数量</dt><dd>{{ activeDimension === 'PURPOSE' ? '无下级' : (activeRoot.children?.length || 0) + ' 个' + childLabel }}</dd></div>
        <div class="wide"><dt>说明</dt><dd>{{ activeRoot.description || '暂无说明' }}</dd></div>
      </dl>
    </section>

    <section v-if="pending" class="taxonomy-admin__confirm" role="alert">
      <div>
        <strong>确认停用“{{ pending.name }}”？</strong>
        <p>{{ pending.parentId ? '停用后它将不再出现在新文章的分类选项中，历史引用仍然保留。' : `停用后它将不再出现在分类筛选中，其下${childLabel}也停止出现在新文章的分类选项中，历史引用仍然保留。` }}</p>
      </div>
      <div class="taxonomy-admin__detail-actions">
        <button type="button" class="taxonomy-admin__btn" @click="pending = null">取消</button>
        <button type="button" class="taxonomy-admin__btn taxonomy-admin__btn--danger" :disabled="busy" @click="disable">确认停用</button>
      </div>
    </section>

    <section v-if="formOpen" ref="formPanel" class="taxonomy-admin__panel taxonomy-admin__form-panel">
      <div class="taxonomy-admin__panel-head">
        <div>
          <p class="public-eyebrow">{{ editing ? 'EDIT CATEGORY' : 'NEW CATEGORY' }}</p>
          <h2>{{ formTitle }}</h2>
          <p v-if="form.parentId">所属一级分类：{{ formParents.find((item) => item.value === String(form.parentId))?.label || '—' }}</p>
        </div>
        <button type="button" class="taxonomy-admin__btn taxonomy-admin__btn--small" @click="reset">关闭</button>
      </div>
      <p v-if="formError" class="taxonomy-admin__alert taxonomy-admin__alert--error" role="alert">{{ formError }}</p>
      <div class="taxonomy-admin__form-grid">
        <div class="taxonomy-admin__field">
          <PublicSelect :model-value="form.dimension" :disabled="Boolean(editing)" label="维度" :options="DIMENSIONS.map((item) => ({ value: item.value, label: item.label }))" @update:model-value="setFormDimension" />
        </div>
        <div v-if="form.dimension !== 'PURPOSE'" class="taxonomy-admin__field">
          <PublicSelect :model-value="form.parentId ? String(form.parentId) : ''" :disabled="Boolean(editing)" label="父分类" :options="formParents" @update:model-value="form = { ...form, parentId: $event ? String($event) : null }" />
        </div>
        <label>
          <span>中文名称</span>
          <input v-model="form.name" maxlength="100" placeholder="例如：文化与传统">
        </label>
        <label>
          <span>英文名称</span>
          <input v-model="form.nameEn" maxlength="150" placeholder="例如：Culture and Traditions">
        </label>
        <label>
          <span>稳定标识</span>
          <input v-model="form.slug" :disabled="Boolean(editing)" placeholder="例如：digital-life" maxlength="100">
        </label>
        <label>
          <span>排序</span>
          <input v-model.number="form.sortOrder" type="number" min="0" step="1">
        </label>
        <label class="wide">
          <span>说明</span>
          <textarea v-model="form.description" rows="2" maxlength="500" placeholder="可选，用于说明此分类的适用范围"></textarea>
        </label>
      </div>
      <div class="taxonomy-admin__form-actions">
        <button type="button" class="taxonomy-admin__btn taxonomy-admin__btn--primary" :disabled="busy" @click="save">{{ busy ? '正在保存…' : '保存分类' }}</button>
        <button type="button" class="taxonomy-admin__btn" :disabled="busy" @click="reset">取消</button>
        <span v-if="editing" class="taxonomy-admin__hint">编辑时维度、父分类与稳定标识不可修改。</span>
      </div>
    </section>
  </main>
</template>

<style scoped>
.taxonomy-admin{max-width:1280px;margin:auto;padding:26px 0 90px;color:var(--text-primary)}
.taxonomy-admin__crumb{display:flex;align-items:center;gap:8px;margin-bottom:20px;color:var(--text-muted);font-size:13px}
.taxonomy-admin__crumb a{color:var(--primary)}
.taxonomy-admin__hero{display:flex;justify-content:space-between;align-items:end;gap:24px;margin-bottom:24px;flex-wrap:wrap}
.taxonomy-admin__hero h1{margin:8px 0 10px;font-size:clamp(32px,4vw,44px);line-height:1.2}
.taxonomy-admin__hero p:last-child{margin:0;color:var(--text-secondary);line-height:1.8}
.taxonomy-admin__stats{display:flex;gap:12px}
.taxonomy-admin__stat{display:grid;min-width:104px;padding:12px 18px;border:1px solid var(--border);border-radius:16px;background:var(--bg-surface);text-align:center}
.taxonomy-admin__stat strong{color:var(--primary);font-size:28px;line-height:1.2}
.taxonomy-admin__stat span{color:var(--text-muted);font-size:12px}

.taxonomy-admin__alert{margin:0 0 16px;padding:12px 16px;border-radius:12px;line-height:1.7}
.taxonomy-admin__alert--error{border:1px solid var(--accent);color:var(--accent)}
.taxonomy-admin__alert--notice{background:var(--primary-soft);color:var(--primary)}

.taxonomy-admin__panel{margin-bottom:20px;padding:24px;border:1px solid var(--border);border-radius:18px;background:var(--bg-surface)}
.taxonomy-admin__panel-head{display:flex;justify-content:space-between;align-items:start;gap:18px;margin-bottom:18px;flex-wrap:wrap}
.taxonomy-admin__panel-head h2{margin:5px 0 6px;font-size:23px}
.taxonomy-admin__panel-head p:last-child{margin:0;color:var(--text-secondary);font-size:13px;line-height:1.7}

.taxonomy-admin__tabs{display:flex;gap:10px;margin-bottom:18px;flex-wrap:wrap}
.taxonomy-admin__tab{display:grid;gap:4px;min-width:180px;padding:12px 16px;border:1px solid var(--border);border-radius:14px;background:var(--bg-page);color:var(--text-secondary);font:inherit;text-align:left;cursor:pointer;transition:border-color 160ms ease,background-color 160ms ease,color 160ms ease}
.taxonomy-admin__tab strong{font-size:15px}
.taxonomy-admin__tab span{color:var(--text-muted);font-size:12px}
.taxonomy-admin__tab:hover{border-color:var(--primary);color:var(--primary)}
.taxonomy-admin__tab.active{border-color:var(--primary);background:var(--primary-soft);color:var(--primary)}
.taxonomy-admin__tab.active span{color:var(--primary);opacity:.85}

.taxonomy-admin__toolbar{display:flex;justify-content:space-between;align-items:center;gap:14px;margin-bottom:18px;flex-wrap:wrap}
.taxonomy-admin__search{display:flex;align-items:center;gap:9px;box-sizing:border-box;flex:1;min-width:240px;max-width:460px;height:44px;padding:0 7px 0 15px;border:1px solid var(--border);border-radius:999px;background:var(--bg-page);color:var(--text-muted);transition:border-color .18s ease,box-shadow .18s ease,background-color .18s ease}
.taxonomy-admin__search:focus-within{border-color:var(--primary);background:var(--bg-surface);box-shadow:0 0 0 3px var(--primary-soft)}
.taxonomy-admin__search>svg{width:18px;height:18px;flex-shrink:0;fill:none;stroke:currentColor;stroke-width:1.7;stroke-linecap:round}
.taxonomy-admin .taxonomy-admin__search input{box-sizing:border-box;flex:1;min-width:0;height:100%;margin:0;padding:0;border:0;border-radius:0;background:transparent;color:var(--text-primary);font:inherit;font-size:14px;outline:none;box-shadow:none;appearance:none}
.taxonomy-admin__search input::placeholder{color:var(--text-muted);opacity:.85}
.taxonomy-admin__search input::-webkit-search-cancel-button{display:none}
.taxonomy-admin .taxonomy-admin__search-clear{display:grid;place-items:center;width:28px;height:28px;padding:0;border:0;border-radius:50%;background:transparent;color:var(--text-muted);font:inherit;font-size:17px;line-height:1;cursor:pointer}
.taxonomy-admin .taxonomy-admin__search-clear:hover{background:var(--bg-subtle);color:var(--primary)}
.taxonomy-admin__toolbar-count{color:var(--text-muted);font-size:13px}

.taxonomy-admin__browser{display:grid;gap:18px}
.taxonomy-admin__row{display:grid;grid-template-columns:92px minmax(0,1fr);gap:14px;align-items:start}
.taxonomy-admin__label{padding-top:8px;color:var(--text-muted);font-size:13px;font-weight:650;white-space:nowrap}
.taxonomy-admin__chips{display:flex;flex-wrap:wrap;gap:9px}
.taxonomy-admin .taxonomy-admin__chip{display:inline-flex;align-items:center;gap:6px;padding:8px 14px;border:1px solid var(--border);border-radius:999px;background:var(--bg-page);color:var(--text-secondary);font:inherit;font-size:13px;line-height:1.5;cursor:pointer;transition:border-color 160ms ease,background-color 160ms ease,color 160ms ease}
.taxonomy-admin .taxonomy-admin__chip em{display:inline-grid;place-items:center;min-width:20px;height:20px;padding:0 5px;border-radius:999px;background:var(--bg-subtle);color:var(--text-muted);font-style:normal;font-size:11px}
.taxonomy-admin .taxonomy-admin__chip small{font-size:11px;color:var(--accent)}
.taxonomy-admin .taxonomy-admin__chip:hover{border-color:var(--primary);color:var(--primary)}
.taxonomy-admin .taxonomy-admin__chip.active{border-color:var(--primary);background:var(--primary);color:var(--on-primary);font-weight:650}
.taxonomy-admin .taxonomy-admin__chip.active em{background:color-mix(in srgb,var(--on-primary) 20%,transparent);color:var(--on-primary)}
.taxonomy-admin .taxonomy-admin__chip.active small{color:var(--on-primary);opacity:.85}
.taxonomy-admin .taxonomy-admin__chip.off{border-style:dashed}

.taxonomy-admin__hint{margin:0;color:var(--text-muted);font-size:13px;line-height:1.7}
.taxonomy-admin__children{display:grid;gap:12px;min-width:0}
.taxonomy-admin__children-head{display:flex;align-items:center;justify-content:space-between;gap:12px;flex-wrap:wrap;color:var(--text-secondary);font-size:13px}
.taxonomy-admin__child-list{display:grid;gap:8px}
.taxonomy-admin__child-row{display:flex;align-items:center;gap:12px;padding:11px 14px;border:1px solid var(--border);border-radius:12px;background:var(--bg-page);flex-wrap:wrap}
.taxonomy-admin__child-main{display:flex;align-items:baseline;gap:10px;flex:1;min-width:220px;flex-wrap:wrap}
.taxonomy-admin__child-main strong{font-size:14px}
.taxonomy-admin__child-main span{color:var(--text-secondary);font-size:12px}
.taxonomy-admin__child-main code{padding:2px 6px;border-radius:6px;background:var(--bg-subtle);color:var(--text-muted);font-size:11px}
.taxonomy-admin__badge{display:inline-flex;align-items:center;padding:3px 9px;border-radius:999px;background:var(--primary-soft);color:var(--primary);font-size:11px;font-weight:650;white-space:nowrap}
.taxonomy-admin__badge.off{background:var(--bg-subtle);color:var(--text-muted)}
.taxonomy-admin__row-actions{display:flex;gap:7px;flex-shrink:0}

.taxonomy-admin .taxonomy-admin__btn{display:inline-flex;align-items:center;justify-content:center;gap:6px;padding:9px 14px;border:1px solid var(--border-strong);border-radius:9px;background:var(--bg-surface);color:var(--primary);font:inherit;font-size:13px;font-weight:600;line-height:1.4;white-space:nowrap;cursor:pointer;transition:border-color 160ms ease,background-color 160ms ease,color 160ms ease}
.taxonomy-admin .taxonomy-admin__btn:hover:not(:disabled){border-color:var(--primary);background:var(--bg-subtle)}
.taxonomy-admin .taxonomy-admin__btn:disabled{opacity:.45;cursor:default}
.taxonomy-admin .taxonomy-admin__btn--primary{border-color:var(--primary);background:var(--primary);color:var(--on-primary)}
.taxonomy-admin .taxonomy-admin__btn--primary:hover:not(:disabled){background:var(--primary-hover);border-color:var(--primary-hover);color:var(--on-primary)}
.taxonomy-admin .taxonomy-admin__btn--danger{color:var(--accent)}
.taxonomy-admin .taxonomy-admin__btn--small{padding:6px 10px;font-size:12px}

.taxonomy-admin__detail-head{display:flex;justify-content:space-between;align-items:start;gap:18px;margin-bottom:16px;flex-wrap:wrap}
.taxonomy-admin__detail-head h2{display:flex;align-items:center;gap:10px;margin:5px 0 4px;font-size:22px;flex-wrap:wrap}
.taxonomy-admin__detail-en{margin:0;color:var(--text-secondary);font-size:13px}
.taxonomy-admin__detail-actions{display:flex;gap:8px;flex-wrap:wrap}
.taxonomy-admin__detail-grid{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:14px;margin:0}
.taxonomy-admin__detail-grid>div{padding:12px 14px;border:1px solid var(--border);border-radius:12px;background:var(--bg-page);min-width:0}
.taxonomy-admin__detail-grid .wide{grid-column:1/-1}
.taxonomy-admin__detail-grid dt{color:var(--text-muted);font-size:12px;margin-bottom:5px}
.taxonomy-admin__detail-grid dd{margin:0;color:var(--text-secondary);font-size:13px;line-height:1.7;overflow-wrap:anywhere}
.taxonomy-admin__detail-grid code{font-size:12px;color:var(--text-primary)}

.taxonomy-admin__confirm{display:flex;justify-content:space-between;align-items:center;gap:18px;margin-bottom:20px;padding:16px 20px;border:1px solid var(--accent);border-radius:16px;background:var(--bg-surface);flex-wrap:wrap}
.taxonomy-admin__confirm strong{display:block;margin-bottom:4px;color:var(--text-primary)}
.taxonomy-admin__confirm p{margin:0;color:var(--text-secondary);font-size:13px;line-height:1.7}

.taxonomy-admin__form-panel{border-color:var(--primary)}
.taxonomy-admin__form-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:16px}
.taxonomy-admin__form-grid label,.taxonomy-admin__form-grid .taxonomy-admin__field{display:grid;gap:7px;min-width:0;color:var(--text-secondary);font-size:13px}
.taxonomy-admin__form-grid .wide{grid-column:1/-1}
.taxonomy-admin__form-grid input,.taxonomy-admin__form-grid textarea{box-sizing:border-box;width:100%;padding:11px 13px;border:1px solid var(--border-strong);border-radius:10px;background:var(--bg-page);color:var(--text-primary);font:inherit;line-height:1.6}
.taxonomy-admin__form-grid input:disabled{opacity:.6;cursor:not-allowed}
.taxonomy-admin__form-actions{display:flex;align-items:center;gap:10px;margin-top:18px;flex-wrap:wrap}

@media(max-width:760px){
  .taxonomy-admin__stats{width:100%}
  .taxonomy-admin__stat{flex:1}
  .taxonomy-admin__row{grid-template-columns:1fr;gap:6px}
  .taxonomy-admin__label{padding-top:0}
  .taxonomy-admin__form-grid,.taxonomy-admin__detail-grid{grid-template-columns:1fr}
  .taxonomy-admin__panel{padding:18px}
}
</style>