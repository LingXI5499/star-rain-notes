/**
 * 构建双端公开投影：manifest / catalog / search-index / details / 共享引擎副本。
 * 相同内容源生成完全相同的字节，不读取当前时间，确保可复现与 digest 一致。
 */
import fs from 'node:fs'
import path from 'node:path'
import { ENGINE_VERSION, ENVIRONMENTS, SCHEMA_VERSION } from '../engine/constants.mjs'
import { extractIndexTokens } from '../engine/dictionary.mjs'
import { buildInvertedIndex, plainExcerpt } from '../engine/indexer.mjs'
import { resolveRelation } from '../engine/relations.mjs'
import { sha256 } from './load-content.mjs'
import { ENGINE_DIR, FRONTEND_GENERATED_DIR, SITE_ENGINE_DIR, SITE_PROMPTS_DIR } from './paths.mjs'

const TAG_KIND_ORDER = { technology: 0, task: 1, role: 2, output: 3 }
const MAX_BODY_TOKENS = 200

function compareText(a, b) {
  return a < b ? -1 : a > b ? 1 : 0
}

function jsonText(value) {
  return JSON.stringify(value, null, 2) + '\n'
}

function engineFiles() {
  const files = new Map()
  for (const name of fs.readdirSync(ENGINE_DIR).filter(file => file.endsWith('.mjs')).sort()) {
    files.set(`engine/${name}`, fs.readFileSync(path.join(ENGINE_DIR, name), 'utf8'))
  }
  return files
}

function limitBodyTokens(tokens) {
  if (tokens.length <= MAX_BODY_TOKENS) return tokens
  const multi = tokens.filter(token => token.length > 1)
  const single = tokens.filter(token => token.length === 1)
  return [...multi.slice(0, MAX_BODY_TOKENS), ...single.slice(0, Math.max(0, MAX_BODY_TOKENS - multi.length))].sort()
}

/**
 * @returns {{ manifest, catalog, index, details: Map<string, object>, files: { frontend: Map, siteContent: Map, siteEngine: Map } }}
 */
export function buildArtifacts(content, tutorialIndex) {
  const categoryById = new Map(content.categories.map(category => [category.id, category]))
  const tagById = new Map(content.tags.map(tag => [tag.id, tag]))
  const envById = new Map(ENVIRONMENTS.map(env => [env.id, env]))

  const categories = [...content.categories]
    .sort((a, b) => a.order - b.order || compareText(a.id, b.id))
    .map(category => ({
      id: category.id,
      label: category.label,
      icon: category.icon,
      hue: category.hue ?? 210,
      summary: category.summary,
      order: category.order,
      children: [...category.children]
        .sort((a, b) => a.order - b.order || compareText(a.id, b.id))
        .map(child => ({ id: child.id, label: child.label, order: child.order, summary: child.summary })),
    }))

  const tags = [...content.tags]
    .sort((a, b) => (TAG_KIND_ORDER[a.kind] ?? 9) - (TAG_KIND_ORDER[b.kind] ?? 9) || compareText(a.id, b.id))
    .map(tag => ({ id: tag.id, label: tag.label, kind: tag.kind, aliases: tag.aliases || [] }))

  const published = content.items
    .filter(item => item.meta && item.meta.status === 'published' && item.meta.verification?.status !== 'failed')
    .sort((a, b) => compareText(a.meta.slug, b.meta.slug))

  const cards = []
  const details = new Map()
  const documents = []
  const categoryCounts = {}

  for (const item of published) {
    const meta = item.meta
    const category = categoryById.get(meta.category)
    const subcategory = category.children.find(child => child.id === meta.subcategory)
    const tagLabels = meta.tags.map(id => tagById.get(id).label)
    const techLabels = meta.tech.map(id => tagById.get(id).label)
    const environmentLabels = meta.environment.map(id => envById.get(id).label)

    const relations = (meta.relations || []).map(relation => {
      const resolved = resolveRelation(relation, 'main')
      if (!resolved.ok) throw new Error(`Invalid relation in ${meta.slug}`)
      if (relation.type === 'tutorial') {
        const course = tutorialIndex.get(relation.courseSlug)
        if (!course) throw new Error(`Unknown tutorial course ${relation.courseSlug} in ${meta.slug}`)
        const row = { type: 'tutorial', courseSlug: relation.courseSlug, courseTitle: course.title }
        if (relation.chapterSlug) {
          if (!course.chapters.has(relation.chapterSlug)) throw new Error(`Unknown chapter ${relation.courseSlug}/${relation.chapterSlug} in ${meta.slug}`)
          row.chapterSlug = relation.chapterSlug
          row.chapterTitle = course.chapters.get(relation.chapterSlug)
        }
        return row
      }
      return { type: 'tool', toolName: relation.toolName, url: new URL(relation.url).href }
    })

    const verification = { status: meta.verification.status, publicNote: meta.verification.publicNote || '' }
    if (meta.verification.status === 'verified' && Array.isArray(meta.verification.records) && meta.verification.records.length) {
      verification.lastVerifiedAt = meta.verification.records.map(record => record.date).sort().at(-1)
    }

    const detail = {
      slug: meta.slug,
      title: meta.title,
      ...(meta.titleEn ? { titleEn: meta.titleEn } : {}),
      description: meta.description,
      category: meta.category,
      subcategory: meta.subcategory,
      categoryLabel: category.label,
      subcategoryLabel: subcategory.label,
      categoryIcon: category.icon,
      categoryHue: category.hue ?? 210,
      type: meta.type,
      language: meta.language,
      tags: meta.tags,
      tagLabels,
      tech: meta.tech,
      techLabels,
      environment: meta.environment,
      environmentLabels,
      ...(meta.models ? { models: meta.models } : {}),
      prerequisites: meta.prerequisites,
      usage: meta.usage,
      variables: meta.variables,
      examples: meta.examples,
      outputDescription: meta.outputDescription,
      sources: meta.sources,
      relations,
      version: meta.version,
      status: meta.status,
      verification,
      featured: meta.featured,
      featuredOrder: meta.featuredOrder,
      createdAt: meta.createdAt,
      publishedAt: meta.publishedAt,
      updatedAt: meta.updatedAt,
      body: item.body,
    }
    details.set(meta.slug, detail)

    cards.push({
      slug: meta.slug,
      title: meta.title,
      ...(meta.titleEn ? { titleEn: meta.titleEn } : {}),
      description: meta.description,
      category: meta.category,
      subcategory: meta.subcategory,
      type: meta.type,
      language: meta.language,
      tags: meta.tags,
      tech: meta.tech,
      environment: meta.environment,
      featured: meta.featured,
      featuredOrder: meta.featuredOrder,
      verificationStatus: meta.verification.status,
      version: meta.version,
      updatedAt: meta.updatedAt,
      publishedAt: meta.publishedAt,
    })

    const plain = plainExcerpt(item.body, 8000)
    const bodyTokens = limitBodyTokens(extractIndexTokens(plain, content.dictionary))
    documents.push({
      id: meta.slug,
      slug: meta.slug,
      title: meta.title,
      titleEn: meta.titleEn || '',
      description: meta.description,
      aliases: meta.aliases,
      tasks: meta.tasks,
      problems: meta.problems,
      tags: meta.tags,
      tagLabels,
      tech: meta.tech,
      techLabels,
      category: meta.category,
      subcategory: meta.subcategory,
      categoryLabel: category.label,
      subcategoryLabel: subcategory.label,
      environment: meta.environment,
      environmentLabels,
      ...(meta.models ? { models: meta.models } : {}),
      excerpt: plainExcerpt(item.body, 160),
      bodyTokens,
      featured: meta.featured,
      featuredOrder: meta.featuredOrder,
      updatedAt: meta.updatedAt,
      type: meta.type,
      verificationStatus: meta.verification.status,
      version: meta.version,
    })

    categoryCounts[meta.category] = (categoryCounts[meta.category] || 0) + 1
  }

  const sortedCounts = {}
  for (const key of Object.keys(categoryCounts).sort()) sortedCounts[key] = categoryCounts[key]

  const digestSource = {
    schemaVersion: SCHEMA_VERSION,
    engineVersion: ENGINE_VERSION,
    cards,
    details: [...details.values()],
    dictionary: content.dictionary,
  }
  const contentDigest = sha256(JSON.stringify(digestSource))
  const manifest = {
    schemaVersion: SCHEMA_VERSION,
    engineVersion: ENGINE_VERSION,
    contentDigest,
    publishedCount: cards.length,
    categoryCounts: sortedCounts,
  }

  const catalog = { manifest, categories, tags, environments: ENVIRONMENTS.map(env => ({ ...env })), cards }
  const inverted = buildInvertedIndex(documents, content.dictionary)
  const index = { manifest, dictionary: content.dictionary, documents, inverted }

  const frontend = new Map()
  const siteContent = new Map()
  for (const [name, data] of [['manifest.json', manifest], ['catalog.json', catalog], ['search-index.json', index]]) {
    const text = jsonText(data)
    frontend.set(name, text)
    siteContent.set(name, text)
  }
  for (const [slug, detail] of [...details.entries()].sort((a, b) => compareText(a[0], b[0]))) {
    const text = jsonText(detail)
    frontend.set(`details/${slug}.json`, text)
    siteContent.set(`details/${slug}.json`, text)
  }
  const engine = engineFiles()
  for (const [name, text] of engine) frontend.set(name, text)
  // 静态站引擎投影去掉 "engine/" 前缀，直接落在 star-rain-notes-site/src/utils/prompts/engine/ 下
  const siteEngine = new Map()
  for (const [name, text] of engine) {
    const siteText = name === 'engine/search.mjs'
      ? text.replace("import Fuse from 'fuse.js'", "import Fuse from 'fuse.js'")
      : text
    siteEngine.set(name.replace(/^engine\//, ''), siteText)
  }

  return { manifest, catalog, index, details, files: { frontend, siteContent, siteEngine } }
}

function walkFiles(dir, base = dir, output = []) {
  if (!fs.existsSync(dir)) return output
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    const full = path.join(dir, entry.name)
    if (entry.isDirectory()) walkFiles(full, base, output)
    else output.push(path.relative(base, full).replaceAll('\\', '/'))
  }
  return output.sort()
}

function pruneEmptyDirs(dir, keepRoot = true) {
  if (!fs.existsSync(dir)) return
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    if (entry.isDirectory()) pruneEmptyDirs(path.join(dir, entry.name), false)
  }
  if (!keepRoot && fs.readdirSync(dir).length === 0) fs.rmdirSync(dir)
}

/**
 * 把投影同步到目标目录：仅覆盖变化文件、逐个删除多余文件与空目录。
 * 不做整目录递归删除，避免误删目标目录中的其他内容，也兼容 Windows 文件占用与受保护删除策略。
 */
export function writeProjection(targetDir, files) {
  fs.mkdirSync(targetDir, { recursive: true })
  const expected = new Set([...files.keys()].map(relative => relative.replaceAll('\\', '/')))
  for (const [relative, text] of [...files.entries()].sort((a, b) => compareText(a[0], b[0]))) {
    const file = path.join(targetDir, relative)
    fs.mkdirSync(path.dirname(file), { recursive: true })
    if (fs.existsSync(file) && fs.readFileSync(file, 'utf8') === text) continue
    const tempFile = `${file}.tmp-${process.pid}`
    fs.writeFileSync(tempFile, text, 'utf8')
    fs.renameSync(tempFile, file)
  }
  for (const relative of walkFiles(targetDir)) {
    if (!expected.has(relative)) fs.unlinkSync(path.join(targetDir, relative))
  }
  pruneEmptyDirs(targetDir)
}

export function writeArtifacts(artifacts, targets = {}) {
  const frontendDir = targets.frontendDir || FRONTEND_GENERATED_DIR
  const siteDir = targets.siteDir || SITE_PROMPTS_DIR
  const siteEngineDir = targets.siteEngineDir || SITE_ENGINE_DIR
  writeProjection(frontendDir, artifacts.files.frontend)
  writeProjection(siteDir, artifacts.files.siteContent)
  writeProjection(siteEngineDir, artifacts.files.siteEngine)
}

export function compareProjection(targetDir, expectedFiles) {
  const differences = []
  const actualFiles = new Set(walkFiles(targetDir))
  for (const [relative, expected] of expectedFiles) {
    const file = path.join(targetDir, relative)
    if (!fs.existsSync(file)) {
      differences.push(`缺少文件：${relative}`)
      continue
    }
    const actual = fs.readFileSync(file, 'utf8')
    if (actual !== expected) differences.push(`内容不一致：${relative}`)
    actualFiles.delete(relative)
  }
  for (const extra of actualFiles) differences.push(`多余文件：${extra}`)
  return differences
}

export function checkArtifacts(artifacts, targets = {}) {
  const frontendDir = targets.frontendDir || FRONTEND_GENERATED_DIR
  const siteDir = targets.siteDir || SITE_PROMPTS_DIR
  const siteEngineDir = targets.siteEngineDir || SITE_ENGINE_DIR
  return [
    ...compareProjection(frontendDir, artifacts.files.frontend).map(item => `frontend: ${item}`),
    ...compareProjection(siteDir, artifacts.files.siteContent).map(item => `site-content: ${item}`),
    ...compareProjection(siteEngineDir, artifacts.files.siteEngine).map(item => `site-engine: ${item}`),
  ]
}
