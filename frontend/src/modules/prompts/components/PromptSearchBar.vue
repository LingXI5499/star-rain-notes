<script setup>
/**
 * PromptSearchBar：搜索输入 + 搜索建议 + 推荐搜索词。
 * 组合输入（IME）期间不向外提交；上下键选择建议，Enter 执行，Escape 关闭。
 */
import { ref } from 'vue'

const props = defineProps({
  modelValue: { type: String, default: '' },
  suggestions: { type: Array, default: () => [] },
  open: Boolean,
  activeIndex: { type: Number, default: -1 },
  keywords: { type: Array, default: () => [] },
})
const emit = defineEmits(['update:modelValue', 'compositionstart', 'compositionend', 'focus', 'blur', 'enter', 'escape', 'move', 'select', 'pick'])
const inputEl = ref(null)
let composing = false

function onInput(event) {
  if (composing || event.isComposing) return
  emit('update:modelValue', event.target.value)
}
function onCompositionStart() {
  composing = true
  emit('compositionstart')
}
function onCompositionEnd(event) {
  composing = false
  emit('compositionend', event.target.value)
}
function clear() {
  emit('pick', '')
  inputEl.value?.focus()
}
defineExpose({ focus: () => inputEl.value?.focus() })
</script>

<template>
  <div class="prompt-search">
    <div class="prompt-search__field">
      <form class="prompt-search__box" role="search" aria-label="搜索提示词模板" @submit.prevent="emit('enter')">
        <svg class="prompt-search__icon" viewBox="0 0 20 20" width="16" height="16" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" aria-hidden="true"><circle cx="8.5" cy="8.5" r="5.5" /><path d="m13 13 4 4" /></svg>
        <input
          ref="inputEl" :value="modelValue" type="search" class="prompt-search__input"
          placeholder="搜索你想让 AI 帮你做什么，如 SQL优化、慢查询、RAG…"
          aria-label="搜索提示词模板" role="combobox" aria-autocomplete="list"
          :aria-expanded="open ? 'true' : 'false'" aria-controls="prompt-search-suggestions"
          :aria-activedescendant="open && activeIndex >= 0 ? `prompt-suggestion-${activeIndex}` : undefined"
          autocomplete="off" maxlength="120"
          @input="onInput" @compositionstart="onCompositionStart" @compositionend="onCompositionEnd"
          @focus="emit('focus')" @blur="emit('blur')"
          @keydown.down.prevent="emit('move', 1)" @keydown.up.prevent="emit('move', -1)"
          @keydown.enter.prevent="emit('enter')" @keydown.esc.prevent="emit('escape')"
        />
        <button v-if="modelValue" type="button" class="prompt-search__clear" aria-label="清空搜索关键词" @click="clear">×</button>
        <button type="submit" class="prompt-search__submit">搜索</button>
      </form>
      <div v-if="open" id="prompt-search-suggestions" class="prompt-search__panel" role="listbox" aria-label="搜索建议">
        <p v-if="!suggestions.length" class="prompt-search__empty" role="status">没有匹配的模板，按回车查看结果或换个关键词。</p>
        <button
          v-for="(item, index) in suggestions" :id="`prompt-suggestion-${index}`" :key="item.slug"
          type="button" role="option" :aria-selected="index === activeIndex"
          class="prompt-search__item" :class="{ 'is-active': index === activeIndex }"
          @mousedown.prevent="emit('select', item)"
        >
          <span class="prompt-search__item-main"><strong>{{ item.title }}</strong><small>{{ item.description }}</small></span>
          <span class="prompt-search__item-meta">{{ item.matchedLabels.join(' · ') || '匹配' }}</span>
        </button>
      </div>
    </div>
    <div v-if="keywords.length" class="prompt-search__chips">
      <span class="prompt-search__chips-label">推荐搜索</span>
      <button v-for="keyword in keywords" :key="keyword" type="button" @click="emit('pick', keyword)">{{ keyword }}</button>
    </div>
  </div>
</template>

<style scoped>
.prompt-search { position: relative; margin-bottom: 14px; }
.prompt-search__field { position: relative; max-width: 760px; }
.prompt-search__box { display: flex; align-items: center; gap: 10px; height: 50px; padding: 0 7px 0 16px; border: 1px solid var(--border-strong); border-radius: 14px; background: var(--bg-surface); color: var(--text-muted); box-shadow: 0 1px 2px rgba(20, 30, 25, .04); transition: border-color .18s ease, box-shadow .18s ease; }
.prompt-search__box:focus-within { border-color: var(--accent); box-shadow: 0 0 0 3px var(--accent-soft); }
.prompt-search__icon { flex: none; color: var(--text-muted); transition: color .18s ease; }
.prompt-search__box:focus-within .prompt-search__icon { color: var(--accent); }
.prompt-search__input { flex: 1; min-width: 0; height: 100%; padding: 0; border: 0; background: transparent; color: var(--text-primary); font-size: 14.5px; outline: none; }
.prompt-search__input::placeholder { color: var(--text-muted); }
.prompt-search__input::-webkit-search-cancel-button { display: none; }
.prompt-search__clear { flex: none; display: grid; place-items: center; width: 26px; height: 26px; border: 0; border-radius: 50%; background: var(--bg-subtle); color: var(--text-muted); font-size: 15px; line-height: 1; cursor: pointer; }
.prompt-search__clear:hover { background: var(--border); color: var(--text-primary); }
.prompt-search__submit { flex: none; height: 36px; padding: 0 20px; border: 1px solid var(--primary); border-radius: 10px; background: var(--primary); color: var(--on-primary, #fff); font-size: 13px; font-weight: 600; letter-spacing: .02em; cursor: pointer; transition: filter .18s ease; }
.prompt-search__submit:hover { filter: brightness(1.08); }
.prompt-search__panel { position: absolute; top: calc(100% + 6px); left: 0; z-index: 30; width: 100%; max-height: 380px; overflow: auto; padding: 6px; border: 1px solid var(--border-strong); border-radius: 13px; background: var(--bg-surface); box-shadow: 0 18px 40px -24px rgba(0, 0, 0, .45); }
.prompt-search__empty { margin: 0; padding: 12px 10px; color: var(--text-muted); font-size: 13px; }
.prompt-search__item { display: flex; align-items: center; justify-content: space-between; gap: 14px; width: 100%; padding: 9px 10px; border: 0; border-radius: 9px; background: transparent; color: var(--text-primary); text-align: left; cursor: pointer; }
.prompt-search__item:hover, .prompt-search__item.is-active { background: var(--accent-soft); }
.prompt-search__item-main { min-width: 0; flex: 1; }
.prompt-search__item-main strong { display: block; font-size: 13.5px; font-weight: 600; }
.prompt-search__item-main small { display: block; margin-top: 2px; color: var(--text-muted); font-size: 12px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.prompt-search__item-meta { flex: none; color: var(--accent); font-size: 11px; white-space: nowrap; }
.prompt-search__chips { display: flex; flex-wrap: wrap; align-items: center; gap: 7px; margin-top: 11px; }
.prompt-search__chips-label { margin-right: 2px; color: var(--text-muted); font-size: 11.5px; letter-spacing: .04em; }
.prompt-search__chips button { height: 27px; padding: 0 11px; border: 1px solid transparent; border-radius: 999px; background: var(--bg-surface); color: var(--text-secondary); font-size: 12px; line-height: 1; cursor: pointer; transition: color .16s ease, border-color .16s ease, background-color .16s ease; }
.prompt-search__chips button:hover { border-color: var(--accent); background: var(--accent-soft); color: var(--accent); }
.prompt-search__submit:focus-visible, .prompt-search__clear:focus-visible, .prompt-search__chips button:focus-visible { outline: 2px solid var(--primary); outline-offset: 2px; }
@media (max-width: 560px) {
  .prompt-search__box { height: 46px; padding-left: 12px; gap: 8px; }
  .prompt-search__submit { height: 34px; padding: 0 14px; }
  .prompt-search__item { flex-direction: column; align-items: flex-start; gap: 4px; }
}
</style>
