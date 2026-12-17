<script setup>
import { computed, onMounted, ref } from 'vue'
import { RouterLink } from 'vue-router'
import PublicPagination from '../../../../shared/ui/PublicPagination.vue'
import PublicSelect from '../../../../shared/ui/PublicSelect.vue'
import { accountPath } from '../../../../shared/viewMode'
import { errorMessage } from '../../../../shared/http'
import { useAuthStore } from '../../../account/stores/authStore'
import { deleteAdminWriting, listAdminWriting, publishWriting } from '../../api/englishRwApi'

const auth = useAuthStore()
const search = ref('')
const state = ref('')
const page = ref(1)
const size = ref(20)
const data = ref({ items: [], total: 0 })
const loading = ref(true)
const busy = ref(false)
const error = ref('')
const notice = ref('')
const pendingDelete = ref(null)

const canEdit = computed(() => auth.hasPermission('english:content-edit'))
const canPublish = computed(() => auth.hasPermission('english:content-publish'))

async function load() {
  loading.value = true
  error.value = ''
  try {
    data.value = await listAdminWriting({ search: search.value.trim(), state: state.value, page: page.value, size: size.value })
    if (page.value > 1 && !data.value.items.length) { page.value = 1; await load() }
  } catch (cause) { error.value = errorMessage(cause) }
  finally { loading.value = false }
}

async function toggle(article) {
  if (busy.value) return
  busy.value = true
  error.value = ''
  notice.value = ''
  try {
    await publishWriting(article.id, article.rowVersion, article.visibility !== 'PUBLIC')
    notice.value = article.visibility === 'PUBLIC' ? '随笔已撤回。' : '随笔已发布。'
    await load()
  } catch (cause) { error.value = errorMessage(cause) }
  finally { busy.value = false }
}

async function remove(article) {
  if (busy.value) return
  busy.value = true
  error.value = ''
  notice.value = ''
  try {
    await deleteAdminWriting(article.id)
    pendingDelete.value = null
    notice.value = '随笔已归档，历史版本仍保留。'
    await load()
  } catch (cause) { error.value = errorMessage(cause) }
  finally { busy.value = false }
}

function formatTime(value) {
  if (!value) return '尚未保存时间'
  const date = new Date(value)
  return Number.isNaN(date.getTime()) ? value : date.toLocaleString('zh-CN', { hour12: false })
}

onMounted(load)
</script>

<template>
  <section class="essays-admin">
    <header class="essays-admin__head">
      <div><p class="public-eyebrow">ESSAYS · 随笔</p><h1>随笔管理</h1><p>统一查看、创作、预览、发布和归档英语随笔。</p></div>
      <RouterLink v-if="canEdit" class="essays-admin__new" :to="accountPath('/english/manage/essays/new')">新建随笔</RouterLink>
    </header>

    <form class="essays-admin__filters" role="search" @submit.prevent="page=1;load()">
      <div class="essays-admin__search">
        <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.6-3.6"/></svg>
        <input v-model="search" type="search" maxlength="100" placeholder="搜索标题、摘要或关键词…" aria-label="搜索随笔" autocomplete="off">
        <button v-if="search" type="button" class="essays-admin__search-clear" aria-label="清空搜索" @click="search = ''">×</button>
      </div>
      <PublicSelect v-model="state" label="创作状态" :options="[{value:'',label:'全部状态'},{value:'DRAFT',label:'草稿'},{value:'COMPLETED',label:'已完成'}]" />
      <button type="submit" class="essays-admin__search-submit" :disabled="loading">搜索</button>
    </form>

    <p v-if="error" class="essays-admin__error" role="alert">{{ error }}</p>
    <p v-if="notice" class="essays-admin__notice" role="status">{{ notice }}</p>
    <p v-if="loading" class="essays-admin__empty">正在读取随笔…</p>
    <p v-else-if="!data.items.length" class="essays-admin__empty">暂无随笔。点击“新建随笔”开始创作。</p>

    <div v-else class="essays-admin__list">
      <article v-for="article in data.items" :key="article.id" class="essays-admin__row">
        <div class="essays-admin__summary">
          <div class="essays-admin__badges">
            <span>{{ article.state === 'COMPLETED' ? '已完成' : '草稿' }}</span>
            <span :class="{ 'is-public': article.visibility === 'PUBLIC' }">{{ article.visibility === 'PUBLIC' ? '已公开' : '未公开' }}</span>
          </div>
          <h2>{{ article.title || 'Untitled Article' }}</h2>
          <p>{{ article.summary || '尚未填写摘要。' }}</p>
          <small>{{ article.primaryTopicName || '未设置主题' }} · 更新于 {{ formatTime(article.updatedAt) }}</small>
        </div>
        <div class="essays-admin__actions">
          <RouterLink :to="accountPath('/english/manage/essays/' + article.id + '/edit')">编辑 / 预览</RouterLink>
          <RouterLink v-if="article.visibility === 'PUBLIC'" :to="accountPath('/english/writing/' + article.slug)">前台查看</RouterLink>
          <button v-if="canPublish" :disabled="busy || (article.state !== 'COMPLETED' && article.visibility !== 'PUBLIC')" :title="article.state !== 'COMPLETED' && article.visibility !== 'PUBLIC' ? '请先完成写作' : ''" @click="toggle(article)">{{ article.visibility === 'PUBLIC' ? '撤回' : '发布' }}</button>
          <button v-if="canEdit" class="is-danger" :disabled="busy" @click="pendingDelete = article">归档</button>
        </div>
        <div v-if="pendingDelete?.id === article.id" class="essays-admin__confirm" role="alert">
          <p>归档后文章将从列表和公开页面移除，历史版本保留。</p>
          <button :disabled="busy" @click="pendingDelete=null">取消</button>
          <button class="is-danger" :disabled="busy" @click="remove(article)">确认归档</button>
        </div>
      </article>
    </div>

    <PublicPagination :page="page" :page-size="size" :total="data.total" :loading="loading" label="随笔管理分页" unit="篇" @change="page=$event;load()" @page-size="size=$event;page=1;load()" />
  </section>
</template>

<style scoped>
.essays-admin{max-width:1180px;margin:0 auto;padding:28px 0 64px}
.essays-admin__head{display:flex;align-items:end;justify-content:space-between;gap:20px;margin-bottom:24px}
.essays-admin__head h1{margin:8px 0;font-size:34px}
.essays-admin__head p:last-child{color:var(--text-secondary)}
.essays-admin__new{padding:11px 18px;border-radius:10px;background:var(--primary);color:var(--on-primary)}
.essays-admin__filters{display:flex;align-items:flex-end;gap:12px;flex-wrap:wrap;padding:18px;margin-bottom:20px;border:1px solid var(--border);border-radius:16px;background:var(--bg-surface)}
.essays-admin__search{display:flex;align-items:center;gap:9px;box-sizing:border-box;flex:1;min-width:260px;height:46px;padding:0 7px 0 15px;border:1px solid var(--border);border-radius:999px;background:var(--bg-page);color:var(--text-muted);transition:border-color .18s ease,box-shadow .18s ease,background-color .18s ease}
.essays-admin__search:focus-within{border-color:var(--primary);background:var(--bg-surface);box-shadow:0 0 0 3px var(--primary-soft)}
.essays-admin__search>svg{width:18px;height:18px;flex-shrink:0;fill:none;stroke:currentColor;stroke-width:1.7;stroke-linecap:round}
.essays-admin .essays-admin__search input{box-sizing:border-box;flex:1;min-width:0;height:100%;margin:0;padding:0;border:0;border-radius:0;background:transparent;color:var(--text-primary);font:inherit;font-size:14px;outline:none;box-shadow:none;appearance:none}
.essays-admin__search input::placeholder{color:var(--text-muted);opacity:.85}
.essays-admin__search input::-webkit-search-cancel-button{display:none}
.essays-admin .essays-admin__search-clear{display:grid;place-items:center;width:28px;height:28px;padding:0;border:0;border-radius:50%;background:transparent;color:var(--text-muted);font:inherit;font-size:17px;line-height:1;cursor:pointer}
.essays-admin .essays-admin__search-clear:hover{background:var(--bg-subtle);color:var(--primary)}
.essays-admin__filters>button,.essays-admin__actions button,.essays-admin__confirm button{padding:9px 13px;border:1px solid var(--border);border-radius:9px;background:var(--bg-surface);color:var(--text-primary);cursor:pointer}
.essays-admin__filters>.essays-admin__search-submit{height:46px;padding:0 22px;border:0;border-radius:999px;background:var(--primary);color:var(--on-primary);font:inherit;font-size:14px;font-weight:600;white-space:nowrap;transition:background-color .18s ease}
.essays-admin__filters>.essays-admin__search-submit:hover:not(:disabled){background:var(--primary-hover)}
.essays-admin__error,.essays-admin__notice{padding:12px 16px;border-radius:10px}
.essays-admin__error{color:#a13b2b;background:#fff0e8}
.essays-admin__notice{color:var(--primary);background:var(--primary-soft)}
.essays-admin__empty{padding:36px;border:1px dashed var(--border);border-radius:14px;color:var(--text-secondary);text-align:center}
.essays-admin__list{display:grid;gap:14px}
.essays-admin__row{display:flex;align-items:center;justify-content:space-between;gap:20px;flex-wrap:wrap;padding:20px;border:1px solid var(--border);border-radius:14px;background:var(--bg-surface)}
.essays-admin__summary{flex:1;min-width:260px}
.essays-admin__summary h2{margin:8px 0;font-size:20px;overflow-wrap:anywhere}
.essays-admin__summary p{margin:0 0 10px;color:var(--text-secondary)}
.essays-admin__summary small{color:var(--text-secondary)}
.essays-admin__badges{display:flex;gap:8px}
.essays-admin__badges span{padding:3px 8px;border-radius:999px;background:var(--bg-page);color:var(--text-secondary);font-size:12px}
.essays-admin__badges .is-public{background:var(--primary-soft);color:var(--primary)}
.essays-admin__actions{display:flex;gap:9px;flex-wrap:wrap}
.essays-admin__actions a{padding:9px 13px;border:1px solid var(--border);border-radius:9px;color:var(--primary)}
.essays-admin__actions .is-danger,.essays-admin__confirm .is-danger{color:#a13b2b}
.essays-admin__confirm{flex-basis:100%;display:flex;align-items:center;gap:10px;padding-top:14px;border-top:1px solid var(--border)}
.essays-admin__confirm p{flex:1;margin:0;color:var(--text-secondary)}
button:disabled{opacity:.5;cursor:not-allowed}
@media(max-width:700px){.essays-admin__head{align-items:start;flex-direction:column}.essays-admin__confirm{align-items:stretch;flex-direction:column}}
</style>
