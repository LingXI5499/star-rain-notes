/**
 * 文本基础工具：NFKC 归一、空白折叠、码点长度与安全截断。
 * 保留 C++、C#、.NET、Node.js、AI Coding 等关键字符，不做粗暴标点删除。
 */
export const SLUG_PATTERN = /^[a-z0-9]+(?:-[a-z0-9]+)*$/
export const VARIABLE_KEY_PATTERN = /^[a-z][a-z0-9_]{0,39}$/

export function codePointLength(value) {
  return Array.from(String(value ?? '')).length
}

export function truncateCodePoints(value, max) {
  const chars = Array.from(String(value ?? ''))
  return chars.length <= max ? chars.join('') : chars.slice(0, max).join('')
}

export function normalizeText(input) {
  return String(input ?? '')
    .normalize('NFKC')
    .toLowerCase()
    .replace(/[\u0000-\u001f\u007f]/g, ' ')
    .replace(/\s+/g, ' ')
    .trim()
}

export function normalizeTitle(title) {
  return normalizeText(title).replace(/\s+/g, '')
}

export function isAsciiOnly(text) {
  return /^[\x20-\x7e]+$/.test(String(text ?? ''))
}

export function hasControlChars(value) {
  return /[\u0000-\u0008\u000b\u000c\u000e-\u001f\u007f]/.test(String(value ?? ''))
}

export function isSafeSlug(value) {
  return typeof value === 'string' && value.length >= 1 && value.length <= 80 && SLUG_PATTERN.test(value)
}

export function isHttpsUrl(value) {
  if (typeof value !== 'string' || !value.trim()) return false
  try {
    const url = new URL(value)
    return url.protocol === 'https:' && Boolean(url.hostname)
  } catch {
    return false
  }
}

export function isValidDate(value) {
  if (typeof value !== 'string' || !/^\d{4}-\d{2}-\d{2}$/.test(value)) return false
  const date = new Date(`${value}T00:00:00Z`)
  return !Number.isNaN(date.getTime()) && date.toISOString().slice(0, 10) === value
}
