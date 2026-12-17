import path from 'node:path'
import { fileURLToPath } from 'node:url'

const here = path.dirname(fileURLToPath(import.meta.url))
export const REPO_ROOT = path.resolve(here, '../../..')
export const PROMPTS_ROOT = path.join(REPO_ROOT, 'content/prompts')
export const TOOLS_ROOT = path.join(REPO_ROOT, 'tools/prompts')
export const ENGINE_DIR = path.join(TOOLS_ROOT, 'engine')
export const TUTORIALS_DIR = path.join(REPO_ROOT, 'star-rain-notes-site/src/content-data/tutorials')
export const FRONTEND_GENERATED_DIR = path.join(REPO_ROOT, 'frontend/src/modules/prompts/generated')
export const SITE_PROMPTS_DIR = path.join(REPO_ROOT, 'star-rain-notes-site/src/content-data/prompts')
export const SITE_ENGINE_DIR = path.join(REPO_ROOT, 'star-rain-notes-site/src/utils/prompts/engine')
