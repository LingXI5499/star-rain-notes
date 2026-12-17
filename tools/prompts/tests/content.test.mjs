import test from 'node:test'
import assert from 'node:assert/strict'
import { loadContent, loadTutorialIndex } from '../lib/load-content.mjs'
import { validateContent } from '../lib/validate-core.mjs'
import { buildArtifacts, checkArtifacts } from '../lib/build.mjs'

const content = loadContent()
const tutorialIndex = loadTutorialIndex()

function cloneContent() {
  return {
    ...content,
    categories: structuredClone(content.categories),
    tags: structuredClone(content.tags),
    items: content.items.map(item => ({ ...item, meta: structuredClone(item.meta) })),
  }
}

test('当前内容源通过校验且包含 30 条种子、15 个领域与真实教程关联', () => {
  const { errors, warnings, stats } = validateContent(content, tutorialIndex)
  assert.deepEqual(errors, [])
  assert.equal(stats.total, 30)
  assert.equal(stats.published, 30)
  assert.equal(stats.byCategory.software, 12)
  assert.equal(stats.byCategory.ai, 5)
  assert.equal(stats.byCategory.computer, 3)
  assert.equal(content.categories.length, 15)
  assert.equal(stats.byVerification.pending, 30, '种子模板如实标记为待验证，不伪造已验证记录')
  assert.ok(Array.isArray(warnings))
})

test('校验器拒绝缺字段、错误分类、未知占位符与重复正文', () => {
  const broken = cloneContent()
  delete broken.items[0].meta.title
  broken.items[1].meta.category = 'unknown'
  broken.items[1].meta.subcategory = 'not-exist'
  broken.items[2].body += '\n{{undeclared_variable}}'
  broken.items[3].body = broken.items[4].body
  broken.items[4].meta.slug = broken.items[3].meta.slug
  const { errors } = validateContent(broken, tutorialIndex)
  assert.ok(errors.some(error => error.includes('缺少必填字段 title')))
  assert.ok(errors.some(error => error.includes('category 不存在')))
  assert.ok(errors.some(error => error.includes('未声明的变量 {{undeclared_variable}}')))
  assert.ok(errors.some(error => error.includes('归一化正文与')))
  assert.ok(errors.some(error => error.includes('slug 重复')))
})

test('校验器阻止不合格的公开资源（验证状态、来源许可、关联引用、已撤回 slug）', () => {
  const broken = cloneContent()
  broken.items[0].meta.verification = { status: 'verified', records: [] }
  broken.items[1].meta.verification = { status: 'failed', records: [] }
  broken.items[2].meta.sources = [{ type: 'adapted', title: '外部模板', url: 'http://example.com' }]
  broken.items[3].meta.relations = [{ type: 'tutorial', courseSlug: 'not-a-course', chapterSlug: 'ch-99' }]
  broken.items[4].meta.relations = [{ type: 'tool', toolName: '坏链接', url: 'http://example.com' }]
  broken.retiredSlugs = [broken.items[5].meta.slug]
  broken.items[6].meta.examples = [{ id: 'bad', title: '缺必填变量', values: {} }]
  const { errors } = validateContent(broken, tutorialIndex)
  assert.ok(errors.some(error => error.includes('verified 状态必须有至少一条真实验证记录')))
  assert.ok(errors.some(error => error.includes('verification=failed 禁止公开发布')))
  assert.ok(errors.some(error => error.includes('adapted 来源必须有可核实的 HTTPS 原始 URL')))
  assert.ok(errors.some(error => error.includes('关联教程不存在')))
  assert.ok(errors.some(error => error.includes('tool 关联 URL 必须为 HTTPS')))
  assert.ok(errors.some(error => error.includes('不得复用')))
  assert.ok(errors.some(error => error.includes('示例缺少必填变量')))
})

test('生成结果可复现、双端 digest 一致，且投影与提交文件一致', () => {
  const first = buildArtifacts(content, tutorialIndex)
  const second = buildArtifacts(content, tutorialIndex)
  assert.equal(first.manifest.contentDigest, second.manifest.contentDigest)
  assert.equal(first.files.frontend.get('search-index.json'), second.files.frontend.get('search-index.json'))
  assert.equal(first.files.frontend.get('catalog.json'), second.files.frontend.get('catalog.json'))
  assert.equal(first.catalog.manifest.contentDigest, first.index.manifest.contentDigest)
  assert.equal(first.manifest.publishedCount, 30)
  assert.deepEqual(checkArtifacts(first), [], '两端投影必须与唯一内容源字节级一致；若不一致请运行 generate.mjs')
})

test('只有 published 且未 failed 的资源进入公开投影；归档资源不出现', () => {
  const modified = cloneContent()
  modified.items[0].meta.status = 'draft'
  modified.items[0].meta.publishedAt = null
  modified.items[1].meta.status = 'archived'
  modified.items[2].meta.status = 'review'
  const artifacts = buildArtifacts(modified, tutorialIndex)
  const hidden = new Set([modified.items[0].meta.slug, modified.items[1].meta.slug, modified.items[2].meta.slug])
  assert.equal(artifacts.manifest.publishedCount, 27)
  for (const slug of hidden) {
    assert.equal(artifacts.details.has(slug), false)
    assert.equal(artifacts.files.frontend.has(`details/${slug}.json`), false)
    assert.equal(artifacts.index.documents.some(doc => doc.slug === slug), false)
    assert.equal(artifacts.catalog.cards.some(card => card.slug === slug), false)
  }
  const leaked = Object.values(artifacts.index.inverted).some(row => Object.keys(row).some(id => hidden.has(id)))
  assert.equal(leaked, false, '倒排索引不包含未发布文档')
  assert.ok(Object.keys(artifacts.index.inverted).length > 100)
})

test('生成器不把内部验证记录投影到公开详情', () => {
  const artifacts = buildArtifacts(content, tutorialIndex)
  for (const detail of artifacts.details.values()) {
    assert.equal('records' in detail.verification, false)
    assert.deepEqual(Object.keys(detail.verification).sort(), ['publicNote', 'status'])
  }
  const detailText = artifacts.files.frontend.get('details/sql-optimization.json')
  assert.equal(detailText.includes('verification/pending'), false)
  assert.equal(detailText.includes('"body"'), true)
})
