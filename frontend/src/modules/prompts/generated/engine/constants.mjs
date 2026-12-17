/**
 * 共享常量：主应用与静态站共用同一份引擎版本、字段权重与枚举。
 * 纯数据模块，不读取 window / document，可在 Node、Vite 与 Astro 中直接运行。
 */
export const SCHEMA_VERSION = 1
export const ENGINE_VERSION = '1.0.0'
export const PAGE_SIZE = 24
export const MAX_QUERY_LENGTH = 100
export const MAX_QUERY_TOKENS = 20
export const MAX_OUTPUT_LENGTH = 50000
export const MAX_SUGGESTIONS = 8

export const ENVIRONMENTS = [
  { id: 'general-chat', label: '通用文本模型' },
  { id: 'coding-agent', label: '编码智能体' },
  { id: 'research-tool', label: '研究检索工具' },
  { id: 'image-model', label: '图像模型' },
  { id: 'video-model', label: '视频模型' },
  { id: 'audio-model', label: '音频模型' },
]

export const FIELD_GROUPS = [
  { key: 'title', label: '标题', weight: 30 },
  { key: 'aliases', label: '别名', weight: 25 },
  { key: 'tasks', label: '任务描述', weight: 20 },
  { key: 'meta', label: '技术标签', weight: 15 },
  { key: 'body', label: '正文', weight: 10 },
]

export const FIELD_LABELS = Object.fromEntries(FIELD_GROUPS.map(group => [group.key, group.label]))

export const FIELD_MASKS = { title: 1, aliases: 2, tasks: 4, meta: 8, body: 16 }

export const SEARCH_SORTS = ['relevance', 'featured', 'latest']

export const ERROR_CODES = {
  RESOURCE_NOT_FOUND: 'RESOURCE_NOT_FOUND',
  LOAD_FAILED: 'LOAD_FAILED',
  INVALID_RESOURCE: 'INVALID_RESOURCE',
  VERSION_MISMATCH: 'VERSION_MISMATCH',
  INVALID_FILTER: 'INVALID_FILTER',
  INVALID_TEMPLATE: 'INVALID_TEMPLATE',
  OUTPUT_TOO_LONG: 'OUTPUT_TOO_LONG',
  COPY_DENIED: 'COPY_DENIED',
  DOWNLOAD_FAILED: 'DOWNLOAD_FAILED',
}
