<script setup>
/**
 * PromptPagination：固定每页 24 条的分页条（不提供每页条数切换）。
 */
import { computed } from 'vue'

const props = defineProps({
  page: { type: Number, default: 1 },
  pageCount: { type: Number, default: 0 },
  total: { type: Number, default: 0 },
  pageSize: { type: Number, default: 24 },
})
const emit = defineEmits(['change'])
const pages = computed(() => {
  const last = props.pageCount
  if (last <= 5) return Array.from({ length: last }, (_, index) => index + 1)
  const numbers = [...new Set([1, last, props.page - 1, props.page, props.page + 1])].filter(n => n >= 1 && n <= last).sort((a, b) => a - b)
  return numbers.flatMap((n, index) => (index && n > numbers[index - 1] + 1 ? ['…', n] : [n]))
})
function go(value) {
  if (value < 1 || value > props.pageCount || value === props.page) return
  emit('change', value)
}
</script>

<template>
  <nav v-if="pageCount > 1" class="prompt-pagination" aria-label="模板列表分页">
    <span class="prompt-pagination__total">第 {{ page }} / {{ pageCount }} 页 · 共 {{ total }} 个模板</span>
    <div class="prompt-pagination__pages">
      <button type="button" class="prompt-pagination__arrow" :disabled="page <= 1" aria-label="上一页" @click="go(page - 1)">←</button>
      <template v-for="(item, index) in pages" :key="index">
        <span v-if="item === '…'" class="prompt-pagination__gap">…</span>
        <button
          v-else type="button" :class="{ 'is-current': item === page }" :aria-label="`第 ${item} 页`"
          :aria-current="item === page ? 'page' : undefined" @click="go(item)"
        >{{ item }}</button>
      </template>
      <button type="button" class="prompt-pagination__arrow" :disabled="page >= pageCount" aria-label="下一页" @click="go(page + 1)">→</button>
    </div>
  </nav>
</template>

<style scoped>
.prompt-pagination { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 12px; margin-top: 24px; padding-top: 14px; border-top: 1px solid var(--border); font-size: 12px; color: var(--text-muted); }
.prompt-pagination__pages { display: flex; align-items: center; gap: 4px; }
.prompt-pagination__pages button { display: grid; place-items: center; min-width: 34px; min-height: 34px; padding: 0 8px; border: 1px solid transparent; border-radius: 9px; background: transparent; color: var(--text-secondary); font-size: 13px; cursor: pointer; }
.prompt-pagination__pages button:hover:not(:disabled) { background: var(--bg-subtle); color: var(--text-primary); }
.prompt-pagination__pages button.is-current { border-color: var(--accent); background: var(--accent-soft); color: var(--accent); font-weight: 600; }
.prompt-pagination__pages button:disabled { opacity: .4; cursor: not-allowed; }
.prompt-pagination__gap { padding: 0 2px; }
.prompt-pagination__pages button:focus-visible { outline: 2px solid var(--primary); outline-offset: 1px; }
</style>
