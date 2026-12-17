/**
 * promptRepository.js：提示词模块的只读数据仓库。
 * - 目录（catalog）随模块静态打包，首屏无需额外请求；
 * - 搜索索引（search-index）首次搜索时懒加载，失败清空缓存允许重试；
 * - 详情（details/{slug}.json）按 slug 动态加载，禁止用用户输入拼接文件路径。
 */
import catalog from '../generated/catalog.json'
import manifest from '../generated/manifest.json'

export class PromptDataError extends Error {
  constructor(code, message) {
    super(message || code)
    this.name = 'PromptDataError'
    this.code = code
  }
}

const SLUG_PATTERN = /^[a-z0-9]+(?:-[a-z0-9]+)*$/
const detailLoaders = import.meta.glob('../generated/details/*.json')
let indexPromise = null

export function getCatalog() {
  return catalog
}

export function getManifest() {
  return manifest
}

function verifyManifest(other) {
  if (!other || other.contentDigest !== catalog.manifest.contentDigest || other.engineVersion !== catalog.manifest.engineVersion) {
    throw new PromptDataError('VERSION_MISMATCH', '内容版本与索引不一致，请刷新页面重试')
  }
}

export async function loadSearchIndex() {
  if (!indexPromise) {
    indexPromise = (async () => {
      let module
      try {
        module = await import('../generated/search-index.json')
      } catch {
        throw new PromptDataError('LOAD_FAILED', '搜索索引加载失败，请重试')
      }
      const index = module?.default ?? module
      if (!index || typeof index !== 'object' || !Array.isArray(index.documents) || typeof index.inverted !== 'object') {
        throw new PromptDataError('INVALID_RESOURCE', '搜索索引格式不正确')
      }
      verifyManifest(index.manifest)
      return index
    })().catch(error => {
      indexPromise = null
      throw error instanceof PromptDataError ? error : new PromptDataError('LOAD_FAILED', '搜索索引加载失败，请重试')
    })
  }
  return indexPromise
}

export function resetSearchIndexCache() {
  indexPromise = null
}

export function isKnownSlug(slug) {
  return typeof slug === 'string' && slug.length <= 80 && SLUG_PATTERN.test(slug) && catalog.cards.some(card => card.slug === slug)
}

export async function loadPromptDetail(slug) {
  if (!isKnownSlug(slug)) throw new PromptDataError('RESOURCE_NOT_FOUND', '模板不存在或尚未发布')
  const loader = detailLoaders[`../generated/details/${slug}.json`]
  if (!loader) throw new PromptDataError('RESOURCE_NOT_FOUND', '模板不存在或尚未发布')
  let module
  try {
    module = await loader()
  } catch {
    throw new PromptDataError('LOAD_FAILED', '模板内容加载失败，请重试')
  }
  const detail = module?.default ?? module
  if (!detail || detail.slug !== slug || typeof detail.body !== 'string' || !Array.isArray(detail.variables)) {
    throw new PromptDataError('INVALID_RESOURCE', '模板内容格式不正确')
  }
  return detail
}
