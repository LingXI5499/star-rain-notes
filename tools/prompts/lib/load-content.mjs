import fs from 'node:fs'
import path from 'node:path'
import { createHash } from 'node:crypto'
import { PROMPTS_ROOT, TUTORIALS_DIR } from './paths.mjs'
import { buildDictionary } from '../engine/dictionary.mjs'
import { ENVIRONMENTS } from '../engine/constants.mjs'

function readJSON(file) {
  return JSON.parse(fs.readFileSync(file, 'utf8'))
}

export function sha256(text) {
  return createHash('sha256').update(text, 'utf8').digest('hex')
}

/** 加载教程目录索引（真实 course/chapter slug 与标题），仅用于校验与解析关联资源。 */
export function loadTutorialIndex(dir = TUTORIALS_DIR) {
  const index = new Map()
  if (!fs.existsSync(dir)) return index
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    if (!entry.isDirectory()) continue
    const file = path.join(dir, entry.name, 'course.json')
    if (!fs.existsSync(file)) continue
    const course = readJSON(file)
    const chapters = new Map()
    for (const group of course.groups || []) {
      for (const chapter of group.chapters || []) chapters.set(chapter.slug, chapter.title)
    }
    index.set(course.slug, { slug: course.slug, title: course.title, path: course.path, chapters })
  }
  return index
}

/** 加载唯一人工维护内容源：分类、标签、词典、已撤回 slug 与全部模板条目。 */
export function loadContent(root = PROMPTS_ROOT) {
  const categoriesFile = readJSON(path.join(root, 'categories.json'))
  const tagsFile = readJSON(path.join(root, 'tags.json'))
  const synonymsFile = readJSON(path.join(root, 'synonyms.json'))
  const termsFile = readJSON(path.join(root, 'terms.json'))
  const retiredFile = readJSON(path.join(root, 'retired-slugs.json'))

  const dictionary = buildDictionary({
    synonyms: synonymsFile.synonyms || {},
    abbreviations: synonymsFile.abbreviations || {},
    pinyin: synonymsFile.pinyin || {},
    terms: termsFile.terms || [],
    stopwords: termsFile.stopwords || [],
  })

  const items = []
  const itemsDir = path.join(root, 'items')
  if (fs.existsSync(itemsDir)) {
    for (const categoryEntry of fs.readdirSync(itemsDir, { withFileTypes: true }).filter(entry => entry.isDirectory()).sort((a, b) => a.name.localeCompare(b.name))) {
      const categoryDir = path.join(itemsDir, categoryEntry.name)
      for (const slugEntry of fs.readdirSync(categoryDir, { withFileTypes: true }).filter(entry => entry.isDirectory()).sort((a, b) => a.name.localeCompare(b.name))) {
        const itemDir = path.join(categoryDir, slugEntry.name)
        const metaFile = path.join(itemDir, 'meta.json')
        const bodyFile = path.join(itemDir, 'prompt.md')
        items.push({
          dir: itemDir,
          dirCategory: categoryEntry.name,
          dirSlug: slugEntry.name,
          meta: fs.existsSync(metaFile) ? readJSON(metaFile) : null,
          metaFile,
          body: fs.existsSync(bodyFile) ? fs.readFileSync(bodyFile, 'utf8') : null,
          bodyFile,
        })
      }
    }
  }

  const verification = new Map()
  const verificationDir = path.join(root, 'verification')
  if (fs.existsSync(verificationDir)) {
    for (const file of fs.readdirSync(verificationDir).filter(name => name.endsWith('.json')).sort()) {
      try {
        const record = readJSON(path.join(verificationDir, file))
        if (record && record.slug) verification.set(record.slug, record)
      } catch {
        // 验证记录损坏由校验器报告
      }
    }
  }

  return {
    root,
    schemaVersion: categoriesFile.schemaVersion,
    categories: categoriesFile.categories || [],
    tags: tagsFile.tags || [],
    synonyms: synonymsFile,
    terms: termsFile,
    dictionary,
    retiredSlugs: retiredFile.slugs || [],
    environments: ENVIRONMENTS,
    items,
    verification,
  }
}
