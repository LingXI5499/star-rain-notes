import { flushPromises, mount } from '@vue/test-utils'
import { createMemoryHistory, createRouter } from 'vue-router'
import { afterEach, describe, expect, it, vi } from 'vitest'
import PromptDetailPage from './PromptDetailPage.vue'

let wrapper
let router
const clipboard = { writeText: vi.fn() }

async function setup(path) {
  router = createRouter({
    history: createMemoryHistory(),
    routes: [
      { path: '/prompts', component: { template: '<div />' } },
      { path: '/prompts/:slug', component: PromptDetailPage },
      { path: '/:pathMatch(.*)*', component: { template: '<div />' } },
    ],
  })
  await router.push(path)
  await router.isReady()
  wrapper = mount(PromptDetailPage, { global: { plugins: [router] }, attachTo: document.body })
  await vi.waitFor(() => {
    expect(wrapper.find('.prompt-detail, .prompt-detail-state.is-error').exists()).toBe(true)
  }, { timeout: 4000 })
  await flushPromises()
  return wrapper
}

afterEach(() => {
  wrapper?.unmount()
  document.body.innerHTML = ''
  vi.restoreAllMocks()
  vi.clearAllMocks()
  sessionStorage.clear()
  Object.defineProperty(navigator, 'clipboard', { value: undefined, configurable: true })
})

describe('prompt detail page', () => {
  it('loads a template, renders variable form, draft preview and disables generated copy until valid', async () => {
    await setup('/prompts/sql-optimization')
    expect(wrapper.find('h1').text()).toBe('SQL 性能优化分析')
    expect(wrapper.text()).toContain('V1.0.0')
    expect(wrapper.text()).toContain('待验证')
    expect(wrapper.find('.prompt-form').exists()).toBe(true)
    expect(wrapper.findAll('.prompt-form__field').length).toBe(3)
    const preview = wrapper.get('.prompt-preview__text').text()
    expect(preview).toContain('数据库类型：MySQL')
    expect(preview).toContain('【待填写：原始 SQL】')
    expect(preview).toContain('未提供，请说明缺少的证据与获取方式。')
    const buttons = wrapper.findAll('.prompt-preview__actions button')
    const generated = buttons.find(button => button.text() === '复制生成提示词')
    expect(generated.attributes('disabled')).toBeDefined()
    const raw = buttons.find(button => button.text() === '复制原始')
    expect(raw.attributes('disabled')).toBeUndefined()
  })

  it('validates and renders variables safely, keeping special characters literal', async () => {
    Object.defineProperty(navigator, 'clipboard', { value: clipboard, configurable: true })
    clipboard.writeText.mockResolvedValue(undefined)
    await setup('/prompts/sql-optimization')
    const sql = 'SELECT "$& $1 \\\\ {{database}} <script>alert(1)</script> 😀\n  FROM t'
    await wrapper.get('#prompt-var-database').setValue('PostgreSQL')
    await wrapper.get('#prompt-var-sql').setValue(sql)
    await flushPromises()
    const preview = wrapper.get('.prompt-preview__text').text()
    expect(preview).toContain('数据库类型：PostgreSQL')
    expect(preview).toContain(sql)
    expect(preview).toContain('{{database}}')
    expect(preview).toContain('未提供，请说明缺少的证据与获取方式。')
    expect(wrapper.find('.prompt-form__error').exists()).toBe(false)
    const generated = wrapper.findAll('.prompt-preview__actions button').find(button => button.text() === '复制生成提示词')
    expect(generated.attributes('disabled')).toBeUndefined()
    await generated.trigger('click')
    await vi.waitFor(() => expect(clipboard.writeText).toHaveBeenCalledTimes(1))
    // 复制内容必须与预览区展示的文本一致（测试环境的 textContent 可能缺少紧随文本节点的换行归一化）
    expect(clipboard.writeText.mock.calls[0][0].trimEnd()).toBe(preview.trimEnd())
  })

  it('fills examples and clears back to defaults; shows required error when cleared', async () => {
    await setup('/prompts/sql-optimization')
    await wrapper.get('.prompt-form__example').trigger('click')
    await flushPromises()
    expect(wrapper.get('#prompt-var-sql').element.value).toBe('SELECT * FROM employee WHERE department_id = 10;')
    expect(wrapper.get('.prompt-preview__text').text()).toContain('SELECT * FROM employee')
    await wrapper.get('.prompt-form__clear').trigger('click')
    await flushPromises()
    expect(wrapper.get('#prompt-var-sql').element.value).toBe('')
    expect(wrapper.get('.prompt-form__error').text()).toContain('原始 SQL为必填项')
  })

  it('renders prompt-type resources without a variable form and copies the raw body', async () => {
    Object.defineProperty(navigator, 'clipboard', { value: clipboard, configurable: true })
    clipboard.writeText.mockResolvedValue(undefined)
    await setup('/prompts/history-cause-analysis')
    expect(wrapper.find('h1').text()).toBe('历史事件因果分析')
    expect(wrapper.find('.prompt-form').exists()).toBe(false)
    expect(wrapper.get('.prompt-preview__text').text()).toContain('历史事件因果分析')
    const copy = wrapper.findAll('.prompt-preview__actions button').find(button => button.text() === '复制原始提示词')
    await copy.trigger('click')
    await vi.waitFor(() => expect(clipboard.writeText).toHaveBeenCalledTimes(1))
    expect(clipboard.writeText.mock.calls[0][0]).toContain('你是一名严谨的历史研究助理')
  })

  it('shows an explicit not-found state for unpublished or unknown slugs and links back to the library', async () => {
    await setup('/prompts/not-a-real-template')
    expect(wrapper.get('h1').text()).toContain('模板不存在或尚未发布')
    expect(wrapper.get('.prompt-detail-state__link').attributes('href')).toBe('/prompts')
    expect(wrapper.find('.prompt-preview').exists()).toBe(false)
  })

  it('uses a stored internal list path for the back link and ignores untrusted values', async () => {
    sessionStorage.setItem('star-rain-prompts-return', '/prompts?category=software&page=2')
    await setup('/prompts/sql-optimization')
    expect(wrapper.get('.prompt-detail__back').attributes('href')).toBe('/prompts?category=software&page=2')
    wrapper.unmount()
    sessionStorage.setItem('star-rain-prompts-return', 'https://evil.example/phish')
    await setup('/prompts/sql-optimization')
    expect(wrapper.get('.prompt-detail__back').attributes('href')).toBe('/prompts')
  })

  it('links only validated related tutorials and tools', async () => {
    await setup('/prompts/sql-optimization')
    const related = wrapper.get('.prompt-related')
    expect(related.text()).toContain('MySQL 核心手册')
    expect(related.find('a[href="/tutorials/mysql"]').exists()).toBe(true)
    expect(related.find('a[href="/tutorials/postgresql/ch-04"]').exists()).toBe(true)
  })
})
