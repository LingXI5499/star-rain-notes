<script setup>
/**
 * PromptLibraryPage：提示词模板库首页（UI-01）。
 * 复用软件商店布局：左侧领域分类、右侧搜索/筛选/卡片网格/分页。
 */
import { computed, reactive, ref, watch } from 'vue'
import { useRoute } from 'vue-router'
import PromptCategoryRail from '../components/PromptCategoryRail.vue'
import PromptSearchBar from '../components/PromptSearchBar.vue'
import PromptFilters from '../components/PromptFilters.vue'
import PromptCard from '../components/PromptCard.vue'
import PromptPagination from '../components/PromptPagination.vue'
import { RECOMMENDED_KEYWORDS, usePromptSearch } from '../composables/usePromptSearch'
import { loadPromptDetail } from '../lib/promptRepository'
import { copyText } from '../lib/browserActions'
import { saveReturnPath } from '../lib/returnPath'
import { describeMatchedFields } from '../generated/engine/index.mjs'

const route = useRoute()
const {
  catalog, state, input, suggestions, suggestOpen, activeSuggestion, result, loading, updating,
  error, cardsBySlug, categoryById, tagById, environmentById, categoryCounts, activeFilters,
  activeSubcategories, contentPath, onInput, onCompositionStart, onCompositionEnd, onFocus, onBlur,
  moveSuggestion, selectSuggestion, onEnter, onEscape, selectCategory, changeFilter, resetFilters,
  setPage, pickKeyword, retry,
} = usePromptSearch()

watch(() => route.fullPath, fullPath => saveReturnPath(fullPath), { immediate: true })

const activeCategory = computed(() => categoryById.value.get(state.value.category) || null)
const activeSubcategory = computed(() => activeCategory.value?.children?.find(child => child.id === state.value.subcategory) || null)
const visibleCards = computed(() => result.value.items.map(item => {
  const card = cardsBySlug.value.get(item.slug)
  if (!card) return null
  return {
    card,
    category: categoryById.value.get(card.category) || null,
    subcategoryLabel: categoryById.value.get(card.category)?.children?.find(child => child.id === card.subcategory)?.label || '',
    matchedLabels: state.value.q ? describeMatchedFields(item.matchedFields) : [],
  }
}).filter(Boolean))

const copyStates = reactive({})
const rawCache = new Map()
const notice = ref('')
let noticeTimer = null
const copyTimers = {}

function setCopyState(slug, value, resetAfter = 0) {
  copyStates[slug] = value
  clearTimeout(copyTimers[slug])
  if (resetAfter) copyTimers[slug] = setTimeout(() => { copyStates[slug] = 'idle' }, resetAfter)
}
function setNotice(message) {
  notice.value = message
  clearTimeout(noticeTimer)
  if (message) noticeTimer = setTimeout(() => { notice.value = '' }, 4000)
}
async function onCopy(slug) {
  if (copyStates[slug] === 'loading') return
  if (rawCache.has(slug)) {
    const res = await copyText(rawCache.get(slug))
    setCopyState(slug, res.ok ? 'copied' : 'failed', 2200)
    if (!res.ok) setNotice(res.message)
    return
  }
  setCopyState(slug, 'loading')
  try {
    const detail = await loadPromptDetail(slug)
    rawCache.set(slug, detail.body)
    // 异步读取正文后浏览器可能已失去 transient activation：第二次点击为同步复制
    setCopyState(slug, 'second', 6000)
  } catch (failure) {
    setCopyState(slug, 'failed', 3000)
    setNotice(failure?.message || '模板内容加载失败，请打开详情页复制')
  }
}
function emptyTitle() {
  if (catalog.cards.length === 0) return '内容尚未建设'
  if (state.value.q) return `没有找到匹配“${state.value.q}”的模板`
  return '当前筛选条件下没有匹配的模板'
}
</script>

<template>
  <div class="prompt-page">
    <div class="store">
      <PromptCategoryRail
        :categories="catalog.categories" :counts="categoryCounts" :total="catalog.cards.length"
        :active="state.category" @select="selectCategory"
      />

      <div class="store__body">
        <header class="store__hero">
          <p class="public-eyebrow">PROMPT LIBRARY</p>
          <h1>提示词模板库</h1>
          <p class="store__intro">发现、填写并复用经过整理的 AI 提示词模板。搜索关键词，或按领域、场景、技术筛选；内容只在浏览器内生成与复制，不调用任何模型。</p>
        </header>

        <PromptSearchBar
          :model-value="input" :suggestions="suggestions" :open="suggestOpen" :active-index="activeSuggestion"
          :keywords="RECOMMENDED_KEYWORDS"
          @update:model-value="onInput" @compositionstart="onCompositionStart" @compositionend="onCompositionEnd"
          @focus="onFocus" @blur="onBlur" @enter="onEnter" @escape="onEscape" @move="moveSuggestion"
          @select="selectSuggestion" @pick="pickKeyword"
        />

        <PromptFilters
          :state="state" :tags="catalog.tags" :environments="catalog.environments"
          :subcategories="activeSubcategories" :active-filters="activeFilters"
          @change="changeFilter" @reset="resetFilters"
        />

        <div class="prompt-result-head">
          <p class="prompt-result-path">
            <RouterLink :to="contentPath('/prompts')">提示词</RouterLink>
            <template v-if="activeCategory"> <span aria-hidden="true">/</span> <span>{{ activeCategory.label }}</span></template>
            <template v-if="activeSubcategory"> <span aria-hidden="true">/</span> <span>{{ activeSubcategory.label }}</span></template>
          </p>
          <p class="prompt-result-count" role="status" aria-live="polite">
            <template v-if="loading">正在加载搜索索引…</template>
            <template v-else-if="updating">正在更新结果…</template>
            <template v-else>共 {{ result.total }} 个模板</template>
          </p>
        </div>

        <p v-if="notice" class="prompt-notice" role="status" aria-live="polite">{{ notice }}</p>

        <div v-if="error" class="prompt-state is-error" role="alert">
          <strong>{{ error.code === 'VERSION_MISMATCH' ? '内容版本不一致' : '搜索暂不可用' }}</strong>
          <p>{{ error.message }}</p>
          <button type="button" @click="retry">重试</button>
        </div>

        <div v-else-if="loading && !result.items.length" class="prompt-state" role="status">
          <strong>正在加载搜索索引…</strong>
          <p>首次搜索需要加载索引，加载完成后会自动显示结果。</p>
        </div>

        <div v-else-if="!visibleCards.length" class="prompt-state" role="status">
          <strong>{{ emptyTitle() }}</strong>
          <p v-if="state.q">可以换一个关键词，或清除部分筛选条件后再试。搜索只匹配真实存在的模板，不会用无关内容填充结果。</p>
          <p v-else>可以切换其他领域分类，或重置筛选查看全部公开模板。</p>
          <div class="prompt-state__actions">
            <button v-if="state.q" type="button" @click="pickKeyword('')">清空关键词</button>
            <button v-if="activeFilters || state.page > 1" type="button" @click="resetFilters">重置全部筛选</button>
          </div>
        </div>

        <template v-else>
          <div class="store__grid" :aria-busy="updating ? 'true' : 'false'">
            <PromptCard
              v-for="item in visibleCards" :key="item.card.slug" :card="item.card" :category="item.category"
              :subcategory-label="item.subcategoryLabel" :tags-by-id="tagById" :copy-state="copyStates[item.card.slug] || 'idle'"
              :matched-labels="item.matchedLabels" @copy="onCopy"
            />
          </div>
          <PromptPagination :page="result.page" :page-count="result.pageCount" :total="result.total" :page-size="result.pageSize" @change="setPage" />
        </template>
      </div>
    </div>
  </div>
</template>

<style scoped>
.prompt-page { max-width: var(--layout-max-width); margin: 0 auto; padding: 0 0 80px; }
.store { display: grid; grid-template-columns: 232px minmax(0, 1fr); gap: 36px; align-items: start; }
.store__body { min-width: 0; }
.store__hero { margin-bottom: 16px; }
.store__hero h1 { margin: 10px 0 12px; font-size: 40px; line-height: 1.15; }
.store__intro { max-width: 760px; margin: 0; color: var(--text-secondary); font-size: 14px; line-height: 1.9; }
.store__grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(248px, 1fr)); gap: 10px; }
.prompt-result-head { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 8px; margin: 2px 0 12px; }
.prompt-result-path { margin: 0; color: var(--text-secondary); font-size: 13px; }
.prompt-result-path a { color: var(--text-secondary); text-decoration: none; }
.prompt-result-path a:hover { color: var(--accent); }
.prompt-result-count { margin: 0; padding: 3px 9px; border-radius: 999px; background: var(--bg-subtle); color: var(--text-muted); font: 500 11.5px/1.5 var(--font-mono); }
.prompt-notice { margin: 0 0 10px; padding: 8px 12px; border: 1px solid var(--border-strong); border-radius: 10px; background: var(--bg-surface); color: var(--text-secondary); font-size: 12.5px; }
.prompt-state { padding: 28px 20px; border: 1px dashed var(--border); border-radius: 14px; color: var(--text-secondary); font-size: 13px; line-height: 1.8; text-align: center; }
.prompt-state strong { display: block; margin-bottom: 4px; color: var(--text-primary); font-size: 15px; }
.prompt-state p { margin: 0 auto 10px; max-width: 520px; color: var(--text-muted); }
.prompt-state.is-error { border-color: color-mix(in oklab, var(--danger, #b44848) 45%, var(--border)); }
.prompt-state__actions { display: flex; flex-wrap: wrap; justify-content: center; gap: 8px; }
.prompt-state button { padding: 7px 12px; border: 1px solid var(--border-strong); border-radius: 9px; background: var(--bg-surface); color: var(--text-primary); font-size: 12.5px; cursor: pointer; }
.prompt-state button:hover { border-color: var(--accent); color: var(--accent); }
@media (max-width: 900px) {
  .store { grid-template-columns: 1fr; gap: 18px; }
  .store__hero h1 { font-size: 30px; }
}
@media (max-width: 560px) {
  .store__grid { grid-template-columns: 1fr; }
  .prompt-page { padding-bottom: 96px; }
}
</style>
