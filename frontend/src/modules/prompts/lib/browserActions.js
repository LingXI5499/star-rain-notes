/**
 * browserActions.js：浏览器侧复制与 Markdown 下载适配器。
 * 共享引擎保持纯函数；只有本文件接触 navigator / Blob / DOM。
 */
export async function copyText(text) {
  const value = String(text ?? '')
  try {
    if (typeof navigator !== 'undefined' && navigator.clipboard && typeof navigator.clipboard.writeText === 'function') {
      await navigator.clipboard.writeText(value)
      return { ok: true }
    }
  } catch {
    return { ok: false, code: 'COPY_DENIED', message: '浏览器拒绝了剪贴板访问，请手动选中文本复制' }
  }
  return { ok: false, code: 'COPY_DENIED', message: '当前环境不支持自动复制，请手动选中文本复制' }
}

export function downloadMarkdown(slug, text, variant = 'raw') {
  try {
    const safeSlug = /^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(String(slug)) ? slug : 'prompt'
    const filename = variant === 'rendered' ? `${safeSlug}-filled.md` : `${safeSlug}.md`
    const blob = new Blob([String(text ?? '')], { type: 'text/markdown;charset=utf-8' })
    const url = URL.createObjectURL(blob)
    const link = document.createElement('a')
    link.href = url
    link.download = filename
    link.rel = 'noopener'
    link.style.display = 'none'
    document.body.appendChild(link)
    link.click()
    link.remove()
    setTimeout(() => URL.revokeObjectURL(url), 1000)
    return { ok: true, filename }
  } catch {
    return { ok: false, code: 'DOWNLOAD_FAILED', message: '下载未能发起，请手动复制文本' }
  }
}

export function selectElementText(element) {
  if (!element || typeof window === 'undefined' || !window.getSelection) return false
  try {
    const range = document.createRange()
    range.selectNodeContents(element)
    const selection = window.getSelection()
    selection.removeAllRanges()
    selection.addRange(range)
    return true
  } catch {
    return false
  }
}
