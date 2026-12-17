/**
 * 列表返回路径记忆：只保存同源内部 /prompts 列表地址，拒绝任意外部或畸形 URL。
 * 存储键使用 sessionStorage，仅存路径，不保存变量输入或正文。
 */
export const RETURN_PATH_KEY = 'star-rain-prompts-return'

function normalizeReturnPath(value) {
  if (typeof value !== 'string' || !value.startsWith('/') || value.startsWith('//') || value.includes('\\') || value.length > 600) return ''
  const cut = value.search(/[?#]/)
  const pathname = cut < 0 ? value : value.slice(0, cut)
  if (!['/prompts', '/useradmin/prompts'].includes(pathname)) return ''
  return value
}

export function saveReturnPath(fullPath) {
  const safe = normalizeReturnPath(fullPath)
  if (!safe) return
  try {
    if (typeof sessionStorage !== 'undefined') sessionStorage.setItem(RETURN_PATH_KEY, safe)
  } catch {
    // 隐私模式等场景下写入失败不影响浏览
  }
}

export function readReturnPath(fallback) {
  try {
    if (typeof sessionStorage === 'undefined') return fallback
    const stored = sessionStorage.getItem(RETURN_PATH_KEY)
    const safe = normalizeReturnPath(stored)
    return safe || fallback
  } catch {
    return fallback
  }
}
