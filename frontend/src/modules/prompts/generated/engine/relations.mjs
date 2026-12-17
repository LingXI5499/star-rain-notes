/**
 * 关联资源解析：把元数据中的 relation 解析为目标端的安全链接。
 * - main：主应用路径无尾斜杠；static：静态站路径保留尾斜杠。
 * - 非法 slug 或非 HTTPS 工具地址返回明确错误，不生成链接。
 */
import { isHttpsUrl, isSafeSlug } from './text.mjs'

export function resolveRelation(relation, target = 'main') {
  if (!relation || typeof relation !== 'object') return { ok: false, error: 'INVALID_RELATION' }
  if (relation.type === 'tutorial') {
    const { courseSlug, chapterSlug } = relation
    if (!isSafeSlug(courseSlug)) return { ok: false, error: 'INVALID_RELATION' }
    if (chapterSlug !== undefined && chapterSlug !== null && chapterSlug !== '' && !isSafeSlug(chapterSlug)) {
      return { ok: false, error: 'INVALID_RELATION' }
    }
    if (target === 'static') {
      const href = chapterSlug ? `/tutorials/${courseSlug}/${chapterSlug}/` : `/tutorials/${courseSlug}/`
      return { ok: true, href, external: false, type: 'tutorial' }
    }
    const href = chapterSlug ? `/tutorials/${courseSlug}/${chapterSlug}` : `/tutorials/${courseSlug}`
    return { ok: true, href, external: false, type: 'tutorial' }
  }
  if (relation.type === 'tool') {
    if (!relation.toolName || typeof relation.toolName !== 'string' || !isHttpsUrl(relation.url)) {
      return { ok: false, error: 'INVALID_RELATION' }
    }
    return { ok: true, href: new URL(relation.url).href, external: true, type: 'tool', name: relation.toolName }
  }
  return { ok: false, error: 'INVALID_RELATION' }
}
