<script setup>
/**
 * PromptPreview：提示词文本预览区（纯文本插值，绝不使用 v-html）。
 * 暴露 selectText() 供复制失败时手动选中。
 */
import { ref } from 'vue'
import { selectElementText } from '../lib/browserActions'

defineProps({
  heading: { type: String, default: '生成的提示词' },
  text: { type: String, default: '' },
  canCopy: Boolean,
  hint: { type: String, default: '' },
})
const preEl = ref(null)
function selectText() {
  return selectElementText(preEl.value)
}
defineExpose({ selectText })
</script>

<template>
  <section class="prompt-preview" aria-labelledby="prompt-preview-title">
    <header class="prompt-preview__head">
      <h2 id="prompt-preview-title">{{ heading }}</h2>
      <span v-if="!canCopy" class="prompt-preview__hint">{{ hint || '完成必填项并通过校验后可复制' }}</span>
      <span v-else class="prompt-preview__hint is-ready">文本实时预览（可选中）</span>
    </header>
    <pre ref="preEl" class="prompt-preview__text" tabindex="0" aria-label="提示词文本预览">{{ text }}</pre>
    <div class="prompt-preview__actions"><slot /></div>
  </section>
</template>

<style scoped>
.prompt-preview { display: flex; flex-direction: column; min-width: 0; padding: 16px; border: 1px solid var(--border); border-radius: 16px; background: var(--bg-surface); }
.prompt-preview__head { display: flex; flex-wrap: wrap; align-items: baseline; justify-content: space-between; gap: 8px; margin-bottom: 10px; }
.prompt-preview__head h2 { margin: 0; font-size: 16px; }
.prompt-preview__hint { color: var(--text-muted); font-size: 11.5px; }
.prompt-preview__hint.is-ready { color: var(--success, #357a55); }
.prompt-preview__text { flex: 1; min-height: 280px; max-height: 620px; margin: 0; padding: 14px; overflow: auto; border: 1px solid var(--border); border-radius: 12px; background: var(--bg-page); color: var(--text-primary); font: 12.5px/1.75 var(--font-mono, ui-monospace, monospace); white-space: pre-wrap; overflow-wrap: anywhere; tab-size: 2; }
.prompt-preview__text:focus-visible { outline: 2px solid var(--primary); outline-offset: 2px; }
.prompt-preview__actions { display: flex; flex-wrap: wrap; gap: 8px; margin-top: 12px; }
.prompt-preview__actions :deep(button) { padding: 8px 13px; border: 1px solid var(--border-strong); border-radius: 9px; background: var(--bg-page); color: var(--text-primary); font-size: 12.5px; cursor: pointer; }
.prompt-preview__actions :deep(button:hover:not(:disabled)) { border-color: var(--accent); color: var(--accent); }
.prompt-preview__actions :deep(button:disabled) { opacity: .45; cursor: not-allowed; }
.prompt-preview__actions :deep(button.is-primary) { border-color: var(--primary); background: var(--primary); color: var(--on-primary, #fff); font-weight: 600; }
.prompt-preview__actions :deep(button.is-primary:hover:not(:disabled)) { background: var(--primary-hover, var(--primary)); color: var(--on-primary, #fff); }
.prompt-preview__actions :deep(button:focus-visible) { outline: 2px solid var(--primary); outline-offset: 2px; }
</style>
