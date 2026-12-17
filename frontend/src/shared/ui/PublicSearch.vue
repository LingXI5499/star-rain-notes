<script setup>
/**
 * PublicSearch.vue：跨模块基础模块的视图组件。
 * 职责范围：路由、应用装配、共享组件或样式能力。
 * 组织模板和交互状态；输入属性与输出事件以本组件的 defineProps、defineEmits 声明为准。
 * 主要依赖：vue。
 * 组件输入：modelValue、label、placeholder、disabled、debounce；默认值与类型见 defineProps。
 * 组件输出事件：update:modelValue、search；负载由 emit 调用给出。
 * 主要响应式状态：props、emit、composing。
 * 阅读入口：cancel（取消当前操作）；submit（提交当前操作）；input（input的处理函数）；clear（清理当前操作）。
 */


import { onBeforeUnmount, ref } from 'vue'
/**
 * 组件输入；通过 defineProps 建立。
 */
const props = defineProps({ modelValue: { type: String, default: '' }, label: { type: String, default: '搜索' }, placeholder: { type: String, default: '搜索关键词…' }, disabled: Boolean, debounce: { type: Number, default: 350 } })
/**
 * 事件发射器；通过 defineEmits 建立。
 */
const emit = defineEmits(['update:modelValue', 'search'])
/**
 * composing；通过 ref 建立。
 * 用于驱动组件或组合式函数的状态变化；修改后由 Vue 更新相关视图。
 */
const composing = ref(false)
let timer
/**
 * 取消当前操作。
 * 主要协作：clearTimeout。
 */
function cancel() { clearTimeout(timer) }
/**
 * 提交当前操作。
 * 主要协作：cancel、emit、props.modelValue.trim。
 */
function submit() { cancel(); if (!composing.value) emit('search', props.modelValue.trim()) }
/**
 * input的处理函数。
 * 主要协作：emit、cancel、setTimeout。
 * @param event 事件；默认值、解构字段与可选参数见函数签名。
 */
function input(event) { emit('update:modelValue', event.target.value); cancel(); if (!composing.value && !event.isComposing) timer = setTimeout(submit, props.debounce) }
/**
 * 清理当前操作。
 * 主要协作：cancel、emit。
 */
function clear() { cancel(); emit('update:modelValue', ''); emit('search', '') }
/**
 * 组件销毁前释放监听、定时器、请求或其它资源，具体清理对象见回调。
 */
onBeforeUnmount(cancel)
</script>
<template><div class="public-search"><span class="public-search__label">{{ label }}</span><div class="public-search__field"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.6-3.6"/></svg><input class="public-search__input" :value="modelValue" type="search" :aria-label="label" :placeholder="placeholder" :disabled="disabled" maxlength="100" autocomplete="off" @input="input" @keydown.enter.prevent="submit" @compositionstart="composing = true; cancel()" @compositionend="composing = false; input($event)"><button v-if="modelValue" type="button" class="public-search__clear" :disabled="disabled" :aria-label="'清空' + label" @click="clear">×</button></div></div></template>
<style scoped>
/**
 * 组件局部样式：单层圆角搜索框，左侧搜索图标，右侧清空按钮。
 * 标签仅保留给读屏和 aria-label 使用，不再额外占一行。
 */
.public-search{position:relative;display:block;flex:1;min-width:min(100%,220px);line-height:1.5}
  .public-search__label{position:absolute;width:1px;height:1px;margin:-1px;padding:0;overflow:hidden;clip:rect(0 0 0 0);clip-path:inset(50%);white-space:nowrap;border:0}
  .public-search__field{display:flex;align-items:center;gap:9px;min-height:44px;padding:0 7px 0 15px;border:1px solid var(--border);border-radius:999px;background:var(--bg-elevated,var(--bg-surface));color:var(--text-muted);transition:border-color .18s ease,box-shadow .18s ease,background-color .18s ease}
  .public-search__field:focus-within{border-color:var(--primary);background:var(--bg-surface);box-shadow:0 0 0 3px var(--primary-soft)}
  .public-search__field>svg{width:18px;height:18px;flex-shrink:0;fill:none;stroke:currentColor;stroke-width:1.7;stroke-linecap:round}
  .public-search .public-search__field .public-search__input{box-sizing:border-box;flex:1;width:100%;min-width:0;height:42px;min-height:0;margin:0;padding:0;border:0;border-radius:0;background:transparent;color:var(--text-primary);font:inherit;font-size:14px;line-height:1.5;outline:none;box-shadow:none;appearance:none}
  .public-search__input::placeholder{color:var(--text-muted);opacity:.85}
  .public-search__input::-webkit-search-cancel-button{display:none}
  .public-search .public-search__field .public-search__clear{display:grid;place-items:center;width:28px;height:28px;min-height:0;padding:0;border:0;border-radius:50%;background:transparent;color:var(--text-muted);font:inherit;font-size:17px;line-height:1;cursor:pointer;transition:background-color .15s ease,color .15s ease}
  .public-search .public-search__field .public-search__clear:hover:not(:disabled){background:var(--bg-subtle);color:var(--primary)}
  .public-search__clear:focus-visible{outline:2px solid var(--primary);outline-offset:1px}
</style>
