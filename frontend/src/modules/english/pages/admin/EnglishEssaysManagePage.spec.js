import { flushPromises, mount } from '@vue/test-utils'
import { afterEach, expect, it, vi } from 'vitest'
import EnglishEssaysManagePage from './EnglishEssaysManagePage.vue'

const api = vi.hoisted(() => ({ list: vi.fn(), publish: vi.fn(), remove: vi.fn() }))
vi.mock('../../api/englishRwApi', () => ({ listAdminWriting: api.list, publishWriting: api.publish, deleteAdminWriting: api.remove }))
vi.mock('../../../account/stores/authStore', () => ({ useAuthStore: () => ({ hasPermission: () => true }) }))
vi.mock('../../../../shared/viewMode', () => ({ accountPath: path => '/useradmin' + path }))

let wrapper
const article = { id: '9', title: 'Essay title', summary: 'Essay summary', state: 'COMPLETED', visibility: 'PRIVATE', rowVersion: 3 }

afterEach(() => { wrapper?.unmount(); vi.clearAllMocks() })

it('lists essays and connects edit, publish and archive actions to administrator APIs', async () => {
  api.list.mockResolvedValue({ items: [article], total: 1 })
  api.publish.mockResolvedValue({ ...article, visibility: 'PUBLIC', rowVersion: 4 })
  api.remove.mockResolvedValue(undefined)
  wrapper = mount(EnglishEssaysManagePage, { global: { stubs: {
    RouterLink: { props: ['to'], template: '<a :href="to"><slot /></a>' },
    PublicSelect: true,
    PublicPagination: true,
  } } })
  await flushPromises()
  expect(wrapper.text()).toContain('Essay title')
  expect(wrapper.find('a[href="/useradmin/english/manage/essays/new"]').exists()).toBe(true)
  expect(wrapper.find('a[href="/useradmin/english/manage/essays/9/edit"]').exists()).toBe(true)

  await wrapper.findAll('button').find(button => button.text() === '发布').trigger('click')
  await flushPromises()
  expect(api.publish).toHaveBeenCalledWith('9', 3, true)

  await wrapper.findAll('button').find(button => button.text() === '归档').trigger('click')
  await wrapper.findAll('button').find(button => button.text() === '确认归档').trigger('click')
  await flushPromises()
  expect(api.remove).toHaveBeenCalledWith('9')
})
