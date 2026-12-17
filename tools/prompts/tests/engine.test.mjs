import test from 'node:test'
import assert from 'node:assert/strict'
import {
  applyExample, buildDictionary, buildSearchQuery, codePointLength, expandToken, getInitialValues,
  isSafeSlug, normalizeQuery, normalizeSearchState, normalizeText, parseTemplate, renderPrompt,
  resolveRelation, searchPrompts, searchStateKey, suggestPrompts, tokenizeText, truncateCodePoints,
  validateTemplateVariables, validateValues,
} from '../engine/index.mjs'
import { loadContent, loadTutorialIndex } from '../lib/load-content.mjs'
import { buildArtifacts } from '../lib/build.mjs'

const content = loadContent()
const artifacts = buildArtifacts(content, loadTutorialIndex())
const { index, catalog } = artifacts

test('文本归一化保留关键技术符号并按 code point 计数', () => {
  assert.equal(normalizeText('  ＡＩ  Coding\tC++  '), 'ai coding c++')
  assert.equal(normalizeText('Node.js / .NET / C#'), 'node.js / .net / c#')
  assert.equal(codePointLength('a😀中'), 3)
  assert.equal(truncateCodePoints('a😀中', 2), 'a😀')
  assert.equal(isSafeSlug('sql-optimization'), true)
  assert.equal(isSafeSlug('../etc'), false)
})

test('分词：中英混输、特殊符号与 Java/JavaScript 隔离', () => {
  const dict = index.dictionary
  const terms = (text) => tokenizeText(text, dict).map(token => token.term).filter(t => !dict.stopwords.includes(t))
  const mixed = terms('Java代码哪里有问题')
  assert.equal(mixed[0], 'java')
  assert.ok(mixed.includes('代码哪里有问题'), '同义词短语作为最长匹配术语保留，避免被切碎')
  assert.ok(normalizeQuery('Java代码哪里有问题', dict).coreTokens.some(token => token.expansions.includes('代码审查')))
  const js = normalizeQuery('JavaScript', dict).coreTokens.map(t => t.term)
  assert.deepEqual(js, ['javascript'])
  assert.equal(js.includes('java'), false)
  assert.deepEqual(normalizeQuery('C++', dict).coreTokens.map(t => t.term), ['c++'])
  assert.deepEqual(normalizeQuery('C#', dict).coreTokens.map(t => t.term), ['c#'])
  assert.deepEqual(normalizeQuery('.NET', dict).coreTokens.map(t => t.term), ['.net'])
  assert.deepEqual(normalizeQuery('SQL调优', dict).coreTokens.map(t => t.term), ['sql调优'])
})

test('查询预处理：停用词、单跳同义扩展、拼音、截断与短语回退', () => {
  const dict = index.dictionary
  const slow = normalizeQuery('慢查询', dict)
  assert.deepEqual(slow.coreTokens.map(t => t.term), ['慢查询'])
  assert.ok(slow.coreTokens[0].expansions.includes('sql优化'))
  assert.equal(expandToken('sql优化', dict).includes('慢查询'), false, '同义词只做单跳扩展，不递归膨胀')
  const pinyin = normalizeQuery('suanfa', dict)
  assert.deepEqual(pinyin.coreTokens[0].expansions, ['算法'])
  const long = '测'.repeat(130)
  const truncated = normalizeQuery(long, dict)
  assert.equal(truncated.truncated, true)
  assert.equal(codePointLength(truncated.normalized), 100)
  const many = normalizeQuery(Array.from({ length: 30 }, (_, i) => `词${String.fromCharCode(0x4e00 + i)}`).join(' '), dict)
  assert.ok(many.coreTokens.length <= 20)
  const fallback = normalizeQuery('的 了 是', dict)
  assert.equal(fallback.phraseFallback, true)
  assert.equal(fallback.coreTokens[0].term, '的 了 是')
})

test('占位符解析：变量、转义字面量与错误形态', () => {
  const parsed = parseTemplate('A {{name}} B \\{{name}} C {{age}}')
  assert.deepEqual(parsed.variableKeys, ['name', 'age'])
  assert.deepEqual(parsed.errors, [])
  assert.equal(parsed.tokens.filter(token => token.kind === 'escaped').length, 1)
  assert.equal(parsed.tokens.find(token => token.kind === 'escaped').text, '{{name}}')
  assert.ok(parseTemplate('坏 {{Name}} 占位').errors.length > 0)
  assert.ok(parseTemplate('缺少结束 {{name').errors.length > 0)
  assert.ok(parseTemplate('{{}}').errors.length > 0)
  const variables = [{ key: 'name' }]
  assert.deepEqual(validateTemplateVariables('hi {{name}} \\{{literal}}', variables), [])
  assert.ok(validateTemplateVariables('hi {{unknown}}', variables).some(message => message.includes('未声明')))
  assert.ok(validateTemplateVariables('no placeholder', variables).some(message => message.includes('没有对应占位符')))
})

test('变量校验与渲染：必填、fallback、特殊字符原样保留、长度与枚举', () => {
  const variables = [
    { key: 'database', label: '数据库类型', type: 'select', required: true, default: 'MySQL', fallback: null, maxLength: 100, options: [{ value: 'MySQL', label: 'MySQL' }, { value: 'PostgreSQL', label: 'PostgreSQL' }] },
    { key: 'sql', label: '原始 SQL', type: 'textarea', required: true, default: null, fallback: null, maxLength: 10000, options: [] },
    { key: 'schema', label: '表结构', type: 'textarea', required: false, default: null, fallback: '未提供，请说明缺少的证据与获取方式。', maxLength: 10000, options: [] },
  ]
  const body = '库：{{database}}\nSQL：\n{{sql}}\n结构：{{schema}}\n字面量：\\{{database}}'

  const empty = renderPrompt(body, variables, { database: 'MySQL', sql: '   ', schema: '' })
  assert.equal(empty.canCopy, false)
  assert.equal(empty.renderedText, null)
  assert.ok(empty.errors.some(error => error.key === 'sql' && error.code === 'REQUIRED'))
  assert.ok(empty.preview.includes('【待填写：原始 SQL】'))

  const tricky = 'SELECT "$& $1 \\\\ {{database}} <script>alert(1)</script> 😀\n  FROM t'
  const ok = renderPrompt(body, variables, { database: 'PostgreSQL', sql: tricky, schema: '' })
  assert.equal(ok.canCopy, true)
  assert.equal(ok.renderedText, `库：PostgreSQL\nSQL：\n${tricky}\n结构：未提供，请说明缺少的证据与获取方式。\n字面量：{{database}}`)
  assert.equal(ok.renderedText.includes('<script>'), true, '用户输入只作为纯文本保留，不执行也不递归替换')
  assert.equal(ok.renderedText.includes('{{database}}'), true)

  const invalidOption = renderPrompt(body, variables, { database: 'SQLite', sql: 'select 1', schema: '' })
  assert.equal(invalidOption.canCopy, false)
  assert.ok(invalidOption.errors.some(error => error.code === 'INVALID_OPTION'))

  const tooLong = renderPrompt(body, variables, { database: 'MySQL', sql: 'x'.repeat(10001), schema: '' })
  assert.ok(tooLong.errors.some(error => error.code === 'TOO_LONG'))

  const emoji = renderPrompt(body, variables, { database: 'MySQL', sql: '😀'.repeat(10000), schema: '' })
  assert.equal(emoji.errors.some(error => error.code === 'TOO_LONG'), false, '长度按 Unicode code point 计算')

  const huge = renderPrompt(body, variables, { database: 'MySQL', sql: 'a'.repeat(60000), schema: '' })
  assert.equal(huge.errorCode, 'OUTPUT_TOO_LONG')
  assert.equal(huge.canCopy, false)

  assert.equal(renderPrompt('纯文本 {{unknown}}', [], {}).errorCode, 'INVALID_TEMPLATE')
  assert.deepEqual(validateValues(variables, { database: 'MySQL', sql: 'select 1' }), [])
  const initial = getInitialValues(variables)
  assert.deepEqual(initial, { database: 'MySQL', sql: '', schema: '' })
  const applied = applyExample(variables, { values: { database: 'PostgreSQL', sql: 'select 2' } })
  assert.equal(applied.database, 'PostgreSQL')
  assert.equal(applied.schema, '')
  assert.equal(renderPrompt('固定正文', [], {}).renderedText, '固定正文')
})

test('渲染不读取原型链属性', () => {
  const variables = [{ key: 'name', label: '名称', type: 'text', required: true, default: null, fallback: null, maxLength: 300, options: [] }]
  const result = renderPrompt('{{name}}', variables, {})
  assert.equal(result.canCopy, false)
  assert.ok(result.errors.some(error => error.code === 'REQUIRED'))
})

test('URL 状态归一化与规范化 query', () => {
  const state = normalizeSearchState({ q: ['SQL 调优', 'ignored'], category: 'software', subcategory: 'database', tag: 'bad-tag', tech: 'sql', environment: 'coding-agent', sort: 'bad', page: '-3' }, catalog)
  assert.deepEqual(state, { q: 'SQL 调优', category: 'software', subcategory: 'database', tag: '', tech: 'sql', environment: 'coding-agent', sort: 'relevance', page: 1 })
  const noQuery = normalizeSearchState({ category: 'ai', subcategory: 'database', sort: 'relevance' }, catalog)
  assert.equal(noQuery.subcategory, '', '不属于该领域的二级分类被清除')
  assert.equal(noQuery.sort, 'featured', '空查询的 relevance 转为 featured')
  const invalidCategory = normalizeSearchState({ category: 'unknown', subcategory: 'database' }, catalog)
  assert.equal(invalidCategory.category, 'all')
  assert.equal(invalidCategory.subcategory, '')
  const query = buildSearchQuery({ q: 'SQL', category: 'software', subcategory: 'database', tag: '', tech: '', environment: '', sort: 'relevance', page: 1 })
  assert.deepEqual(query, { q: 'SQL', category: 'software', subcategory: 'database' })
  assert.equal(searchStateKey({ q: '', category: 'all', sort: 'featured', page: 1 }), '')
  assert.equal(normalizeSearchState({ page: '2.5' }, catalog).page, 1)
})

test('关联资源解析：主应用无尾斜杠，静态站保留尾斜杠，拒绝非法链接', () => {
  assert.deepEqual(resolveRelation({ type: 'tutorial', courseSlug: 'mysql', chapterSlug: 'ch-02' }, 'main'), { ok: true, href: '/tutorials/mysql/ch-02', external: false, type: 'tutorial' })
  assert.deepEqual(resolveRelation({ type: 'tutorial', courseSlug: 'mysql' }, 'static'), { ok: true, href: '/tutorials/mysql/', external: false, type: 'tutorial' })
  assert.equal(resolveRelation({ type: 'tutorial', courseSlug: '../secret' }, 'main').ok, false)
  assert.equal(resolveRelation({ type: 'tool', toolName: 'X', url: 'http://insecure.test' }, 'main').ok, false)
  assert.equal(resolveRelation({ type: 'tool', toolName: 'Git', url: 'https://git-scm.com/doc' }, 'main').href, 'https://git-scm.com/doc')
})

test('检索基准：文档 3.7.6 示例查询全部符合预期', () => {
  const run = (query, extra = {}) => searchPrompts(index, normalizeSearchState({ q: query, ...extra }, catalog))
  const top = (query, extra) => run(query, extra).items.map(item => item.slug)
  assert.equal(top('SQL 性能优化分析')[0], 'sql-optimization')
  for (const query of ['数据库调优', '慢查询', '数据库查询太慢怎么办']) assert.ok(top(query).slice(0, 5).includes('sql-optimization'), query)
  assert.ok(top('MySQ').slice(0, 5).some(slug => ['sql-optimization', 'er-database-design', 'detailed-business-design'].includes(slug)))
  assert.equal(top('Java代码哪里有问题')[0], 'java-code-review')
  const js = top('JavaScript')
  assert.ok(js.length > 0)
  assert.equal(js.includes('java-code-review'), false, 'JavaScript 不因 Java 混淆')
  assert.ok(top('C++').includes('algorithm-coach'))
  assert.ok(top('suanfa').slice(0, 5).includes('algorithm-coach'))
  assert.ok(top('RAG 召回率低').slice(0, 5).includes('rag-retrieval-optimization'))
  assert.equal(top('接口联调测试')[0], 'api-integration-test')
  assert.equal(top('AI Coding')[0], 'ai-coding-task')
  assert.deepEqual(top('不存在的随机串'), [])
  assert.deepEqual(top('zzzzqqqq'), [])
  assert.deepEqual(top('SQL', { category: 'ai' }), [], '筛选是强约束，不跨分类凑结果')
  assert.equal(top('SQL', { category: 'software', subcategory: 'database' })[0], 'sql-optimization')
})

test('检索结果：匹配原因、分页、排序与建议', () => {
  const empty = searchPrompts(index, normalizeSearchState({}, catalog))
  assert.equal(empty.total, 30)
  assert.equal(empty.pageSize, 24)
  assert.equal(empty.pageCount, 2)
  assert.equal(empty.items.length, 24)
  assert.equal(empty.state.sort, 'featured')
  assert.deepEqual(empty.items.slice(0, 6).map(item => item.slug), ['requirement-analysis', 'page-prototype', 'er-database-design', 'sql-optimization', 'java-code-review', 'ai-coding-task'])
  const page2 = searchPrompts(index, normalizeSearchState({ page: '2' }, catalog))
  assert.equal(page2.items.length, 6)
  assert.equal(new Set([...empty.items, ...page2.items].map(item => item.slug)).size, 30)
  const overflow = searchPrompts(index, normalizeSearchState({ page: '99' }, catalog))
  assert.equal(overflow.page, 2)
  const zero = searchPrompts(index, normalizeSearchState({ q: 'zzzzqqqq', page: '5' }, catalog))
  assert.equal(zero.total, 0)
  assert.equal(zero.page, 1)
  assert.equal(zero.pageCount, 0)

  const filtered = searchPrompts(index, normalizeSearchState({ category: 'ai', tech: 'rag', environment: 'general-chat', sort: 'latest' }, catalog))
  assert.ok(filtered.total >= 1)
  assert.equal(filtered.items.every(item => ['rag-retrieval-optimization', 'context-engineering', 'agent-design', 'model-evaluation'].includes(item.slug)), true)
  const hit = searchPrompts(index, normalizeSearchState({ q: '慢查询' }, catalog)).items[0]
  assert.ok(hit.matchedFields.includes('aliases') && hit.matchedFields.includes('tasks'))

  const suggestions = suggestPrompts(index, 'sql', {}, 3)
  assert.ok(suggestions.length > 0 && suggestions.length <= 3)
  assert.equal(suggestions[0].slug, 'sql-optimization')
  assert.ok(suggestions[0].matchedLabels.length > 0)
  assert.deepEqual(suggestPrompts(index, '   ', {}), [])
})

test('词典构建：排序与去重', () => {
  const dict = buildDictionary({ terms: ['SQL', 'sql优化', 'sql'], stopwords: ['的', '的'], synonyms: { '慢查询': ['SQL优化', 'sql优化'] } })
  assert.equal(dict.terms[0], 'sql优化')
  assert.equal(dict.terms.filter(term => term === 'sql').length, 1)
  assert.deepEqual(dict.synonyms['慢查询'], ['sql优化'])
})
