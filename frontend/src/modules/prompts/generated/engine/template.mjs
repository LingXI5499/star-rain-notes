/**
 * 模板占位符解析器：构建校验与运行时渲染共用同一个 token 解析器。
 * 语法：{{key}} 为变量；\{{key}} 为字面量（生成结果移除转义反斜杠，原始复制保留源文本）。
 */
import { VARIABLE_KEY_PATTERN } from './text.mjs'

export function parseTemplate(body) {
  const source = String(body ?? '')
  const tokens = []
  const errors = []
  const variableKeys = []
  let literal = ''
  let index = 0
  const flush = () => {
    if (literal) {
      tokens.push({ kind: 'literal', text: literal })
      literal = ''
    }
  }
  while (index < source.length) {
    if (source[index] === '\\' && source.startsWith('\\{{', index)) {
      const end = source.indexOf('}}', index + 3)
      if (end === -1) {
        errors.push({ code: 'MALFORMED_PLACEHOLDER', index, message: '转义占位符缺少结束的 }}' })
        literal += source.slice(index)
        index = source.length
        break
      }
      flush()
      tokens.push({ kind: 'escaped', text: source.slice(index + 1, end + 2) })
      index = end + 2
      continue
    }
    if (source[index] === '{' && source[index + 1] === '{') {
      const end = source.indexOf('}}', index + 2)
      if (end === -1) {
        errors.push({ code: 'MALFORMED_PLACEHOLDER', index, message: '占位符缺少结束的 }}' })
        literal += source.slice(index)
        index = source.length
        break
      }
      const inner = source.slice(index + 2, end)
      flush()
      if (!VARIABLE_KEY_PATTERN.test(inner)) {
        errors.push({ code: 'INVALID_PLACEHOLDER', index, message: `无效占位符 {{${inner}}}` })
      } else {
        tokens.push({ kind: 'variable', key: inner })
        if (!variableKeys.includes(inner)) variableKeys.push(inner)
      }
      index = end + 2
      continue
    }
    literal += source[index]
    index += 1
  }
  flush()
  return { tokens, variableKeys, errors }
}

/**
 * 校验正文占位符与变量声明是否严格一致（构建期使用）。
 * @returns {string[]} 错误信息列表
 */
export function validateTemplateVariables(body, variables) {
  const parsed = parseTemplate(body)
  const errors = parsed.errors.map(error => `${error.message}（位置 ${error.index}）`)
  const declared = (variables || []).map(variable => variable.key)
  const declaredSet = new Set(declared)
  if (declaredSet.size !== declared.length) errors.push('变量 key 存在重复声明')
  for (const key of parsed.variableKeys) {
    if (!declaredSet.has(key)) errors.push(`正文使用了未声明的变量 {{${key}}}`)
  }
  for (const key of declaredSet) {
    if (!parsed.variableKeys.includes(key)) errors.push(`变量 ${key} 已声明但正文中没有对应占位符`)
  }
  return errors
}
