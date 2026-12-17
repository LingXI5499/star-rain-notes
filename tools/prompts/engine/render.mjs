/**
 * 模板变量校验与单次渲染（纯函数，不读取 window）。
 * 用户输入只作为纯文本拼接，不递归解释 $&、$1、反斜杠、{{key}} 或 HTML。
 */
import { MAX_OUTPUT_LENGTH } from './constants.mjs'
import { codePointLength } from './text.mjs'
import { parseTemplate } from './template.mjs'

export function getInitialValues(variables = []) {
  const values = {}
  for (const variable of variables) {
    values[variable.key] = variable.default === null || variable.default === undefined ? '' : String(variable.default)
  }
  return values
}

export function applyExample(variables = [], example = {}) {
  const values = getInitialValues(variables)
  const provided = example && typeof example.values === 'object' && example.values ? example.values : {}
  for (const variable of variables) {
    if (Object.prototype.hasOwnProperty.call(provided, variable.key)) {
      const raw = provided[variable.key]
      values[variable.key] = raw === null || raw === undefined ? '' : String(raw)
    }
  }
  return values
}

/**
 * 校验变量值：必填、长度（按 Unicode code point）、枚举与类型。
 * 空白仅用于判断是否为空，不会 trim 原始值。
 */
export function validateValues(variables = [], values = {}) {
  const errors = []
  const source = values && typeof values === 'object' ? values : {}
  for (const variable of variables) {
    const raw = Object.prototype.hasOwnProperty.call(source, variable.key) ? source[variable.key] : undefined
    if (raw !== undefined && raw !== null && typeof raw !== 'string' && typeof raw !== 'number') {
      errors.push({ key: variable.key, code: 'INVALID_TYPE', message: `${variable.label}必须是文本` })
      continue
    }
    const value = raw === undefined || raw === null ? '' : String(raw)
    const empty = value.trim() === ''
    if (empty) {
      if (variable.required) errors.push({ key: variable.key, code: 'REQUIRED', message: `${variable.label}为必填项` })
      continue
    }
    if (variable.type === 'select') {
      const allowed = (variable.options || []).map(option => option.value)
      if (!allowed.includes(value)) errors.push({ key: variable.key, code: 'INVALID_OPTION', message: `${variable.label}的取值不在允许范围内` })
    }
    if (variable.maxLength && codePointLength(value) > variable.maxLength) {
      errors.push({ key: variable.key, code: 'TOO_LONG', message: `${variable.label}不能超过 ${variable.maxLength} 个字符` })
    }
  }
  return errors
}

/**
 * 渲染模板。必填未通过时仍返回带草稿标记的 preview，但 renderedText=null 且 canCopy=false。
 * @returns {{ preview: string, renderedText: string|null, errors: object[], canCopy: boolean, errorCode?: string }}
 */
export function renderPrompt(body, variables = [], values = {}) {
  const parsed = parseTemplate(body)
  const errors = validateValues(variables, values)
  if (parsed.errors.length) {
    return {
      preview: '',
      renderedText: null,
      errors: [...errors, ...parsed.errors.map(error => ({ key: '_template', code: 'INVALID_TEMPLATE', message: error.message }))],
      canCopy: false,
      errorCode: 'INVALID_TEMPLATE',
    }
  }
  const declared = new Set(variables.map(variable => variable.key))
  if (parsed.variableKeys.some(key => !declared.has(key))) {
    return { preview: '', renderedText: null, errors, canCopy: false, errorCode: 'INVALID_TEMPLATE' }
  }
  const resolved = new Map()
  for (const variable of variables) {
    const raw = Object.prototype.hasOwnProperty.call(values, variable.key) ? values[variable.key] : undefined
    const value = raw === undefined || raw === null ? '' : String(raw)
    if (value.trim() === '') {
      resolved.set(variable.key, variable.required ? `【待填写：${variable.label}】` : String(variable.fallback ?? ''))
    } else if (variable.type === 'select' && !(variable.options || []).some(option => option.value === value)) {
      resolved.set(variable.key, `【无效选项：${variable.label}】`)
    } else {
      resolved.set(variable.key, value)
    }
  }
  const pieces = []
  for (const token of parsed.tokens) {
    if (token.kind === 'literal' || token.kind === 'escaped') {
      pieces.push(token.text)
    } else if (token.kind === 'variable') {
      if (!resolved.has(token.key)) {
        return { preview: '', renderedText: null, errors, canCopy: false, errorCode: 'INVALID_TEMPLATE' }
      }
      pieces.push(resolved.get(token.key))
    }
  }
  const preview = pieces.join('')
  if (codePointLength(preview) > MAX_OUTPUT_LENGTH) {
    return {
      preview,
      renderedText: null,
      errors: [...errors, { key: '_output', code: 'OUTPUT_TOO_LONG', message: `生成结果超过 ${MAX_OUTPUT_LENGTH} 个字符上限，请缩短输入` }],
      canCopy: false,
      errorCode: 'OUTPUT_TOO_LONG',
    }
  }
  const canCopy = errors.length === 0
  return { preview, renderedText: canCopy ? preview : null, errors, canCopy }
}
