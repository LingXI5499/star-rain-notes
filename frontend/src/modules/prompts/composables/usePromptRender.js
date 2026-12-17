/**
 * usePromptRender：模板变量表单的内存状态与实时渲染。
 * 输入只保存在当前页面内存，不写入 URL、localStorage 或发送到服务端。
 */
import { computed, reactive, watch } from 'vue'
import { applyExample, renderPrompt } from '../generated/engine/index.mjs'

export function usePromptRender(detailRef) {
  const values = reactive({})
  const variables = computed(() => detailRef.value?.variables || [])

  function resetValues() {
    for (const key of Object.keys(values)) delete values[key]
    for (const variable of variables.value) {
      values[variable.key] = variable.default === null || variable.default === undefined ? '' : String(variable.default)
    }
  }

  watch(variables, resetValues, { immediate: true })

  const result = computed(() => {
    const detail = detailRef.value
    if (!detail) return null
    return renderPrompt(detail.body, detail.variables || [], { ...values })
  })

  const errorsByKey = computed(() => {
    const map = {}
    for (const error of result.value?.errors || []) {
      if (error.key && error.key[0] !== '_' && !map[error.key]) map[error.key] = error
    }
    return map
  })

  function setValue(key, value) {
    if (Object.prototype.hasOwnProperty.call(values, key)) values[key] = value
  }

  function fillExample(example) {
    const applied = applyExample(variables.value, example || {})
    for (const key of Object.keys(values)) values[key] = applied[key] ?? ''
  }

  function clear() {
    resetValues()
  }

  return { values, variables, result, errorsByKey, setValue, fillExample, clear }
}
