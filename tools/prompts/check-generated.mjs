#!/usr/bin/env node
/**
 * 一致性检查入口：node tools/prompts/check-generated.mjs
 * 校验两端投影与唯一内容源完全一致（字节级），且没有多余或缺失文件。
 */
import { loadContent, loadTutorialIndex } from './lib/load-content.mjs'
import { validateContent } from './lib/validate-core.mjs'
import { buildArtifacts, checkArtifacts } from './lib/build.mjs'

const content = loadContent()
const tutorialIndex = loadTutorialIndex()
const { errors } = validateContent(content, tutorialIndex)
if (errors.length) {
  for (const error of errors) console.error(`ERROR: ${error}`)
  console.error(`\n内容校验失败（${errors.length} 个错误）。`)
  process.exit(1)
}
const artifacts = buildArtifacts(content, tutorialIndex)
const differences = checkArtifacts(artifacts)
if (differences.length) {
  for (const difference of differences) console.error(`DIFF: ${difference}`)
  console.error(`\n投影不一致（${differences.length} 处），请运行 node tools/prompts/generate.mjs 重新生成。`)
  process.exit(1)
}
console.log(`一致性通过：两端投影与内容源一致，contentDigest=${artifacts.manifest.contentDigest.slice(0, 12)}…，published=${artifacts.manifest.publishedCount}。`)
