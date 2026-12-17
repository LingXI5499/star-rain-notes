<script setup>
/**
 * PromptDetailPage：模板详情（UI-02）。
 * 展示介绍、使用说明、变量表单、实时预览、原始/生成复制、Markdown 下载与关联资源。
 * 变量输入仅保存在内存；404/加载失败/版本不一致给出明确状态与返回入口。
 */
import { computed, onBeforeUnmount, ref, watch } from 'vue'
import { RouterLink, useRoute } from 'vue-router'
import { useViewMode } from '../../../shared/viewMode'
import { PromptDataError, loadPromptDetail } from '../lib/promptRepository'
import { readReturnPath } from '../lib/returnPath'
import { copyText, downloadMarkdown } from '../lib/browserActions'
import { usePromptRender } from '../composables/usePromptRender'
import PromptVariableForm from '../components/PromptVariableForm.vue'
import PromptPreview from '../components/PromptPreview.vue'
import PromptRelatedResources from '../components/PromptRelatedResources.vue'

const route = useRoute()
const { contentPath } = useViewMode()
const slug = computed(() => String(route.params.slug || ''))
const detail = ref(null)
const loading = ref(true)
const error = ref(null)
let generation = 0

const { values, result, errorsByKey, setValue, fillExample, clear } = usePromptRender(detail)
const previewRef = ref(null)
const status = ref({ raw: '', rendered: '', download: '' })
const timers = {}

const backTo = computed(() => readReturnPath(contentPath('/prompts')))
const isTemplate = computed(() => detail.value?.type === 'template' && detail.value.variables.length > 0)
const typeLabel = computed(() => (detail.value?.type === 'template' ? '可编辑模板' : '原始提示词'))
const verificationLabel = computed(() => (detail.value?.verification?.status === 'verified' ? '已验证' : '待验证'))
const disabledReason = computed(() => {
  if (!result.value) return '模板尚未加载完成'
  if (result.value.errorCode === 'OUTPUT_TOO_LONG') return '生成结果超过长度上限，请缩短输入'
  if (!result.value.canCopy) return '请先修正上方标出的字段问题'
  return ''
})

async function load() {
  const current = ++generation
  loading.value = true
  error.value = null
  detail.value = null
  resetStatus()
  try {
    const data = await loadPromptDetail(slug.value)
    if (current !== generation) return
    detail.value = data
  } catch (failure) {
    if (current !== generation) return
    error.value = failure instanceof PromptDataError
      ? { code: failure.code, message: failure.message }
      : { code: 'LOAD_FAILED', message: '模板内容加载失败，请重试' }
  } finally {
    if (current === generation) loading.value = false
  }
}

function announce(key, message, resetAfter = 2800) {
  status.value[key] = message
  clearTimeout(timers[key])
  if (resetAfter) timers[key] = setTimeout(() => { status.value[key] = '' }, resetAfter)
}
function resetStatus() {
  status.value = { raw: '', rendered: '', download: '' }
  for (const key of Object.keys(timers)) clearTimeout(timers[key])
}

async function onCopyRaw() {
  if (!detail.value) return
  const res = await copyText(detail.value.body)
  if (res.ok) announce('raw', '已复制原始模板')
  else {
    announce('raw', res.message, 0)
    previewRef.value?.selectText?.()
  }
}
async function onCopyRendered() {
  if (!result.value?.canCopy || !result.value.renderedText) return
  const res = await copyText(result.value.renderedText)
  if (res.ok) announce('rendered', '已复制生成提示词')
  else {
    announce('rendered', res.message, 0)
    previewRef.value?.selectText?.()
  }
}
function onDownloadRaw() {
  if (!detail.value) return
  const res = downloadMarkdown(detail.value.slug, detail.value.body, 'raw')
  announce('download', res.ok ? `已发起下载：${res.filename}` : res.message, res.ok ? 3000 : 0)
}
function onDownloadRendered() {
  if (!detail.value || !result.value?.canCopy || !result.value.renderedText) return
  const res = downloadMarkdown(detail.value.slug, result.value.renderedText, 'rendered')
  announce('download', res.ok ? `已发起下载：${res.filename}` : res.message, res.ok ? 3000 : 0)
}

function exampleSummary(example) {
  const variables = detail.value?.variables || []
  if (!variables.length) return []
  return variables.map(variable => ({
    key: variable.key,
    label: variable.label,
    value: example.values?.[variable.key] ?? '',
  }))
}

watch(slug, () => { void load() }, { immediate: true })
onBeforeUnmount(() => {
  generation += 1
  for (const key of Object.keys(timers)) clearTimeout(timers[key])
})
</script>

<template>
  <div class="prompt-detail-page">
    <div v-if="loading" class="prompt-detail-state" role="status">
      <h1>正在加载模板…</h1>
      <p>正在读取公开模板内容。</p>
    </div>

    <div v-else-if="error" class="prompt-detail-state is-error" role="alert">
      <p class="prompt-detail-state__eyebrow">PROMPT LIBRARY</p>
      <h1>{{ error.code === 'RESOURCE_NOT_FOUND' ? '模板不存在或尚未发布' : '模板暂时无法加载' }}</h1>
      <p>{{ error.message }}。{{ error.code === 'RESOURCE_NOT_FOUND' ? '它可能已被撤回、改名，或者链接有误。' : '请稍后重试，或返回模板库继续浏览。' }}</p>
      <div class="prompt-detail-state__actions">
        <button v-if="error.code !== 'RESOURCE_NOT_FOUND'" type="button" class="is-primary" @click="load">重试</button>
        <RouterLink :to="backTo" class="prompt-detail-state__link">← 返回模板库</RouterLink>
      </div>
    </div>

    <article v-else-if="detail" class="prompt-detail">
      <div class="prompt-detail__topline">
        <RouterLink :to="backTo" class="prompt-detail__back">← 返回模板库</RouterLink>
        <nav class="prompt-detail__crumbs" aria-label="面包屑">
          <RouterLink :to="contentPath('/prompts')">提示词</RouterLink>
          <span aria-hidden="true">/</span>
          <RouterLink :to="{ path: contentPath('/prompts'), query: { category: detail.category } }">{{ detail.categoryLabel }}</RouterLink>
          <span aria-hidden="true">/</span>
          <RouterLink :to="{ path: contentPath('/prompts'), query: { category: detail.category, subcategory: detail.subcategory } }">{{ detail.subcategoryLabel }}</RouterLink>
        </nav>
      </div>

      <header class="prompt-detail__header">
        <span class="prompt-detail__icon" :style="{ '--hue': detail.categoryHue }" aria-hidden="true">{{ detail.categoryIcon }}</span>
        <div class="prompt-detail__heading">
          <div class="prompt-detail__title-row">
            <h1>{{ detail.title }}</h1>
            <span class="prompt-detail__version">V{{ detail.version }}</span>
            <span class="prompt-detail__badge" :class="{ 'is-verified': detail.verification.status === 'verified' }">{{ verificationLabel }}</span>
            <span class="prompt-detail__badge">{{ typeLabel }}</span>
          </div>
          <p v-if="detail.titleEn" class="prompt-detail__title-en">{{ detail.titleEn }}</p>
          <p class="prompt-detail__desc">{{ detail.description }}</p>
          <div class="prompt-detail__meta">
            <span v-for="label in detail.tagLabels" :key="label" class="prompt-detail__tag">{{ label }}</span>
            <span class="prompt-detail__env">适用：{{ detail.environmentLabels.join('、') }}</span>
          </div>
        </div>
      </header>

      <p v-if="status.raw || status.rendered || status.download" class="prompt-detail__feedback" role="status" aria-live="polite">
        {{ status.raw || status.rendered || status.download }}
      </p>

      <div v-if="isTemplate" class="prompt-detail__workspace">
        <PromptVariableForm
          :variables="detail.variables" :values="values" :errors="errorsByKey" :examples="detail.examples"
          @update="setValue" @example="fillExample" @clear="clear"
        />
        <PromptPreview
          ref="previewRef" :text="result?.preview || ''" :can-copy="Boolean(result?.canCopy)"
          :hint="disabledReason"
        >
          <button type="button" class="is-primary" :disabled="!result?.canCopy" :title="disabledReason" @click="onCopyRendered">复制生成提示词</button>
          <button type="button" @click="onCopyRaw">复制原始</button>
          <button type="button" @click="onDownloadRaw">下载原始 Markdown</button>
          <button type="button" :disabled="!result?.canCopy" :title="disabledReason" @click="onDownloadRendered">下载生成版 Markdown</button>
        </PromptPreview>
      </div>

      <PromptPreview v-else ref="previewRef" heading="提示词正文" :text="detail.body" :can-copy="true" hint="复制后粘贴到 AI 工具，在末尾补充你的具体材料">
        <button type="button" class="is-primary" @click="onCopyRaw">复制原始提示词</button>
        <button type="button" @click="onDownloadRaw">下载 Markdown</button>
      </PromptPreview>

      <div class="prompt-detail__grid">
        <section class="prompt-detail__panel" aria-labelledby="prompt-usage-title">
          <h2 id="prompt-usage-title">使用说明</h2>
          <ol>
            <li v-for="(line, index) in detail.usage" :key="index">{{ line }}</li>
          </ol>
        </section>

        <section class="prompt-detail__panel" aria-labelledby="prompt-output-title">
          <h2 id="prompt-output-title">期望输出</h2>
          <p>{{ detail.outputDescription }}</p>
          <template v-if="detail.prerequisites && detail.prerequisites.length">
            <h3>使用前准备</h3>
            <ul>
              <li v-for="(line, index) in detail.prerequisites" :key="index">{{ line }}</li>
            </ul>
          </template>
        </section>

        <section class="prompt-detail__panel" aria-labelledby="prompt-examples-title">
          <h2 id="prompt-examples-title">示例输入与输出要求</h2>
          <div v-for="example in detail.examples" :key="example.id" class="prompt-example">
            <h3>{{ example.title }}</h3>
            <dl v-if="exampleSummary(example).length">
              <template v-for="field in exampleSummary(example)" :key="field.key">
                <dt>{{ field.label }}</dt><dd>{{ field.value || '（留空，使用默认或 fallback）' }}</dd>
              </template>
            </dl>
            <p v-else class="prompt-example__note">该提示词无需填写变量，复制后在末尾补充你的材料即可。</p>
            <p v-if="example.expectedOutput"><strong>期望结果：</strong>{{ example.expectedOutput }}</p>
            <p v-if="example.note" class="prompt-example__note">{{ example.note }}</p>
          </div>
        </section>

        <section class="prompt-detail__panel" aria-labelledby="prompt-source-title">
          <h2 id="prompt-source-title">来源与版本</h2>
          <ul class="prompt-detail__sources">
            <li v-for="(source, index) in detail.sources" :key="index">
              <strong>{{ source.title }}</strong>
              <span v-if="source.author">作者：{{ source.author }}</span>
              <span v-if="source.license">许可：{{ source.license }}</span>
              <a v-if="source.url" :href="source.url" target="_blank" rel="noopener noreferrer">{{ source.url }} ↗</a>
              <span v-if="source.changes">改编说明：{{ source.changes }}</span>
            </li>
          </ul>
          <dl class="prompt-detail__facts">
            <dt>版本</dt><dd>V{{ detail.version }}</dd>
            <dt>创建日期</dt><dd>{{ detail.createdAt }}</dd>
            <dt>发布日期</dt><dd>{{ detail.publishedAt || '未发布' }}</dd>
            <dt>最近更新</dt><dd>{{ detail.updatedAt }}</dd>
            <dt>验证状态</dt><dd>{{ detail.verification.status === 'verified' ? `已验证${detail.verification.lastVerifiedAt ? `（${detail.verification.lastVerifiedAt}）` : ''}` : '待验证' }}</dd>
          </dl>
          <p v-if="detail.verification.publicNote" class="prompt-detail__note">{{ detail.verification.publicNote }}</p>
        </section>
      </div>

      <PromptRelatedResources :relations="detail.relations" />

      <footer class="prompt-detail__foot">
        <p>提示：粘贴给第三方 AI 工具前，请自行检查并脱敏其中的敏感信息。</p>
        <RouterLink :to="backTo">← 返回模板库</RouterLink>
      </footer>
    </article>
  </div>
</template>

<style scoped>
.prompt-detail-page { max-width: var(--layout-max-width); margin: 0 auto; padding: 0 0 80px; }
.prompt-detail-state { padding: 64px 20px; text-align: center; color: var(--text-secondary); }
.prompt-detail-state__eyebrow { margin: 0 0 8px; color: var(--accent); font: 700 10px/1.5 var(--font-mono); letter-spacing: .12em; }
.prompt-detail-state h1 { margin: 0 0 10px; color: var(--text-primary); font-size: 26px; }
.prompt-detail-state p { margin: 0 auto 14px; max-width: 520px; font-size: 14px; line-height: 1.8; }
.prompt-detail-state__actions { display: flex; flex-wrap: wrap; justify-content: center; gap: 10px; }
.prompt-detail-state__actions button, .prompt-detail-state__link { padding: 8px 14px; border: 1px solid var(--border-strong); border-radius: 10px; background: var(--bg-surface); color: var(--text-primary); font-size: 13px; text-decoration: none; cursor: pointer; }
.prompt-detail-state__actions .is-primary { border-color: var(--primary); background: var(--primary); color: var(--on-primary, #fff); }
.prompt-detail { display: flex; flex-direction: column; gap: 18px; }
.prompt-detail__topline { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 10px; font-size: 12.5px; }
.prompt-detail__back { color: var(--text-secondary); text-decoration: none; }
.prompt-detail__back:hover { color: var(--accent); }
.prompt-detail__crumbs { display: flex; flex-wrap: wrap; align-items: center; gap: 6px; color: var(--text-muted); }
.prompt-detail__crumbs a { color: var(--text-muted); text-decoration: none; }
.prompt-detail__crumbs a:hover { color: var(--accent); }
.prompt-detail__header { display: flex; align-items: flex-start; gap: 14px; }
.prompt-detail__icon { flex: none; display: grid; place-items: center; width: 48px; height: 48px; border-radius: 14px; background: color-mix(in oklab, hsl(var(--hue, 210) 62% 55%) 16%, var(--bg-surface)); color: hsl(var(--hue, 210) 52% 40%); font-size: 19px; font-weight: 600; }
:global([data-theme="dark"]) .prompt-detail__icon { color: hsl(var(--hue, 210) 70% 74%); background: color-mix(in oklab, hsl(var(--hue, 210) 62% 55%) 22%, var(--bg-surface)); }
.prompt-detail__heading { min-width: 0; flex: 1; }
.prompt-detail__title-row { display: flex; flex-wrap: wrap; align-items: center; gap: 8px; }
.prompt-detail__title-row h1 { margin: 0; font-size: 30px; line-height: 1.25; }
.prompt-detail__version, .prompt-detail__badge { padding: 2px 8px; border-radius: 6px; background: var(--bg-subtle); color: var(--text-muted); font: 500 11px/1.6 var(--font-mono); white-space: nowrap; }
.prompt-detail__badge.is-verified { color: var(--success, #357a55); }
.prompt-detail__title-en { margin: 4px 0 0; color: var(--text-muted); font-size: 12px; }
.prompt-detail__desc { margin: 8px 0 10px; color: var(--text-secondary); font-size: 14px; line-height: 1.8; }
.prompt-detail__meta { display: flex; flex-wrap: wrap; align-items: center; gap: 6px; }
.prompt-detail__tag { padding: 2px 8px; border-radius: 6px; background: var(--bg-subtle); color: var(--text-secondary); font: 500 11px/1.6 var(--font-mono); }
.prompt-detail__env { margin-left: 4px; color: var(--text-muted); font-size: 12px; }
.prompt-detail__feedback { margin: 0; padding: 9px 12px; border: 1px solid var(--border-strong); border-radius: 10px; background: var(--bg-surface); color: var(--text-primary); font-size: 13px; }
.prompt-detail__workspace { display: grid; grid-template-columns: minmax(300px, 400px) minmax(0, 1fr); gap: 16px; align-items: start; }
.prompt-detail__grid { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 14px; }
.prompt-detail__panel { padding: 16px; border: 1px solid var(--border); border-radius: 16px; background: var(--bg-surface); min-width: 0; }
.prompt-detail__panel h2 { margin: 0 0 10px; font-size: 15px; }
.prompt-detail__panel h3 { margin: 14px 0 6px; font-size: 13.5px; }
.prompt-detail__panel p, .prompt-detail__panel li { color: var(--text-secondary); font-size: 13px; line-height: 1.8; }
.prompt-detail__panel ol, .prompt-detail__panel ul { margin: 0; padding-left: 18px; }
.prompt-detail__panel p { margin: 0 0 6px; }
.prompt-example { padding: 10px 0 4px; border-top: 1px solid var(--border); }
.prompt-example:first-of-type { border-top: 0; padding-top: 0; }
.prompt-example h3 { margin-top: 0; }
.prompt-example dl { display: grid; grid-template-columns: max-content minmax(0, 1fr); gap: 4px 10px; margin: 0 0 8px; font-size: 12.5px; }
.prompt-example dt { color: var(--text-muted); }
.prompt-example dd { margin: 0; color: var(--text-secondary); white-space: pre-wrap; overflow-wrap: anywhere; }
.prompt-example__note { color: var(--text-muted) !important; font-size: 12px !important; }
.prompt-detail__sources { display: grid; gap: 6px; margin: 0 0 12px; padding: 0 !important; list-style: none; }
.prompt-detail__sources li { display: flex; flex-wrap: wrap; gap: 4px 10px; }
.prompt-detail__sources a { color: var(--accent); overflow-wrap: anywhere; }
.prompt-detail__facts { display: grid; grid-template-columns: max-content minmax(0, 1fr); gap: 4px 12px; margin: 0 0 8px; font-size: 12.5px; }
.prompt-detail__facts dt { color: var(--text-muted); }
.prompt-detail__facts dd { margin: 0; color: var(--text-secondary); }
.prompt-detail__note { color: var(--text-muted) !important; font-size: 12px !important; }
.prompt-detail__foot { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 10px; padding-top: 12px; border-top: 1px solid var(--border); color: var(--text-muted); font-size: 12px; }
.prompt-detail__foot p { margin: 0; }
.prompt-detail__foot a { color: var(--text-secondary); text-decoration: none; }
.prompt-detail__foot a:hover { color: var(--accent); }
@media (max-width: 900px) {
  .prompt-detail__workspace, .prompt-detail__grid { grid-template-columns: 1fr; }
  .prompt-detail__title-row h1 { font-size: 24px; }
}
@media (max-width: 560px) {
  .prompt-detail-page { padding-bottom: 96px; }
  .prompt-detail__header { gap: 10px; }
  .prompt-detail__icon { width: 40px; height: 40px; font-size: 16px; }
}
</style>
