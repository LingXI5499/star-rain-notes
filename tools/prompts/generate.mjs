#!/usr/bin/env node
/**
 * 投影生成入口：node tools/prompts/generate.mjs
 * 先校验内容；通过后生成主应用与静态站两套自包含投影（目录、索引、详情、引擎副本）。
 */
import { loadContent, loadTutorialIndex } from './lib/load-content.mjs'
import { validateContent } from './lib/validate-core.mjs'
import { buildArtifacts, writeArtifacts } from './lib/build.mjs'

const content = loadContent()
const tutorialIndex = loadTutorialIndex()
const { errors, warnings } = validateContent(content, tutorialIndex)
if (errors.length) {
  for (const error of errors) console.error(`ERROR: ${error}`)
  console.error(`\n校验失败（${errors.length} 个错误），已停止生成。`)
  process.exit(1)
}
for (const warning of warnings) console.warn(`WARNING: ${warning}`)

const artifacts = buildArtifacts(content, tutorialIndex)
writeArtifacts(artifacts)
const { manifest } = artifacts
console.log(`生成完成：published=${manifest.publishedCount}，contentDigest=${manifest.contentDigest.slice(0, 12)}…，engineVersion=${manifest.engineVersion}`)
console.log(`- 主应用投影：frontend/src/modules/prompts/generated/（${artifacts.files.frontend.size} 个文件）`)
console.log(`- 静态站内容：star-rain-notes-site/src/content-data/prompts/（${artifacts.files.siteContent.size} 个文件）`)
console.log(`- 静态站引擎：star-rain-notes-site/src/utils/prompts/engine/（${artifacts.files.siteEngine.size} 个文件）`)
