<script setup>
/**
 * PromptCard：模板卡片（领域图标、标题、两行摘要、分类路径、最多 3 个技术标签、形态、查看与复制原始）。
 * 卡片本身不是链接，标题与“查看详情”是独立链接，复制是独立按钮，避免嵌套交互元素。
 */
import { computed } from 'vue'
import { RouterLink } from 'vue-router'
import { useViewMode } from '../../../shared/viewMode'

const props = defineProps({
  card: { type: Object, required: true },
  category: { type: Object, default: null },
  subcategoryLabel: { type: String, default: '' },
  tagsById: { type: Object, default: () => new Map() },
  copyState: { type: String, default: 'idle' },
  matchedLabels: { type: Array, default: () => [] },
})
defineEmits(['copy'])
const { contentPath } = useViewMode()

const icon = computed(() => props.category?.icon || '✦')
const hue = computed(() => props.category?.hue ?? 210)
const categoryLabel = computed(() => props.category?.label || '')
const detailPath = computed(() => contentPath(`/prompts/${props.card.slug}`))
const techLabels = computed(() => (props.card.tech || []).map(id => props.tagsById.get(id)?.label || id))
const visibleTech = computed(() => techLabels.value.slice(0, 3))
const extraTech = computed(() => Math.max(0, techLabels.value.length - 3))
const typeLabel = computed(() => (props.card.type === 'template' ? '可编辑模板' : '原始提示词'))
const verificationLabel = computed(() => (props.card.verificationStatus === 'verified' ? '已验证' : '待验证'))
const copyLabel = computed(() => ({
  idle: '复制原始',
  loading: '读取中…',
  second: '再点一次复制',
  copied: '已复制 ✓',
  failed: '复制失败',
}[props.copyState] || '复制原始'))
</script>

<template>
  <article class="prompt-card" :style="{ '--hue': hue }" :data-slug="card.slug">
    <div class="prompt-card__top">
      <span class="prompt-card__icon" aria-hidden="true">{{ icon }}</span>
      <div class="prompt-card__title-wrap">
        <RouterLink :to="detailPath" class="prompt-card__title">{{ card.title }}</RouterLink>
        <p class="prompt-card__path">
          <span>{{ categoryLabel }}</span><span v-if="subcategoryLabel" aria-hidden="true"> / </span><span v-if="subcategoryLabel">{{ subcategoryLabel }}</span>
        </p>
      </div>
      <span class="prompt-card__badge" :class="{ 'is-verified': card.verificationStatus === 'verified' }">{{ verificationLabel }}</span>
    </div>

    <p class="prompt-card__desc">{{ card.description }}</p>

    <div class="prompt-card__tags" aria-label="技术标签">
      <span v-for="label in visibleTech" :key="label" class="prompt-card__tag">{{ label }}</span>
      <span v-if="extraTech" class="prompt-card__tag prompt-card__tag--more">+{{ extraTech }}</span>
      <span class="prompt-card__type">{{ typeLabel }}</span>
    </div>

    <p v-if="matchedLabels.length" class="prompt-card__match">匹配：{{ matchedLabels.join(' · ') }}</p>

    <footer class="prompt-card__foot">
      <RouterLink :to="detailPath" class="prompt-card__detail">查看详情 <span aria-hidden="true">→</span></RouterLink>
      <button
        type="button" class="prompt-card__copy" :class="`is-${copyState}`"
        :aria-label="`复制 ${card.title} 的原始提示词`" @click="$emit('copy', card.slug)"
      >{{ copyLabel }}</button>
    </footer>
  </article>
</template>

<style scoped>
.prompt-card { display: flex; flex-direction: column; gap: 10px; min-width: 0; padding: 14px; border: 1px solid var(--border); border-radius: 14px; background: var(--bg-surface); transition: border-color .18s ease, transform .18s ease, box-shadow .18s ease; }
.prompt-card:hover { border-color: var(--border-strong); transform: translateY(-2px); box-shadow: 0 10px 24px -18px rgba(0, 0, 0, .5); }
.prompt-card__top { display: flex; align-items: flex-start; gap: 10px; }
.prompt-card__icon { flex: none; display: grid; place-items: center; width: 38px; height: 38px; border-radius: 11px; background: color-mix(in oklab, hsl(var(--hue, 30) 62% 55%) 15%, var(--bg-surface)); color: hsl(var(--hue, 30) 52% 40%); font-size: 15px; font-weight: 600; }
:global([data-theme="dark"]) .prompt-card__icon { color: hsl(var(--hue, 30) 70% 74%); background: color-mix(in oklab, hsl(var(--hue, 30) 62% 55%) 22%, var(--bg-surface)); }
.prompt-card__title-wrap { flex: 1; min-width: 0; }
.prompt-card__title { display: block; color: var(--text-primary); font-size: 14.5px; font-weight: 650; line-height: 1.4; text-decoration: none; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.prompt-card__title:hover { color: var(--accent); }
.prompt-card__path { margin: 3px 0 0; color: var(--text-muted); font-size: 11px; line-height: 1.4; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.prompt-card__badge { flex: none; padding: 2px 6px; border-radius: 5px; background: var(--bg-subtle); color: var(--text-muted); font: 500 10px/1.5 var(--font-mono); white-space: nowrap; }
.prompt-card__badge.is-verified { color: var(--success, #357a55); }
.prompt-card__desc { margin: 0; color: var(--text-secondary); font-size: 12.5px; line-height: 1.65; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; min-height: 2.6em; }
.prompt-card__tags { display: flex; flex-wrap: wrap; align-items: center; gap: 5px; }
.prompt-card__tag { padding: 2px 6px; border-radius: 5px; background: var(--bg-subtle); color: var(--text-secondary); font: 500 10px/1.6 var(--font-mono); }
.prompt-card__tag--more { color: var(--text-muted); }
.prompt-card__type { margin-left: auto; color: var(--text-muted); font-size: 10.5px; white-space: nowrap; }
.prompt-card__match { margin: 0; color: var(--accent); font-size: 11px; }
.prompt-card__foot { display: flex; align-items: center; justify-content: space-between; gap: 8px; margin-top: auto; padding-top: 8px; border-top: 1px solid var(--border); }
.prompt-card__detail { color: var(--text-secondary); font-size: 12.5px; text-decoration: none; }
.prompt-card__detail:hover { color: var(--accent); }
.prompt-card__copy { padding: 5px 10px; border: 1px solid var(--border-strong); border-radius: 8px; background: var(--bg-page); color: var(--text-primary); font-size: 12px; cursor: pointer; white-space: nowrap; }
.prompt-card__copy:hover { border-color: var(--accent); color: var(--accent); }
.prompt-card__copy.is-copied { border-color: var(--success, #357a55); color: var(--success, #357a55); }
.prompt-card__copy.is-second { border-color: var(--accent); color: var(--accent); }
.prompt-card__copy.is-failed { border-color: var(--danger, #b44848); color: var(--danger, #b44848); }
.prompt-card__title:focus-visible, .prompt-card__detail:focus-visible, .prompt-card__copy:focus-visible { outline: 2px solid var(--primary); outline-offset: 2px; }
</style>
