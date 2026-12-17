/**
 * 内容校验核心：结构（schema 等价规则）+ 语义 + 引用 + 来源 + 安全 + 去重。
 * 校验失败不生成发布制品；警告不阻止发布但会打印。
 */
import { FIELD_GROUPS } from '../engine/constants.mjs'
import { codePointLength, hasControlChars, isHttpsUrl, isSafeSlug, isValidDate, normalizeText, normalizeTitle } from '../engine/text.mjs'
import { parseTemplate, validateTemplateVariables } from '../engine/template.mjs'
import { sha256 } from './load-content.mjs'

const ENV_IDS = new Set(['general-chat', 'coding-agent', 'research-tool', 'image-model', 'video-model', 'audio-model'])
const TAG_KINDS = new Set(['technology', 'task', 'role', 'output'])
const LANGUAGES = new Set(['zh-CN', 'en', 'mixed'])
const STATUSES = new Set(['draft', 'review', 'published', 'archived'])
const VERIFICATIONS = new Set(['pending', 'verified', 'failed'])
const VARIABLE_TYPES = new Set(['text', 'textarea', 'select'])
const DEFAULT_MAX = { text: 300, textarea: 10000, select: 100 }
const SLUG_KEYS = ['slug', 'title', 'description', 'category', 'subcategory', 'type', 'language']
const REQUIRED_META_KEYS = [
  'schemaVersion', 'slug', 'title', 'description', 'category', 'subcategory', 'type', 'language',
  'tags', 'tech', 'aliases', 'tasks', 'problems', 'environment', 'prerequisites', 'usage',
  'variables', 'examples', 'outputDescription', 'sources', 'relations', 'version', 'status',
  'verification', 'featured', 'featuredOrder', 'createdAt', 'publishedAt', 'updatedAt',
]

function isPlainObject(value) {
  return value !== null && typeof value === 'object' && !Array.isArray(value)
}

function nonEmptyString(value) {
  return typeof value === 'string' && value.trim().length > 0
}

function stringArray(value, { min = 0, max = Infinity } = {}) {
  return Array.isArray(value) && value.length >= min && value.length <= max && value.every(item => nonEmptyString(item))
}

function collectStrings(value, output = []) {
  if (typeof value === 'string') output.push(value)
  else if (Array.isArray(value)) value.forEach(item => collectStrings(item, output))
  else if (isPlainObject(value)) Object.values(value).forEach(item => collectStrings(item, output))
  return output
}

function normalizeBodyForHash(body) {
  return String(body).replace(/\r\n/g, '\n').split('\n').map(line => line.trim()).join('\n').trim()
}

function tokenSetForSimilarity(text) {
  const normalized = normalizeText(text).replace(/\s+/g, ' ')
  const set = new Set()
  for (const word of normalized.match(/[a-z0-9+#._/-]+/g) || []) set.add(word)
  const cjk = normalized.replace(/[^\u3400-\u9fff]+/g, ' ').trim().split(/\s+/).filter(Boolean)
  for (const run of cjk) {
    if (run.length === 1) set.add(run)
    for (let i = 0; i < run.length - 1; i++) set.add(run.slice(i, i + 2))
  }
  return set
}

function jaccard(a, b) {
  if (!a.size || !b.size) return 0
  let intersection = 0
  for (const value of a) if (b.has(value)) intersection += 1
  return intersection / (a.size + b.size - intersection)
}

export function validateContent(content, tutorialIndex) {
  const errors = []
  const warnings = []
  const push = (label, message) => errors.push(`${label}: ${message}`)

  if (content.schemaVersion !== 1) errors.push('categories.json: schemaVersion 必须为 1')

  // ---------- 分类 ----------
  const categories = Array.isArray(content.categories) ? content.categories : []
  const categoryMap = new Map()
  const categoryIds = new Set()
  const subcategoryMap = new Map()
  if (!categories.length) errors.push('categories.json: 至少需要一个一级领域')
  for (const category of categories) {
    const label = `categories/${category?.id || '?'}`
    if (!isPlainObject(category)) { errors.push(`${label}: 分类必须是对象`); continue }
    if (!/^[a-z][a-z0-9-]*$/.test(category.id || '')) push(label, 'id 必须匹配 [a-z][a-z0-9-]*')
    if (categoryIds.has(category.id)) push(label, '一级分类 id 重复')
    categoryIds.add(category.id)
    if (codePointLength(category.label || '') < 1 || codePointLength(category.label || '') > 32) push(label, 'label 长度必须为 1–32')
    if (!nonEmptyString(category.icon)) push(label, 'icon 不能为空')
    if (category.hue !== undefined && (!Number.isInteger(category.hue) || category.hue < 0 || category.hue > 360)) push(label, 'hue 必须为 0–360 的整数')
    if (codePointLength(category.summary || '') < 1 || codePointLength(category.summary || '') > 160) push(label, 'summary 长度必须为 1–160')
    if (!Number.isInteger(category.order) || category.order < 0) push(label, 'order 必须为非负整数')
    if (!Array.isArray(category.children)) { push(label, 'children 必须为数组'); continue }
    const childIds = new Set()
    for (const child of category.children) {
      const childLabel = `${label}/${child?.id || '?'}`
      if (!isPlainObject(child)) { errors.push(`${childLabel}: 子分类必须是对象`); continue }
      if (!/^[a-z][a-z0-9-]*$/.test(child.id || '')) push(childLabel, '子分类 id 必须匹配 [a-z][a-z0-9-]*')
      if (childIds.has(child.id)) push(childLabel, '同一父分类下子分类 id 重复')
      childIds.add(child.id)
      if (codePointLength(child.label || '') < 1 || codePointLength(child.label || '') > 32) push(childLabel, 'label 长度必须为 1–32')
      if (!Number.isInteger(child.order) || child.order < 0) push(childLabel, 'order 必须为非负整数')
      if (codePointLength(child.summary || '') < 1 || codePointLength(child.summary || '') > 160) push(childLabel, 'summary 长度必须为 1–160')
      subcategoryMap.set(`${category.id}/${child.id}`, child)
    }
    categoryMap.set(category.id, category)
  }

  // ---------- 标签 ----------
  const tags = Array.isArray(content.tags) ? content.tags : []
  const tagMap = new Map()
  for (const tag of tags) {
    const label = `tags/${tag?.id || '?'}`
    if (!isPlainObject(tag)) { errors.push(`${label}: 标签必须是对象`); continue }
    if (!/^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(tag.id || '')) push(label, 'id 必须为 ASCII kebab-case')
    if (tagMap.has(tag.id)) push(label, '标签 id 重复')
    if (!nonEmptyString(tag.label)) push(label, 'label 不能为空')
    if (!TAG_KINDS.has(tag.kind)) push(label, 'kind 非法')
    if (tag.aliases !== undefined) {
      if (!Array.isArray(tag.aliases) || tag.aliases.some(alias => !nonEmptyString(alias))) push(label, 'aliases 必须为非空字符串数组')
      else if (new Set(tag.aliases.map(normalizeText)).size !== tag.aliases.length) push(label, 'aliases 归一化后存在重复')
    }
    tagMap.set(tag.id, tag)
  }

  // ---------- 词典 ----------
  for (const key of ['synonyms', 'abbreviations', 'pinyin']) {
    const map = content.synonyms?.[key]
    if (!isPlainObject(map)) { errors.push(`synonyms.json: ${key} 必须为对象`); continue }
    for (const [term, values] of Object.entries(map)) {
      if (!nonEmptyString(term)) errors.push(`synonyms.json/${key}: 键不能为空`)
      if (!stringArray(values, { min: 1 })) errors.push(`synonyms.json/${key}/${term}: 扩展词必须为非空数组`)
    }
  }
  if (!stringArray(content.terms?.terms, { min: 1 })) errors.push('terms.json: terms 必须为非空字符串数组')
  if (!stringArray(content.terms?.stopwords, { min: 1 })) errors.push('terms.json: stopwords 必须为非空字符串数组')
  const retired = new Set()
  for (const slug of content.retiredSlugs || []) {
    if (!isSafeSlug(slug)) errors.push(`retired-slugs.json: 非法 slug ${slug}`)
    if (retired.has(slug)) errors.push(`retired-slugs.json: slug 重复 ${slug}`)
    retired.add(slug)
  }

  // ---------- 模板条目 ----------
  const seenSlugs = new Set()
  const seenTitles = new Map()
  const seenBodies = new Map()
  const aliasOwners = new Map()
  const similaritySets = []
  const stats = { total: content.items.length, published: 0, byCategory: {}, byStatus: {}, byVerification: {} }

  for (const item of content.items) {
    const meta = item.meta
    const label = `items/${item.dirCategory}/${item.dirSlug}`
    if (!meta || !isPlainObject(meta)) { push(label, 'meta.json 缺失或不是合法 JSON 对象'); continue }
    if (item.body === null) push(label, 'prompt.md 缺失')
    const slug = meta.slug || item.dirSlug
    const itemLabel = `items/${item.dirCategory}/${item.dirSlug}`

    for (const key of REQUIRED_META_KEYS) {
      if (!(key in meta)) push(itemLabel, `缺少必填字段 ${key}`)
    }
    if (meta.schemaVersion !== 1) push(itemLabel, 'schemaVersion 必须为 1（不支持其他版本）')
    if (!isSafeSlug(meta.slug)) push(itemLabel, 'slug 必须为 1–80 位 kebab-case')
    if (meta.slug !== item.dirSlug) push(itemLabel, `slug 与目录名不一致（${meta.slug} ≠ ${item.dirSlug}）`)
    if (meta.category !== item.dirCategory) push(itemLabel, `category 与目录名不一致（${meta.category} ≠ ${item.dirCategory}）`)
    if (seenSlugs.has(slug)) push(itemLabel, `slug 重复：${slug}`)
    seenSlugs.add(slug)
    if (retired.has(slug)) push(itemLabel, `slug 已在 retired-slugs.json 中，不得复用：${slug}`)
    if (!categoryMap.has(meta.category)) push(itemLabel, `category 不存在：${meta.category}`)
    else if (!subcategoryMap.has(`${meta.category}/${meta.subcategory}`)) push(itemLabel, `subcategory 不属于所选 category：${meta.category}/${meta.subcategory}`)

    if (!nonEmptyString(meta.title) || codePointLength(meta.title) < 2 || codePointLength(meta.title) > 80) push(itemLabel, 'title 长度必须为 2–80')
    else {
      const normalized = normalizeTitle(meta.title)
      if (seenTitles.has(normalized)) push(itemLabel, `归一化标题与 ${seenTitles.get(normalized)} 重复`)
      else seenTitles.set(normalized, itemLabel)
    }
    if (meta.titleEn !== undefined && (!nonEmptyString(meta.titleEn) || codePointLength(meta.titleEn) > 120)) push(itemLabel, 'titleEn 必须为 1–120 字符')
    if (!nonEmptyString(meta.description) || codePointLength(meta.description) < 10 || codePointLength(meta.description) > 220) push(itemLabel, 'description 长度必须为 10–220')
    if (!['prompt', 'template'].includes(meta.type)) push(itemLabel, 'type 必须为 prompt 或 template')
    if (!LANGUAGES.has(meta.language)) push(itemLabel, 'language 非法')

    // 标签
    const tagList = Array.isArray(meta.tags) ? meta.tags : []
    if (tagList.length < 1 || tagList.length > 12) push(itemLabel, 'tags 数量必须为 1–12')
    if (new Set(tagList).size !== tagList.length) push(itemLabel, 'tags 存在重复')
    for (const tagId of tagList) if (!tagMap.has(tagId)) push(itemLabel, `tag 未登记：${tagId}`)
    const techList = Array.isArray(meta.tech) ? meta.tech : []
    if (techList.length > 12) push(itemLabel, 'tech 数量不能超过 12')
    if (new Set(techList).size !== techList.length) push(itemLabel, 'tech 存在重复')
    for (const techId of techList) {
      if (!tagList.includes(techId)) push(itemLabel, `tech 必须是 tags 的子集：${techId}`)
      const tag = tagMap.get(techId)
      if (tag && tag.kind !== 'technology') push(itemLabel, `tech 只能引用 technology 标签：${techId}`)
    }

    // 别名 / 任务 / 问题 / 环境
    const aliases = Array.isArray(meta.aliases) ? meta.aliases : []
    if (aliases.length < 2 || aliases.length > 20) push(itemLabel, 'aliases 数量必须为 2–20')
    if (aliases.some(alias => !nonEmptyString(alias))) push(itemLabel, 'aliases 存在空值')
    else if (new Set(aliases.map(normalizeText)).size !== aliases.length) push(itemLabel, 'aliases 归一化后存在重复')
    for (const alias of aliases) {
      if (!nonEmptyString(alias)) continue
      const key = normalizeText(alias)
      if (key.length < 2) push(itemLabel, `alias 过短：${alias}`)
      if (aliasOwners.has(key) && aliasOwners.get(key) !== slug) warnings.push(`${itemLabel}: 别名“${alias}”与 ${aliasOwners.get(key)} 重叠，需人工复核`)
      else aliasOwners.set(key, slug)
    }
    if (!stringArray(meta.tasks, { min: 1, max: 8 })) push(itemLabel, 'tasks 必须为 1–8 条非空短语')
    if (!stringArray(meta.problems, { min: 1, max: 8 })) push(itemLabel, 'problems 必须为 1–8 条非空表达')
    const environments = Array.isArray(meta.environment) ? meta.environment : []
    if (environments.length < 1) push(itemLabel, 'environment 至少声明一个使用环境')
    if (new Set(environments).size !== environments.length) push(itemLabel, 'environment 存在重复')
    for (const env of environments) if (!ENV_IDS.has(env)) push(itemLabel, `environment 非法：${env}`)
    if (meta.models !== undefined && !stringArray(meta.models)) push(itemLabel, 'models 必须为非空字符串数组')
    if (meta.prerequisites !== undefined && !stringArray(meta.prerequisites)) push(itemLabel, 'prerequisites 必须为字符串数组')
    if (!stringArray(meta.usage, { min: 1 })) push(itemLabel, 'usage 至少一条使用说明')

    // 变量
    const variables = Array.isArray(meta.variables) ? meta.variables : null
    if (!variables) push(itemLabel, 'variables 必须为数组')
    const variableKeys = new Set()
    const variableMap = new Map()
    if (variables) {
      if (meta.type === 'template' && variables.length < 1) push(itemLabel, 'template 类型至少需要一个变量')
      if (meta.type === 'prompt' && variables.length !== 0) push(itemLabel, 'prompt 类型 variables 必须为空数组')
      for (const variable of variables) {
        if (!isPlainObject(variable)) { push(itemLabel, '变量声明必须是对象'); continue }
        const vLabel = `${itemLabel}#variable/${variable.key || '?'}`
        if (!/^[a-z][a-z0-9_]{0,39}$/.test(variable.key || '')) push(vLabel, 'key 必须匹配 [a-z][a-z0-9_]{0,39}')
        if (variableKeys.has(variable.key)) push(vLabel, '变量 key 重复')
        variableKeys.add(variable.key)
        variableMap.set(variable.key, variable)
        if (!nonEmptyString(variable.label)) push(vLabel, 'label 必填')
        for (const optional of ['description', 'placeholder']) if (variable[optional] !== undefined && typeof variable[optional] !== 'string') push(vLabel, `${optional} 必须为字符串`)
        if (!VARIABLE_TYPES.has(variable.type)) push(vLabel, 'type 必须为 text/textarea/select')
        if (typeof variable.required !== 'boolean') push(vLabel, 'required 必须为布尔值')
        if (variable.default !== null && typeof variable.default !== 'string') push(vLabel, 'default 必须为字符串或 null')
        if (variable.fallback !== null && typeof variable.fallback !== 'string') push(vLabel, 'fallback 必须为字符串或 null')
        if (variable.required === true && variable.fallback !== null) push(vLabel, '必填变量的 fallback 必须为 null')
        if (variable.required === false && typeof variable.fallback !== 'string') push(vLabel, '可选变量必须提供 fallback（可为空字符串）')
        const maxLength = variable.maxLength
        if (!Number.isInteger(maxLength) || maxLength < 1 || maxLength > 20000) push(vLabel, 'maxLength 必须为 1–20000 的整数')
        else if (DEFAULT_MAX[variable.type] && maxLength > DEFAULT_MAX[variable.type]) push(vLabel, `${variable.type} 的 maxLength 不能超过 ${DEFAULT_MAX[variable.type]}`)
        if (typeof variable.default === 'string' && Number.isInteger(maxLength) && codePointLength(variable.default) > maxLength) push(vLabel, 'default 超过 maxLength')
        if (variable.type === 'select') {
          const options = variable.options
          if (!Array.isArray(options) || options.length < 1) push(vLabel, 'select 必须提供非空 options')
          else {
            const values = new Set()
            for (const option of options) {
              if (!isPlainObject(option) || !nonEmptyString(option.value) || !nonEmptyString(option.label)) push(vLabel, 'option 必须包含非空 value 与 label')
              else if (values.has(option.value)) push(vLabel, `option value 重复：${option.value}`)
              else values.add(option.value)
            }
            if (typeof variable.default === 'string' && !values.has(variable.default)) push(vLabel, 'select 的 default 必须是合法 option')
          }
        } else if (Array.isArray(variable.options) && variable.options.length > 0) push(vLabel, '非 select 变量的 options 必须为空数组')
        else if (!Array.isArray(variable.options)) push(vLabel, 'options 必须为数组（非 select 为 []）')
      }
    }

    // 正文
    if (typeof item.body !== 'string' || item.body.trim().length === 0) push(itemLabel, 'prompt.md 正文不能为空')
    else {
      if (codePointLength(item.body) > 30000) push(itemLabel, '正文超过 30,000 code point 硬上限')
      if (hasControlChars(item.body)) push(itemLabel, '正文包含非法控制字符（仅允许 LF 与 TAB）')
      if (item.body.includes('\r')) push(itemLabel, '正文必须使用 LF 换行')
      if (variables) errors.push(...validateTemplateVariables(item.body, variables).map(message => `${itemLabel}: ${message}`))
      const bodyHash = sha256(normalizeBodyForHash(item.body))
      if (seenBodies.has(bodyHash)) push(itemLabel, `归一化正文与 ${seenBodies.get(bodyHash)} 完全重复`)
      else seenBodies.set(bodyHash, itemLabel)
      const parsed = parseTemplate(item.body)
      if (meta.type === 'prompt' && parsed.variableKeys.length > 0) push(itemLabel, 'prompt 类型正文不能包含变量占位符')
    }

    // 示例
    const examples = Array.isArray(meta.examples) ? meta.examples : []
    if (examples.length < 1) push(itemLabel, 'examples 至少需要一个示例')
    const exampleIds = new Set()
    for (const example of examples) {
      if (!isPlainObject(example)) { push(itemLabel, 'example 必须是对象'); continue }
      const eLabel = `${itemLabel}#example/${example.id || '?'}`
      if (!nonEmptyString(example.id)) push(eLabel, 'id 必填')
      else if (exampleIds.has(example.id)) push(eLabel, 'id 重复')
      else exampleIds.add(example.id)
      if (!nonEmptyString(example.title)) push(eLabel, 'title 必填')
      if (!isPlainObject(example.values)) { push(eLabel, 'values 必须为对象'); continue }
      for (const [key, value] of Object.entries(example.values)) {
        if (variables && !variableKeys.has(key)) push(eLabel, `values 包含未知变量 ${key}`)
        if (typeof value !== 'string') push(eLabel, `变量 ${key} 的值必须为字符串`)
      }
      if (variables) {
        for (const variable of variables) {
          const value = example.values[variable.key]
          if (variable.required && (typeof value !== 'string' || value.trim() === '')) push(eLabel, `示例缺少必填变量 ${variable.key} 的值`)
          if (typeof value === 'string' && value.trim() !== '') {
            if (variable.type === 'select' && Array.isArray(variable.options) && !variable.options.some(option => option.value === value)) push(eLabel, `示例中 ${variable.key} 不是合法选项`)
            if (Number.isInteger(variable.maxLength) && codePointLength(value) > variable.maxLength) push(eLabel, `示例中 ${variable.key} 超过 maxLength`)
          }
        }
      }
      for (const optional of ['expectedOutput', 'note']) if (example[optional] !== undefined && typeof example[optional] !== 'string') push(eLabel, `${optional} 必须为字符串`)
    }

    if (!nonEmptyString(meta.outputDescription)) push(itemLabel, 'outputDescription 不能为空')

    // 来源
    const sources = Array.isArray(meta.sources) ? meta.sources : []
    if (sources.length < 1) push(itemLabel, 'sources 至少一项')
    for (const source of sources) {
      const sLabel = `${itemLabel}#source`
      if (!isPlainObject(source)) { push(sLabel, '来源必须是对象'); continue }
      if (!['original', 'adapted', 'reference'].includes(source.type)) { push(sLabel, 'source.type 非法'); continue }
      if (!nonEmptyString(source.title)) push(sLabel, 'title 必填')
      if (source.url !== undefined && !isHttpsUrl(source.url)) push(sLabel, 'url 必须为 HTTPS 地址')
      if (source.type === 'original') {
        if (!nonEmptyString(source.author)) push(sLabel, 'original 来源必须填写作者')
        if (!nonEmptyString(source.license)) push(sLabel, 'original 来源必须填写许可')
      }
      if (source.type === 'adapted') {
        if (!isHttpsUrl(source.url)) push(sLabel, 'adapted 来源必须有可核实的 HTTPS 原始 URL')
        if (!nonEmptyString(source.author)) push(sLabel, 'adapted 来源必须填写原作者')
        if (!nonEmptyString(source.license)) push(sLabel, 'adapted 来源必须填写许可证/授权')
        if (!nonEmptyString(source.changes)) push(sLabel, 'adapted 来源必须说明改编内容')
      }
      if (source.type === 'reference') {
        if (!isHttpsUrl(source.url)) push(sLabel, 'reference 来源必须提供 HTTPS 链接')
      }
    }

    // 关联资源
    const relations = Array.isArray(meta.relations) ? meta.relations : []
    if (!Array.isArray(meta.relations)) push(itemLabel, 'relations 必须为数组')
    for (const relation of relations) {
      const rLabel = `${itemLabel}#relation`
      if (!isPlainObject(relation)) { push(rLabel, 'relation 必须是对象'); continue }
      if (relation.type === 'tutorial') {
        const course = tutorialIndex.get(relation.courseSlug)
        if (!isSafeSlug(relation.courseSlug) || !course) push(rLabel, `关联教程不存在：${relation.courseSlug}`)
        else if (relation.chapterSlug !== undefined && !course.chapters.has(relation.chapterSlug)) push(rLabel, `关联章节不存在：${relation.courseSlug}/${relation.chapterSlug}`)
      } else if (relation.type === 'tool') {
        if (!nonEmptyString(relation.toolName)) push(rLabel, 'tool 关联必须填写 toolName')
        if (!isHttpsUrl(relation.url)) push(rLabel, `tool 关联 URL 必须为 HTTPS：${relation.url}`)
      } else push(rLabel, 'relation.type 必须为 tutorial 或 tool')
    }

    if (!/^\d+\.\d+\.\d+$/.test(meta.version || '')) push(itemLabel, 'version 必须为 SemVer（如 1.0.0）')
    if (!STATUSES.has(meta.status)) push(itemLabel, 'status 非法')

    // 验证状态
    const verification = meta.verification
    if (!isPlainObject(verification)) push(itemLabel, 'verification 必须为对象')
    else {
      if (!VERIFICATIONS.has(verification.status)) push(itemLabel, 'verification.status 非法')
      const records = Array.isArray(verification.records) ? verification.records : []
      if (!Array.isArray(verification.records)) push(itemLabel, 'verification.records 必须为数组')
      for (const record of records) {
        const recLabel = `${itemLabel}#verification/${record?.caseId || '?'}`
        if (!isPlainObject(record)) { push(recLabel, '验证记录必须是对象'); continue }
        if (!nonEmptyString(record.caseId)) push(recLabel, 'caseId 必填')
        if (!isValidDate(record.date)) push(recLabel, 'date 必须为合法 YYYY-MM-DD')
        if (!nonEmptyString(record.environment)) push(recLabel, 'environment 必填')
        if (!['pass', 'fail'].includes(record.result)) push(recLabel, 'result 必须为 pass/fail')
        if (!nonEmptyString(record.evidence)) push(recLabel, 'evidence 必填')
        if (!nonEmptyString(record.limitations)) push(recLabel, 'limitations 必填')
      }
      if (verification.status === 'verified') {
        if (records.length < 1) push(itemLabel, 'verified 状态必须有至少一条真实验证记录')
        if (records.some(record => record.result === 'fail')) push(itemLabel, 'verified 状态不得存在未处理的失败记录')
      }
      if (verification.status === 'failed' && meta.status === 'published') push(itemLabel, 'verification=failed 禁止公开发布')
      if (verification.publicNote !== undefined && typeof verification.publicNote !== 'string') push(itemLabel, 'verification.publicNote 必须为字符串')
    }

    if (typeof meta.featured !== 'boolean') push(itemLabel, 'featured 必须为布尔值')
    if (meta.featured === true) {
      if (!Number.isInteger(meta.featuredOrder) || meta.featuredOrder < 0) push(itemLabel, '精选资源 featuredOrder 必须为非负整数')
    } else if (meta.featured === false && meta.featuredOrder !== null) push(itemLabel, '非精选资源 featuredOrder 必须为 null')
    if (meta.featuredOrder !== null && meta.featuredOrder !== undefined && (!Number.isInteger(meta.featuredOrder) || meta.featuredOrder < 0)) push(itemLabel, 'featuredOrder 必须为非负整数或 null')

    // 日期
    if (!isValidDate(meta.createdAt)) push(itemLabel, 'createdAt 必须为合法 YYYY-MM-DD')
    if (!isValidDate(meta.updatedAt)) push(itemLabel, 'updatedAt 必须为合法 YYYY-MM-DD')
    if (meta.publishedAt !== null && !isValidDate(meta.publishedAt)) push(itemLabel, 'publishedAt 必须为合法 YYYY-MM-DD 或 null')
    if (isValidDate(meta.createdAt) && isValidDate(meta.updatedAt) && meta.updatedAt < meta.createdAt) push(itemLabel, 'updatedAt 不得早于 createdAt')
    if (meta.status === 'published' && !isValidDate(meta.publishedAt)) push(itemLabel, 'published 状态必须填写 publishedAt')
    if (isValidDate(meta.publishedAt)) {
      if (isValidDate(meta.createdAt) && meta.publishedAt < meta.createdAt) push(itemLabel, 'publishedAt 不得早于 createdAt')
      if (isValidDate(meta.updatedAt) && meta.updatedAt < meta.publishedAt) push(itemLabel, 'updatedAt 不得早于 publishedAt')
    }

    // 安全：控制字符与疑似密钥
    for (const text of collectStrings({ ...meta, verification: undefined, sources: undefined })) {
      if (hasControlChars(text)) push(itemLabel, '元数据包含非法控制字符')
    }
    const secretPattern = /(sk-[A-Za-z0-9]{16,}|-----BEGIN [A-Z ]*PRIVATE KEY-----|AKIA[0-9A-Z]{16})/
    const allText = collectStrings(meta).join('\n') + '\n' + (item.body || '')
    if (secretPattern.test(allText)) push(itemLabel, '疑似包含密钥或私钥内容，禁止公开')

    // 统计
    stats.byStatus[meta.status] = (stats.byStatus[meta.status] || 0) + 1
    const vStatus = verification?.status || 'unknown'
    stats.byVerification[vStatus] = (stats.byVerification[vStatus] || 0) + 1
    if (meta.status === 'published') {
      stats.published += 1
      stats.byCategory[meta.category] = (stats.byCategory[meta.category] || 0) + 1
    }

    if (meta.status === 'published' && !content.verification?.has(meta.slug)) warnings.push(`${itemLabel}: 缺少 verification/${meta.slug}.json 内部验证记录`)
    similaritySets.push({ label: itemLabel, slug, tokens: tokenSetForSimilarity(`${meta.title} ${(meta.aliases || []).join(' ')} ${meta.description}`) })
  }

  // 词项相似度复核告警（Jaccard >= 0.8）
  for (let i = 0; i < similaritySets.length; i++) {
    for (let j = i + 1; j < similaritySets.length; j++) {
      const score = jaccard(similaritySets[i].tokens, similaritySets[j].tokens)
      if (score >= 0.8) warnings.push(`${similaritySets[i].label} 与 ${similaritySets[j].label} 词项 Jaccard=${score.toFixed(2)} ≥ 0.8，需人工复核`)
    }
  }

  if (stats.published === 0) warnings.push('当前没有 published 模板，公开目录将为空')
  return { errors, warnings, stats }
}

export { FIELD_GROUPS, SLUG_KEYS }
