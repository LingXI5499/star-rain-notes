<script setup>
/**
 * PromptFilters：场景/技术/标签/环境/排序筛选条。各维度之间 AND，同维度单选。
 */
import { computed } from 'vue'

const props = defineProps({
  state: { type: Object, required: true },
  tags: { type: Array, default: () => [] },
  environments: { type: Array, default: () => [] },
  subcategories: { type: Array, default: () => [] },
  activeFilters: Boolean,
})
const emit = defineEmits(['change', 'reset'])

const techTags = computed(() => props.tags.filter(tag => tag.kind === 'technology'))
const topicTags = computed(() => props.tags.filter(tag => tag.kind !== 'technology'))
const hasQuery = computed(() => Boolean(props.state.q && props.state.q.trim()))
const defaultSort = computed(() => (hasQuery.value ? 'relevance' : 'featured'))
const canReset = computed(() => props.activeFilters || props.state.sort !== defaultSort.value)
</script>

<template>
  <div class="prompt-filters" role="group" aria-label="筛选与排序">
    <label v-if="subcategories.length" class="prompt-filters__field" :class="{ 'is-active': state.subcategory }">
      <span class="prompt-filters__label">场景</span>
      <select :value="state.subcategory" aria-label="按任务场景筛选" @change="emit('change', 'subcategory', $event.target.value)">
        <option value="">全部场景</option>
        <option v-for="child in subcategories" :key="child.id" :value="child.id">{{ child.label }}</option>
      </select>
    </label>
    <label class="prompt-filters__field" :class="{ 'is-active': state.tech }">
      <span class="prompt-filters__label">技术</span>
      <select :value="state.tech" aria-label="按技术筛选" @change="emit('change', 'tech', $event.target.value)">
        <option value="">全部技术</option>
        <option v-for="tag in techTags" :key="tag.id" :value="tag.id">{{ tag.label }}</option>
      </select>
    </label>
    <label class="prompt-filters__field" :class="{ 'is-active': state.tag }">
      <span class="prompt-filters__label">标签</span>
      <select :value="state.tag" aria-label="按任务标签筛选" @change="emit('change', 'tag', $event.target.value)">
        <option value="">全部标签</option>
        <option v-for="tag in topicTags" :key="tag.id" :value="tag.id">{{ tag.label }}</option>
      </select>
    </label>
    <label class="prompt-filters__field" :class="{ 'is-active': state.environment }">
      <span class="prompt-filters__label">环境</span>
      <select :value="state.environment" aria-label="按使用环境筛选" @change="emit('change', 'environment', $event.target.value)">
        <option value="">全部环境</option>
        <option v-for="item in environments" :key="item.id" :value="item.id">{{ item.label }}</option>
      </select>
    </label>
    <label class="prompt-filters__field" :class="{ 'is-active': state.sort !== defaultSort }">
      <span class="prompt-filters__label">排序</span>
      <select :value="state.sort" aria-label="排序方式" @change="emit('change', 'sort', $event.target.value)">
        <option v-if="hasQuery" value="relevance">相关度</option>
        <option value="featured">精选优先</option>
        <option value="latest">最新更新</option>
      </select>
    </label>
    <button type="button" class="prompt-filters__reset" :disabled="!canReset" @click="emit('reset')">重置筛选 ↺</button>
  </div>
</template>

<style scoped>
.prompt-filters { display: flex; flex-wrap: wrap; align-items: center; gap: 8px; margin-bottom: 16px; }
.prompt-filters__field { position: relative; display: inline-flex; align-items: center; gap: 4px; flex: none; height: 36px; padding: 0 10px 0 13px; border: 1px solid var(--border); border-radius: 999px; background: var(--bg-surface); white-space: nowrap; transition: border-color .16s ease, background-color .16s ease; }
.prompt-filters__field:hover { border-color: var(--border-strong); }
.prompt-filters__field:focus-within { border-color: var(--accent); box-shadow: 0 0 0 3px var(--accent-soft); }
.prompt-filters__label { flex: none; color: var(--text-muted); font-size: 11.5px; letter-spacing: .02em; white-space: nowrap; }
.prompt-filters__field select { appearance: none; -webkit-appearance: none; flex: none; max-width: 150px; height: 100%; padding: 0 18px 0 4px; border: 0; background: transparent; color: var(--text-primary); font-size: 12.5px; font-weight: 500; outline: none; cursor: pointer; text-overflow: ellipsis; }
.prompt-filters__field::after { content: ''; position: absolute; top: 50%; right: 14px; width: 5px; height: 5px; margin-top: -4px; border-right: 1.5px solid var(--text-muted); border-bottom: 1.5px solid var(--text-muted); transform: rotate(45deg); pointer-events: none; transition: border-color .16s ease; }
.prompt-filters__field.is-active { border-color: color-mix(in srgb, var(--accent) 45%, var(--border)); background: var(--accent-soft); }
.prompt-filters__field.is-active .prompt-filters__label,
.prompt-filters__field.is-active select { color: var(--accent); }
.prompt-filters__field.is-active::after { border-color: var(--accent); }
.prompt-filters__reset { height: 36px; margin-left: auto; padding: 0 14px; border: 1px solid transparent; border-radius: 999px; background: transparent; color: var(--text-secondary); font-size: 12.5px; cursor: pointer; white-space: nowrap; transition: color .16s ease, border-color .16s ease, background-color .16s ease; }
.prompt-filters__reset:hover:not(:disabled) { border-color: var(--accent); background: var(--accent-soft); color: var(--accent); }
.prompt-filters__reset:disabled { opacity: .45; cursor: not-allowed; }
.prompt-filters select:focus-visible, .prompt-filters__reset:focus-visible { outline: 2px solid var(--primary); outline-offset: 2px; }
@media (max-width: 900px) {
  .prompt-filters__reset { margin-left: 0; }
}
@media (max-width: 560px) {
  .prompt-filters { gap: 6px; }
  .prompt-filters__field { flex: 1 1 calc(50% - 6px); justify-content: space-between; }
  .prompt-filters__field select { flex: 1; min-width: 0; max-width: none; }
  .prompt-filters__reset { flex: 1 1 100%; margin-left: 0; }
}
</style>
