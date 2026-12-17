<script setup>
/**
 * PromptVariableForm：完全由变量声明驱动的任务信息表单（text / textarea / select）。
 * 不设置原生 maxlength（避免静默截断），由共享校验逻辑给出错误与字数统计。
 */
import { computed } from 'vue'
import { codePointLength } from '../generated/engine/index.mjs'

const props = defineProps({
  variables: { type: Array, default: () => [] },
  values: { type: Object, default: () => ({}) },
  errors: { type: Object, default: () => ({}) },
  examples: { type: Array, default: () => [] },
})
const emit = defineEmits(['update', 'example', 'clear'])

const exampleValues = computed(() => (props.examples[0]?.values) || {})
function placeholderFor(variable) {
  return variable.placeholder || exampleValues.value[variable.key] || ''
}
function lengthOf(value) {
  return codePointLength(value ?? '')
}
function describedBy(variable) {
  const ids = []
  if (variable.description) ids.push(`prompt-var-desc-${variable.key}`)
  if (props.errors[variable.key]) ids.push(`prompt-var-error-${variable.key}`)
  return ids.length ? ids.join(' ') : undefined
}
</script>

<template>
  <section class="prompt-form" aria-labelledby="prompt-form-title">
    <header class="prompt-form__head">
      <h2 id="prompt-form-title">任务信息</h2>
      <p>带 <span aria-hidden="true">*</span><span class="sr-only">星号</span> 为必填；内容仅在当前浏览器内用于生成预览。</p>
    </header>

    <div
      v-for="variable in variables" :key="variable.key" class="prompt-form__field"
      :class="{ 'has-error': Boolean(errors[variable.key]) }"
    >
      <label :for="`prompt-var-${variable.key}`" class="prompt-form__label">
        {{ variable.label }}
        <span v-if="variable.required" class="prompt-form__required" aria-hidden="true">*</span>
        <span v-if="variable.required" class="sr-only">（必填）</span>
      </label>
      <p v-if="variable.description" :id="`prompt-var-desc-${variable.key}`" class="prompt-form__desc">{{ variable.description }}</p>

      <select
        v-if="variable.type === 'select'" :id="`prompt-var-${variable.key}`" class="prompt-form__control"
        :value="values[variable.key]" :aria-invalid="Boolean(errors[variable.key])" :aria-describedby="describedBy(variable)"
        @change="emit('update', variable.key, $event.target.value)"
      >
        <option v-for="option in variable.options" :key="option.value" :value="option.value">{{ option.label }}</option>
      </select>
      <textarea
        v-else-if="variable.type === 'textarea'" :id="`prompt-var-${variable.key}`" class="prompt-form__control prompt-form__control--area"
        :value="values[variable.key]" :placeholder="placeholderFor(variable)" rows="4"
        :aria-invalid="Boolean(errors[variable.key])" :aria-describedby="describedBy(variable)"
        @input="emit('update', variable.key, $event.target.value)"
      ></textarea>
      <input
        v-else :id="`prompt-var-${variable.key}`" class="prompt-form__control" type="text"
        :value="values[variable.key]" :placeholder="placeholderFor(variable)"
        :aria-invalid="Boolean(errors[variable.key])" :aria-describedby="describedBy(variable)"
        @input="emit('update', variable.key, $event.target.value)"
      />

      <div class="prompt-form__meta">
        <span v-if="errors[variable.key]" :id="`prompt-var-error-${variable.key}`" class="prompt-form__error" role="alert">{{ errors[variable.key].message }}</span>
        <small class="prompt-form__count" :class="{ 'is-over': lengthOf(values[variable.key]) > variable.maxLength }">{{ lengthOf(values[variable.key]) }} / {{ variable.maxLength }}</small>
      </div>
    </div>

    <div class="prompt-form__actions">
      <button
        v-for="example in examples" :key="example.id" type="button" class="prompt-form__example"
        @click="emit('example', example)"
      >填入示例{{ examples.length > 1 ? `：${example.title}` : '' }}</button>
      <button type="button" class="prompt-form__clear" @click="emit('clear')">清空</button>
    </div>
    <p class="prompt-form__privacy">仅在浏览器处理，不发送给 AI，也不会保存到本地；刷新后表单会重置。</p>
  </section>
</template>

<style scoped>
.prompt-form { padding: 16px; border: 1px solid var(--border); border-radius: 16px; background: var(--bg-surface); }
.prompt-form__head h2 { margin: 0; font-size: 16px; }
.prompt-form__head p { margin: 5px 0 14px; color: var(--text-muted); font-size: 12px; line-height: 1.6; }
.prompt-form__field { margin-bottom: 14px; }
.prompt-form__label { display: block; margin-bottom: 5px; color: var(--text-primary); font-size: 13px; font-weight: 600; }
.prompt-form__required { color: var(--danger, #b44848); }
.prompt-form__desc { margin: 0 0 6px; color: var(--text-muted); font-size: 12px; line-height: 1.55; }
.prompt-form__control { width: 100%; box-sizing: border-box; padding: 9px 11px; border: 1px solid var(--border-strong); border-radius: 10px; background: var(--bg-page); color: var(--text-primary); font: inherit; font-size: 13px; line-height: 1.6; outline: none; }
.prompt-form__control:focus { border-color: var(--accent); box-shadow: 0 0 0 3px var(--accent-soft); }
.prompt-form__control--area { min-height: 104px; resize: vertical; font-family: var(--font-mono, ui-monospace, monospace); font-size: 12.5px; }
.prompt-form__field.has-error .prompt-form__control { border-color: var(--danger, #b44848); }
.prompt-form__meta { display: flex; align-items: flex-start; justify-content: space-between; gap: 8px; min-height: 18px; margin-top: 4px; }
.prompt-form__error { color: var(--danger, #b44848); font-size: 12px; line-height: 1.5; }
.prompt-form__count { margin-left: auto; color: var(--text-muted); font: 500 10.5px/1.6 var(--font-mono); white-space: nowrap; }
.prompt-form__count.is-over { color: var(--danger, #b44848); }
.prompt-form__actions { display: flex; flex-wrap: wrap; gap: 8px; }
.prompt-form__example, .prompt-form__clear { padding: 7px 12px; border: 1px solid var(--border-strong); border-radius: 9px; background: var(--bg-page); color: var(--text-primary); font-size: 12.5px; cursor: pointer; }
.prompt-form__example:hover { border-color: var(--accent); color: var(--accent); }
.prompt-form__clear:hover { border-color: var(--border-strong); color: var(--text-secondary); }
.prompt-form__privacy { margin: 12px 0 0; color: var(--text-muted); font-size: 11.5px; line-height: 1.6; }
.prompt-form__control:focus-visible, .prompt-form__example:focus-visible, .prompt-form__clear:focus-visible { outline: 2px solid var(--primary); outline-offset: 2px; }
.sr-only { position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px; overflow: hidden; clip: rect(0, 0, 0, 0); white-space: nowrap; border: 0; }
</style>
