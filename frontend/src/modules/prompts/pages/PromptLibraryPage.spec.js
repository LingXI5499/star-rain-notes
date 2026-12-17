import { flushPromises, mount } from '@vue/test-utils'
import { createMemoryHistory, createRouter } from 'vue-router'
import { afterEach, describe, expect, it, vi } from 'vitest'
import PromptLibraryPage from './PromptLibraryPage.vue'
import MobilePublicNav from '../../../shared/ui/MobilePublicNav.vue'

vi.mock('../../tutorial/api/tutorialApi', () => ({ listPublicCategories: vi.fn().mockResolvedValue([]) }))
vi.mock('../../blog/api/blogApi', () => ({ listPublicTags: vi.fn().mockResolvedValue([]) }))

let wrapper
let router
const clipboard = { writeText: vi.fn() }

async function setup(path = '/prompts') {
  router = createRouter({
    history: createMemoryHistory(),
    routes: [
      { path: '/prompts', component: PromptLibraryPage },
      { path: '/prompts/:slug', component: { template: '<div class="detail-stub" />' } },
      { path: '/:pathMatch(.*)*', component: { template: '<div />' } },
    ],
  })
  await router.push(path)
  await router.isReady()
  wrapper = mount(PromptLibraryPage, { global: { plugins: [router] }, attachTo: document.body })
  await flushPromises()
  return wrapper
}

afterEach(() => {
  wrapper?.unmount()
  document.body.innerHTML = ''
  vi.restoreAllMocks()
  vi.clearAllMocks()
  Object.defineProperty(navigator, 'clipboard', { value: undefined, configurable: true })
})

describe('prompt library page', () => {
  it('renders store-style layout with real published templates and featured-first browse order', async () => {
    await setup()
    expect(wrapper.find('h1').text()).toBe('提示词模板库')
    expect(wrapper.findAll('.store__cat').length).toBe(16)
    expect(wrapper.findAll('.prompt-card').length).toBe(24)
    expect(wrapper.find('.prompt-result-count').text()).toContain('共 30 个模板')
    const first = wrapper.findAll('.prompt-card')[0]
    expect(first.attributes('data-slug')).toBe('requirement-analysis')
    expect(wrapper.find('.prompt-pagination').exists()).toBe(true)
  })

  it('filters by domain and keeps the query in the URL; changing domain clears subcategory', async () => {
    await setup('/prompts?category=software&subcategory=database')
    expect(wrapper.findAll('.prompt-card').length).toBe(2)
    expect(wrapper.find('.prompt-result-count').text()).toContain('共 2 个模板')
    const aiButton = wrapper.findAll('.store__cat').find(button => button.text().includes('人工智能'))
    await aiButton.trigger('click')
    await flushPromises()
    expect(router.currentRoute.value.query.category).toBe('ai')
    expect(router.currentRoute.value.query.subcategory).toBeUndefined()
    expect(wrapper.find('.prompt-result-count').text()).toContain('共 5 个模板')
  })

  it('normalizes invalid URL parameters and cleans the address', async () => {
    await setup('/prompts?category=unknown&subcategory=database&page=-3&foo=bar')
    await flushPromises()
    expect(router.currentRoute.value.query).toEqual({})
    expect(wrapper.findAll('.prompt-card').length).toBe(24)
  })

  it('searches with debounce, lazy-loads the index and shows matched reasons', async () => {
    await setup()
    const input = wrapper.get('.prompt-search__input')
    await input.setValue('慢查询')
    await vi.waitFor(() => {
      expect(router.currentRoute.value.query.q).toBe('慢查询')
      expect(wrapper.findAll('.prompt-card').length).toBe(1)
    }, { timeout: 4000 })
    expect(wrapper.get('.prompt-card').attributes('data-slug')).toBe('sql-optimization')
    expect(wrapper.get('.prompt-card__match').text()).toContain('匹配')
    expect(wrapper.find('.prompt-pagination').exists()).toBe(false)
  })

  it('shows zero-result state for meaningless queries without padding unrelated results', async () => {
    await setup('/prompts?q=' + encodeURIComponent('不存在的随机串'))
    await vi.waitFor(() => {
      expect(wrapper.find('.prompt-state').exists()).toBe(true)
    }, { timeout: 4000 })
    expect(wrapper.findAll('.prompt-card').length).toBe(0)
    expect(wrapper.get('.prompt-state').text()).toContain('没有找到匹配')
  })

  it('copies raw template from a card: first click loads, second click copies synchronously', async () => {
    Object.defineProperty(navigator, 'clipboard', { value: clipboard, configurable: true })
    clipboard.writeText.mockResolvedValue(undefined)
    await setup()
    const button = wrapper.get('[data-slug="sql-optimization"] .prompt-card__copy')
    await button.trigger('click')
    await vi.waitFor(() => expect(button.text()).toContain('再点一次复制'), { timeout: 3000 })
    expect(clipboard.writeText).not.toHaveBeenCalled()
    await button.trigger('click')
    await vi.waitFor(() => expect(button.text()).toContain('已复制'))
    expect(clipboard.writeText).toHaveBeenCalledTimes(1)
    expect(clipboard.writeText.mock.calls[0][0]).toContain('{{database}}')
    expect(router.currentRoute.value.path).toBe('/prompts')
  })

  it('reports copy failure honestly when clipboard is denied', async () => {
    Object.defineProperty(navigator, 'clipboard', { value: { writeText: vi.fn().mockRejectedValue(new Error('denied')) }, configurable: true })
    await setup()
    const button = wrapper.get('[data-slug="sql-optimization"] .prompt-card__copy')
    await button.trigger('click')
    await vi.waitFor(() => expect(button.text()).toContain('再点一次复制'), { timeout: 3000 })
    await button.trigger('click')
    await vi.waitFor(() => expect(button.text()).toContain('复制失败'))
    expect(wrapper.get('.prompt-notice').text()).toContain('手动选中')
  })

  it('paginates with 24 items per page and restores page from URL', async () => {
    await setup('/prompts?page=2')
    expect(wrapper.findAll('.prompt-card').length).toBe(6)
    expect(wrapper.get('.prompt-result-count').text()).toContain('共 30 个模板')
  })

  it('adds the prompts entry to the mobile more menu', async () => {
    router = createRouter({ history: createMemoryHistory(), routes: [{ path: '/:pathMatch(.*)*', component: { template: '<div />' } }] })
    await router.push('/')
    await router.isReady()
    wrapper = mount(MobilePublicNav, { attachTo: document.body, global: { plugins: [router] } })
    await flushPromises()
    const more = wrapper.findAll('button').find(button => button.text().endsWith('更多'))
    await more.trigger('click')
    await flushPromises()
    const sheet = document.querySelector('[role="dialog"]')
    expect(sheet.querySelector('a[href="/prompts"]')).not.toBeNull()
    expect(sheet.querySelector('a[href="/navigation"]')).not.toBeNull()
  })
})
