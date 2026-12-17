/**
 * 索引派生逻辑：字段文本归一化、正文摘要与倒排索引构建。
 * 生成器（Node）与检索（浏览器）共用 normalizeFieldTexts，保证两端字段口径一致。
 */
import { FIELD_GROUPS, FIELD_MASKS } from './constants.mjs'
import { extractIndexTokens } from './dictionary.mjs'
import { codePointLength, normalizeText, truncateCodePoints } from './text.mjs'

/** 从原始 Markdown 生成不超过 max 字符的纯文本摘要（用于正文索引与卡片摘要补充）。 */
export function plainExcerpt(markdown, max = 160) {
  const text = String(markdown ?? '')
    .replace(/```[\s\S]*?```/g, ' ')
    .replace(/`([^`]*)`/g, '$1')
    .replace(/!\[[^\]]*\]\([^)]*\)/g, ' ')
    .replace(/\[([^\]]*)\]\([^)]*\)/g, '$1')
    .replace(/^#{1,6}\s+/gm, '')
    .replace(/^\s*[-*+]\s+/gm, '')
    .replace(/^\s*\d+\.\s+/gm, '')
    .replace(/[*_~>|]/g, ' ')
    .replace(/\{\{[^}]*\}\}/g, ' ')
    .replace(/\\\{\{[^}]*\}\}/g, ' ')
    .replace(/\s+/g, ' ')
    .trim()
  return truncateCodePoints(text, max)
}

/**
 * 为检索文档生成 5 组归一化字段文本：
 * title（含 titleEn）、aliases、tasks（描述 + 任务 + 问题）、meta（标签/分类/环境）、body（摘要 + 正文词项）。
 */
export function normalizeFieldTexts(doc = {}) {
  return {
    title: normalizeText([doc.title, doc.titleEn].filter(Boolean).join(' ')),
    aliases: normalizeText((doc.aliases || []).join(' ')),
    tasks: normalizeText([doc.description, ...(doc.tasks || []), ...(doc.problems || [])].filter(Boolean).join(' ')),
    meta: normalizeText([
      ...(doc.tagLabels || []),
      ...(doc.techLabels || []),
      doc.categoryLabel,
      doc.subcategoryLabel,
      ...(doc.environmentLabels || []),
      ...(doc.models || []),
    ].filter(Boolean).join(' ')),
    body: normalizeText([doc.excerpt || '', ...(doc.bodyTokens || [])].join(' ')),
  }
}

/** 构建倒排索引：token -> { docId: 字段位掩码 }，键与文档顺序固定以保证可复现。 */
export function buildInvertedIndex(documents = [], dictionary = { terms: [] }) {
  const postings = new Map()
  for (const doc of documents) {
    const fields = normalizeFieldTexts(doc)
    for (const group of FIELD_GROUPS) {
      const mask = FIELD_MASKS[group.key]
      for (const token of extractIndexTokens(fields[group.key], dictionary, { bigrams: group.key !== 'body' })) {
        let entry = postings.get(token)
        if (!entry) {
          entry = new Map()
          postings.set(token, entry)
        }
        entry.set(doc.id, (entry.get(doc.id) || 0) | mask)
      }
    }
  }
  const inverted = {}
  for (const token of [...postings.keys()].sort()) {
    const entry = postings.get(token)
    const row = {}
    for (const docId of [...entry.keys()].sort()) row[docId] = entry.get(docId)
    inverted[token] = row
  }
  return inverted
}

export { codePointLength }
