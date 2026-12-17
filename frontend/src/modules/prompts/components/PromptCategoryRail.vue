<script setup>
/**
 * PromptCategoryRail：提示词库左侧领域分类栏（桌面 sticky，移动端横向滚动）。
 */
defineProps({
  categories: { type: Array, default: () => [] },
  counts: { type: Object, default: () => ({}) },
  total: { type: Number, default: 0 },
  active: { type: String, default: 'all' },
})
defineEmits(['select'])
</script>

<template>
  <aside class="store__rail" aria-label="提示词领域分类">
    <div class="store__rail-head">
      <span class="store__rail-logo" aria-hidden="true">✦</span>
      <div><strong>提示词模板库</strong><small>公开模板 · {{ total }}</small></div>
    </div>
    <nav class="store__cats" aria-label="领域分类">
      <button type="button" class="store__cat" :class="{ 'is-active': active === 'all' }" :aria-pressed="active === 'all'" @click="$emit('select', 'all')">
        <span class="store__cat-icon" aria-hidden="true">✳</span><span class="store__cat-label">全部</span><small>{{ total }}</small>
      </button>
      <button
        v-for="category in categories" :key="category.id" type="button" class="store__cat"
        :class="{ 'is-active': active === category.id }" :aria-pressed="active === category.id"
        @click="$emit('select', category.id)"
      >
        <span class="store__cat-icon" aria-hidden="true">{{ category.icon }}</span>
        <span class="store__cat-label">{{ category.label }}</span>
        <small>{{ counts[category.id] || 0 }}</small>
      </button>
    </nav>
    <p class="store__rail-note">内容来自公开内容源 · 复制后粘贴到你的 AI 工具使用</p>
  </aside>
</template>

<style scoped>
.store__rail { position: sticky; top: 80px; padding: 16px 14px; border: 1px solid var(--border); border-radius: 18px; background: var(--bg-surface); }
.store__rail-head { display: flex; align-items: center; gap: 10px; padding: 2px 6px 14px; border-bottom: 1px solid var(--border); }
.store__rail-logo { display: grid; place-items: center; width: 34px; height: 34px; border-radius: 10px; background: var(--accent-soft); color: var(--accent); font-size: 15px; }
.store__rail-head strong { display: block; font-size: 14px; }
.store__rail-head small { display: block; margin-top: 3px; color: var(--text-muted); font: 500 10px/1.4 var(--font-mono); letter-spacing: .04em; }
.store__cats { display: flex; flex-direction: column; gap: 2px; margin: 12px 0; }
.store__cat { display: grid; grid-template-columns: 20px 1fr auto; align-items: center; gap: 9px; width: 100%; padding: 6px 10px; border: 0; border-radius: 10px; background: transparent; color: var(--text-secondary); font-size: 13px; line-height: 1.4; text-align: left; cursor: pointer; }
.store__cat:hover { background: var(--bg-subtle); color: var(--text-primary); }
.store__cat.is-active { background: var(--accent-soft); color: var(--accent); font-weight: 600; }
.store__cat-icon { display: grid; place-items: center; width: 20px; height: 20px; font-size: 12px; opacity: .85; }
.store__cat-label { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.store__cat small { color: var(--text-muted); font: 500 10px/1 var(--font-mono); }
.store__cat.is-active small { color: var(--accent); }
.store__rail-note { margin: 8px 6px 0; color: var(--text-muted); font-size: 11px; line-height: 1.7; }
.store__cat:focus-visible { outline: 2px solid var(--primary); outline-offset: 1px; }
@media (max-width: 900px) {
  .store__rail { position: static; min-width: 0; padding: 12px; }
  .store__rail-note { display: none; }
  .store__cats { flex-direction: row; min-width: 0; max-width: 100%; overflow-x: auto; gap: 6px; margin: 10px 0 0; padding-bottom: 4px; }
  .store__cat { flex: none; grid-template-columns: 18px auto auto; width: auto; padding: 8px 12px; border: 1px solid var(--border); }
}
</style>
