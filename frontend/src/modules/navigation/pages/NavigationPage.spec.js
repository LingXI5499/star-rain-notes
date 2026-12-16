import { mount, flushPromises } from '@vue/test-utils'
import { createMemoryHistory, createRouter } from 'vue-router'
import { afterEach, describe, expect, it, vi } from 'vitest'
import NavigationPage from './NavigationPage.vue'
import navigation from '../navigationCatalog.json'

let wrapper
let router

async function setup(path = '/navigation') {
  router = createRouter({ history: createMemoryHistory(), routes: [{ path: '/:pathMatch(.*)*', component: NavigationPage }] })
  await router.push(path)
  await router.isReady()
  wrapper = mount(NavigationPage, { global: { plugins: [router] } })
  await flushPromises()
}

afterEach(() => {
  wrapper?.unmount()
  vi.restoreAllMocks()
})

describe('navigation app store', () => {
  it('uses the synchronized twelve groups and 120 official links', () => {
    expect(navigation.groups).toHaveLength(12)
    expect(navigation.groups.reduce((sum, group) => sum + group.items.length, 0)).toBe(120)
  })

  it('renders every entry as a new-tab external official link', async () => {
    await setup()
    const cards = wrapper.findAll('.app-card')
    expect(cards).toHaveLength(120)
    expect(wrapper.find('h1').text()).toBe('软件商店')
    expect(cards.every(card => card.attributes('href').startsWith('https://') && card.attributes('target') === '_blank' && card.attributes('rel') === 'noopener noreferrer')).toBe(true)
    expect(cards.find(card => card.text().includes('ChatGPT')).attributes('href')).toBe('https://chatgpt.com')
    expect(cards.find(card => card.text().includes('Epic Games')).attributes('href')).toBe('https://store.epicgames.com')
  })

  it('filters by the left category and keeps its hash deep link', async () => {
    await setup()
    const category = wrapper.findAll('.store__cat').find(button => button.text().includes('AI 编程'))
    await category.trigger('click')
    await flushPromises()
    expect(wrapper.findAll('.store__section')).toHaveLength(1)
    expect(wrapper.find('.store__section h2').text()).toContain('AI 编程')
    expect(wrapper.findAll('.app-card')).toHaveLength(9)
    expect(router.currentRoute.value.hash).toBe('#ai-code')
  })

  it('searches names and descriptions and provides an empty state', async () => {
    await setup()
    const search = wrapper.get('input[type="search"]')
    await search.setValue('Reddit')
    expect(wrapper.findAll('.app-card')).toHaveLength(1)
    expect(wrapper.get('.app-card').attributes('href')).toBe('https://www.reddit.com')
    await search.setValue('definitely-not-a-product')
    expect(wrapper.findAll('.app-card')).toHaveLength(0)
    expect(wrapper.get('[role="status"][class="store__empty"]').text()).toContain('没有匹配')
  })

  it('opens a hash deep link directly on the matching group', async () => {
    await setup('/useradmin/navigation#game')
    expect(wrapper.findAll('.store__section')).toHaveLength(1)
    expect(wrapper.find('.store__section h2').text()).toContain('游戏平台')
    expect(wrapper.findAll('.app-card')).toHaveLength(6)
  })
})
