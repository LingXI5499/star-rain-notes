<script setup>
/**
 * PromptRelatedResources：只展示经过校验的真实关联教程与官方工具链接。
 */
import { computed } from 'vue'
import { RouterLink } from 'vue-router'
import { useViewMode } from '../../../shared/viewMode'
import { resolveRelation } from '../generated/engine/index.mjs'

const props = defineProps({
  relations: { type: Array, default: () => [] },
})
const { contentPath } = useViewMode()

const items = computed(() => (props.relations || []).map(relation => {
  const resolved = resolveRelation(relation, 'main')
  if (!resolved.ok) return null
  if (relation.type === 'tutorial') {
    const suffix = relation.chapterTitle ? ` · ${relation.chapterTitle}` : ''
    return { key: `tutorial:${relation.courseSlug}:${relation.chapterSlug || ''}`, external: false, href: contentPath(resolved.href), label: `教程：${relation.courseTitle}${suffix}` }
  }
  return { key: `tool:${relation.url}`, external: true, href: resolved.href, label: relation.toolName || resolved.name }
}).filter(Boolean))
</script>

<template>
  <section v-if="items.length" class="prompt-related" aria-labelledby="prompt-related-title">
    <h2 id="prompt-related-title">关联教程与工具</h2>
    <ul>
      <li v-for="item in items" :key="item.key">
        <a v-if="item.external" :href="item.href" target="_blank" rel="noopener noreferrer">{{ item.label }} <span aria-hidden="true">↗</span></a>
        <RouterLink v-else :to="item.href">{{ item.label }} <span aria-hidden="true">→</span></RouterLink>
      </li>
    </ul>
  </section>
</template>

<style scoped>
.prompt-related { padding: 16px; border: 1px solid var(--border); border-radius: 16px; background: var(--bg-surface); }
.prompt-related h2 { margin: 0 0 10px; font-size: 15px; }
.prompt-related ul { display: grid; gap: 7px; margin: 0; padding: 0; list-style: none; }
.prompt-related a { display: inline-flex; align-items: center; gap: 6px; color: var(--text-secondary); font-size: 13px; text-decoration: none; }
.prompt-related a:hover { color: var(--accent); }
.prompt-related a:focus-visible { outline: 2px solid var(--primary); outline-offset: 2px; }
</style>
