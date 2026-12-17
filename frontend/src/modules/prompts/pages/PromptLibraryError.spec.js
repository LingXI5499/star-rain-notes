import { flushPromises, mount } from '@vue/test-utils'
import { createMemoryHistory, createRouter } from 'vue-router'
import { afterEach, describe, expect, it, vi } from 'vitest'
import PromptLibraryPage from './PromptLibraryPage.vue'
import { PromptDataError, loadSearchIndex, resetSearchIndexCache } from '../lib/promptRepository'
import realIndex from '../generated/search-index.json'

vi.mock('../lib/promptRepository', async (importOriginal) => {
  const actual = await importOriginal()
  return { ...actual, loadSearchIndex: vi.fn(), resetSearchIndexCache: vi.fn() }
})

let wrapper
afterEach(() => {
  wrapper?.unmount()
  document.body.innerHTML = ''
  vi.clearAllMocks()
})

describe('prompt library index failure recovery', () => {
  it('shows a retryable error when the index fails to load, then recovers on retry', async () => {
    loadSearchIndex.mockRejectedValueOnce(new PromptDataError('LOAD_FAILED', '搜索索引加载失败，请重试'))
    const router = createRouter({
      history: createMemoryHistory(),
      routes: [
        { path: '/prompts', component: PromptLibraryPage },
        { path: '/prompts/:slug', component: { template: '<div />' } },
        { path: '/:pathMatch(.*)*', component: { template: '<div />' } },
      ],
    })
    await router.push('/prompts?q=' + encodeURIComponent('慢查询'))
    await router.isReady()
    wrapper = mount(PromptLibraryPage, { global: { plugins: [router] }, attachTo: document.body })
    await vi.waitFor(() => expect(wrapper.find('.prompt-state.is-error').exists()).toBe(true))
    expect(wrapper.get('.prompt-state.is-error').text()).toContain('搜索暂不可用')

    loadSearchIndex.mockResolvedValueOnce(realIndex)
    await wrapper.get('.prompt-state.is-error button').trigger('click')
    await vi.waitFor(() => expect(wrapper.findAll('.prompt-card').length).toBe(1), { timeout: 3000 })
    expect(resetSearchIndexCache).toHaveBeenCalled()
    expect(wrapper.get('.prompt-card').attributes('data-slug')).toBe('sql-optimization')
    await flushPromises()
  })
})
