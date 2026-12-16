<script setup>
import { computed, nextTick, ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import navigation from '../navigationCatalog.json'

const route = useRoute()
const router = useRouter()
const groups = navigation.groups
const query = ref('')
const activeGroup = ref('all')
const navigationCount = groups.reduce((total, group) => total + group.items.length, 0)

const visibleGroups = computed(() => {
  const keyword = query.value.trim().toLocaleLowerCase()
  return groups
    .filter(group => activeGroup.value === 'all' || group.id === activeGroup.value)
    .map(group => ({
      ...group,
      items: group.items.filter(item => !keyword || `${item.name} ${item.desc} ${item.tag} ${group.title}`.toLocaleLowerCase().includes(keyword)),
    }))
    .filter(group => group.items.length)
})
const visibleCount = computed(() => visibleGroups.value.reduce((total, group) => total + group.items.length, 0))

function scrollToGroup(id) {
  const behavior = window.matchMedia?.('(prefers-reduced-motion: reduce)')?.matches ? 'auto' : 'smooth'
  if (id === 'all') window.scrollTo({ top: 0, behavior })
  else document.getElementById(id)?.scrollIntoView({ block: 'start', behavior })
}

async function selectGroup(id) {
  activeGroup.value = id
  const hash = id === 'all' ? '' : `#${id}`
  if (route.hash !== hash) await router.replace({ path: route.path, query: route.query, hash })
  await nextTick()
  scrollToGroup(id)
}

watch(() => route.hash, hash => {
  const id = hash.replace(/^#/, '')
  activeGroup.value = !id ? 'all' : groups.some(group => group.id === id) ? id : 'all'
}, { immediate: true })
</script>

<template>
  <div class="navigation-page">
    <div class="store">
      <aside class="store__rail" aria-label="软件分类">
        <div class="store__rail-head">
          <span class="store__rail-logo" aria-hidden="true">◆</span>
          <div><strong>软件商店</strong><small>官方入口 · {{ navigationCount }}</small></div>
        </div>
        <nav class="store__cats" aria-label="导航分类">
          <button type="button" class="store__cat" :class="{ 'is-active': activeGroup === 'all' }" :aria-pressed="activeGroup === 'all'" @click="selectGroup('all')">
            <span class="store__cat-icon" aria-hidden="true">✳</span><span class="store__cat-label">全部</span><small>{{ navigationCount }}</small>
          </button>
          <button v-for="group in groups" :key="group.id" type="button" class="store__cat" :class="{ 'is-active': activeGroup === group.id }" :aria-pressed="activeGroup === group.id" @click="selectGroup(group.id)">
            <span class="store__cat-icon" aria-hidden="true">{{ group.icon }}</span><span class="store__cat-label">{{ group.title }}</span><small>{{ group.items.length }}</small>
          </button>
        </nav>
        <p class="store__rail-note">更新于 {{ navigation.updatedAt }} · 点击卡片跳转官网</p>
      </aside>

      <div class="store__body">
        <header class="store__hero">
          <p class="public-eyebrow">{{ navigation.eyebrow }}</p>
          <h1>{{ navigation.title }}</h1>
          <p class="store__intro">{{ navigation.intro }}</p>
        </header>

        <div class="store__toolbar">
          <label class="store__search">
            <span aria-hidden="true">⌕</span>
            <input v-model="query" type="search" placeholder="搜索软件或平台，如 ChatGPT、GitHub…" aria-label="搜索软件" autocomplete="off" />
          </label>
          <span class="store__count" role="status" aria-live="polite">{{ visibleCount }} 个入口</span>
        </div>

        <section v-for="group in visibleGroups" :id="group.id" :key="group.id" class="store__section" :data-group="group.id">
          <header class="store__section-head">
            <h2><span aria-hidden="true">{{ group.icon }}</span>{{ group.title }}</h2>
            <p>{{ group.summary }}<small>{{ group.items.length }} 个</small></p>
          </header>
          <div class="store__grid">
            <a v-for="item in group.items" :key="item.url" class="app-card" :href="item.url" target="_blank" rel="noopener noreferrer" :title="`访问 ${item.name} 官网`">
              <span class="app-card__mark" aria-hidden="true">{{ item.mark }}</span>
              <span class="app-card__body"><strong>{{ item.name }}</strong><small>{{ item.desc }}</small></span>
              <span class="app-card__meta"><em>{{ item.tag }}</em><i aria-hidden="true">↗</i></span>
            </a>
          </div>
        </section>

        <p v-if="!visibleCount" class="store__empty" role="status">没有匹配的软件，换个关键词试试。</p>
      </div>
    </div>
  </div>
</template>

<style scoped>
.navigation-page { max-width: var(--layout-max-width); margin: 0 auto; padding: 36px 0 80px; }
.store { display: grid; grid-template-columns: 232px minmax(0, 1fr); gap: 36px; align-items: start; }
.store__rail { position: sticky; top: 96px; padding: 18px 14px; border: 1px solid var(--border); border-radius: 18px; background: var(--bg-surface); }
.store__rail-head { display: flex; align-items: center; gap: 10px; padding: 2px 6px 14px; border-bottom: 1px solid var(--border); }
.store__rail-logo { display: grid; place-items: center; width: 34px; height: 34px; border-radius: 10px; background: var(--accent-soft); color: var(--accent); font-size: 15px; }
.store__rail-head strong { display: block; font-size: 14px; }
.store__rail-head small { display: block; margin-top: 3px; color: var(--text-muted); font: 500 10px/1.4 var(--font-mono); letter-spacing: .04em; }
.store__cats { display: flex; flex-direction: column; gap: 2px; margin: 12px 0; }
.store__cat { display: grid; grid-template-columns: 20px 1fr auto; align-items: center; gap: 9px; width: 100%; padding: 9px 10px; border: 0; border-radius: 10px; background: transparent; color: var(--text-secondary); font-size: 13px; text-align: left; cursor: pointer; }
.store__cat:hover { background: var(--bg-subtle); color: var(--text-primary); }
.store__cat.is-active { background: var(--accent-soft); color: var(--accent); font-weight: 600; }
.store__cat-icon { display: grid; place-items: center; width: 20px; height: 20px; font-size: 12px; opacity: .85; }
.store__cat-label { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.store__cat small { color: var(--text-muted); font: 500 10px/1 var(--font-mono); }
.store__cat.is-active small { color: var(--accent); }
.store__rail-note { margin: 10px 6px 2px; color: var(--text-muted); font-size: 11px; line-height: 1.7; }
.store__hero { margin-bottom: 18px; }
.store__hero h1 { margin: 10px 0 12px; font-size: 40px; line-height: 1.15; }
.store__intro { max-width: 760px; margin: 0; color: var(--text-secondary); font-size: 14px; line-height: 1.9; }
.store__toolbar { position: sticky; top: 76px; z-index: 5; display: flex; align-items: center; gap: 14px; padding: 10px 0 14px; background: var(--bg-page); }
.store__search { display: flex; align-items: center; gap: 8px; flex: 1; max-width: 440px; padding: 10px 14px; border: 1px solid var(--border); border-radius: 11px; background: var(--bg-surface); color: var(--text-muted); }
.store__search input { flex: 1; min-width: 0; border: 0; background: transparent; color: var(--text-primary); font-size: 13px; outline: none; }
.store__search:focus-within { border-color: var(--accent); box-shadow: 0 0 0 3px var(--accent-soft); }
.store__count { color: var(--text-muted); font: 500 12px/1 var(--font-mono); }
.store__section { margin-bottom: 36px; scroll-margin-top: 150px; }
.store__section-head { display: flex; flex-wrap: wrap; align-items: baseline; justify-content: space-between; gap: 8px; margin-bottom: 14px; }
.store__section-head h2 { display: flex; align-items: center; gap: 8px; margin: 0; font-size: 20px; }
.store__section-head h2 span { color: hsl(var(--hue, 30) 55% 45%); font-size: 15px; }
.store__section-head p { display: flex; align-items: center; gap: 10px; margin: 0; color: var(--text-muted); font-size: 12px; }
.store__section-head small { padding: 2px 7px; border-radius: 999px; background: var(--bg-subtle); font: 500 10px/1.6 var(--font-mono); }
.store__grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(248px, 1fr)); gap: 10px; }
.app-card { display: flex; align-items: center; gap: 12px; padding: 13px 14px; border: 1px solid var(--border); border-radius: 14px; background: var(--bg-surface); text-decoration: none; color: inherit; transition: border-color .18s ease, transform .18s ease, box-shadow .18s ease; }
.app-card:hover { border-color: var(--border-strong); transform: translateY(-2px); box-shadow: 0 10px 24px -18px rgba(0,0,0,.5); }
.app-card__mark { flex: none; display: grid; place-items: center; width: 42px; height: 42px; border-radius: 12px; background: color-mix(in oklab, hsl(var(--hue, 30) 62% 55%) 15%, var(--bg-surface)); color: hsl(var(--hue, 30) 52% 40%); font: 600 12px/1 var(--font-mono); letter-spacing: -.02em; }
.app-card:hover .app-card__mark { background: color-mix(in oklab, hsl(var(--hue, 30) 62% 55%) 24%, var(--bg-surface)); color: hsl(var(--hue, 30) 58% 36%); }
.store__section[data-group="ai-chat"] { --hue: 262; }
.store__section[data-group="ai-code"] { --hue: 220; }
.store__section[data-group="ai-create"] { --hue: 330; }
.store__section[data-group="opensource"] { --hue: 168; }
.store__section[data-group="devtools"] { --hue: 200; }
.store__section[data-group="data"] { --hue: 32; }
.store__section[data-group="office"] { --hue: 145; }
.store__section[data-group="network"] { --hue: 190; }
.store__section[data-group="learn"] { --hue: 18; }
.store__section[data-group="media"] { --hue: 350; }
.store__section[data-group="social"] { --hue: 300; }
.store__section[data-group="game"] { --hue: 245; }
:global([data-theme="dark"]) .app-card__mark { color: hsl(var(--hue, 30) 70% 74%); background: color-mix(in oklab, hsl(var(--hue, 30) 62% 55%) 22%, var(--bg-surface)); }
.app-card__body { min-width: 0; flex: 1; }
.app-card__body strong { display: block; font-size: 14px; font-weight: 600; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.app-card__body small { display: block; margin-top: 3px; color: var(--text-muted); font-size: 11.5px; line-height: 1.5; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.app-card__meta { flex: none; display: flex; align-items: center; gap: 6px; color: var(--text-muted); }
.app-card__meta em { padding: 2px 6px; border-radius: 5px; background: var(--bg-subtle); font: 500 9.5px/1.5 var(--font-mono); font-style: normal; letter-spacing: .02em; }
.app-card__meta i { font-style: normal; font-size: 11px; opacity: 0; transition: opacity .18s ease; }
.app-card:hover .app-card__meta i { opacity: 1; }
.store__empty { margin: 20px 0; padding: 24px; border: 1px dashed var(--border); border-radius: 14px; color: var(--text-muted); font-size: 13px; text-align: center; }
@media (max-width: 900px) {
  .navigation-page { padding-top: 24px; }
  .store { grid-template-columns: 1fr; gap: 18px; }
  .store__rail { position: static; padding: 12px; }
  .store__rail-note { display: none; }
  .store__cats { flex-direction: row; overflow-x: auto; gap: 6px; margin: 10px 0 0; padding-bottom: 4px; }
  .store__cat { flex: none; grid-template-columns: 18px auto auto; width: auto; padding: 8px 12px; border: 1px solid var(--border); }
  .store__toolbar { position: static; padding-top: 0; }
  .store__hero h1 { font-size: 30px; }
}
@media (max-width: 560px) { .store__grid { grid-template-columns: 1fr; } }
</style>
