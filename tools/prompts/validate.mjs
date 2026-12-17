#!/usr/bin/env node
/**
 * 内容校验入口：node tools/prompts/validate.mjs
 * 校验分类、标签、词典、模板元数据、正文占位符、来源许可、关联教程与去重规则。
 */
import { loadContent, loadTutorialIndex } from './lib/load-content.mjs'
import { validateContent } from './lib/validate-core.mjs'

const content = loadContent()
const tutorialIndex = loadTutorialIndex()
const { errors, warnings, stats } = validateContent(content, tutorialIndex)

for (const warning of warnings) console.warn(`WARNING: ${warning}`)
if (errors.length) {
  for (const error of errors) console.error(`ERROR: ${error}`)
  console.error(`\n校验失败：${errors.length} 个错误，${warnings.length} 个警告。`)
  process.exit(1)
}
console.log(`校验通过：共 ${stats.total} 条模板，已发布 ${stats.published} 条，待验证 ${stats.byVerification.pending || 0} 条，已验证 ${stats.byVerification.verified || 0} 条，失败 ${stats.byVerification.failed || 0} 条；警告 ${warnings.length} 条。`)
console.log('分类分布：' + Object.entries(stats.byCategory).map(([id, count]) => `${id}=${count}`).join(', '))
