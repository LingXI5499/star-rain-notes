/**
 * TutorialManagePage.spec.js：教程与学习模块的自动化测试。
 * 职责范围：课程目录、章节版本、审核工作区、阅读进度、知识卡片和答题记录。
 * 使用模拟接口、固定输入或组件挂载验证行为，测试标题与断言说明期望结果。
 * 主要依赖：@vue/test-utils、vue、vitest、./TutorialManagePage.vue、../../api/tutorialApi。
 * 阅读入口：row（行的处理函数）；open（打开当前操作）。
 * 验证场景：bounded tutorial administration；requests one SQL-backed page even with a thousand tutorials；debounces search and resets paging without fetching all pages；ignores a stale result when switching categories quickly；loads the complete lightweight order only on demand and includes hidden-page IDs when sorting。
 */

import { mount, flushPromises } from '@vue/test-utils'
import { reactive } from 'vue'
import { beforeEach, afterEach, describe, expect, it, vi } from 'vitest'
import Page from './TutorialManagePage.vue'
import * as api from '../../api/tutorialApi'
const state = vi.hoisted(() => ({ route: null, replace: vi.fn(), push: vi.fn() }))
vi.mock('vue-router', () => ({ useRoute: () => state.route, useRouter: () => state, RouterLink: true }))
vi.mock('../../../account/stores/authStore', () => ({ useAuthStore: () => ({ hasPermission: () => true }) }))
vi.mock('../../api/tutorialApi', () => Object.fromEntries(['createCategory', 'deleteCategory', 'deleteTutorial', 'listAdminCategories', 'listAdminTutorials', 'listPendingTutorialOperations', 'publishTutorial', 'reorderCategories', 'reorderTutorials', 'updateCategory', 'updateTutorial', 'withdrawTutorial', 'listTutorialOrderItems'].map(name => [name, vi.fn()])))
const wrappers = []
/**
 * 行的处理函数。
 * @param id 当前业务对象的数据库标识；默认值、解构字段与可选参数见函数签名。
 * @param title 标题；默认值、解构字段与可选参数见函数签名。
 * @returns 本函数计算或组装的结果，具体结构由返回表达式定义。
 */
const row = (id, title) => ({ id, title, categoryId: '1', sortOrder: Number(id), publicationStatus: 'PUBLISHED', chapterCount: 1 })
/**
 * 打开当前操作。
 * 主要协作：mount、wrappers.push。
 * @returns 本函数计算或组装的结果，具体结构由返回表达式定义。
 */
const open = () => {
  const wrapper = mount(Page, { global: { stubs: { AdminConfirmDialog: true, PublicPagination: { props: ['page', 'total'], emits: ['change'], template: '<button data-page-two @click="$emit(\'change\', 2)">Page 2</button>' } } } })
  wrappers.push(wrapper); return wrapper
}
beforeEach(() => {
  vi.clearAllMocks(); state.route = reactive({ query: {} })
  api.listAdminCategories.mockResolvedValue([{ id: '1', name: 'One', tutorialCount: 1000, chapterCount: 1200 }, { id: '2', name: 'Two', tutorialCount: 3, chapterCount: 3 }])
  api.listPendingTutorialOperations.mockResolvedValue([])
  api.listAdminTutorials.mockResolvedValue({ items: [row('1', 'First')], total: 1000 })
  api.listTutorialOrderItems.mockResolvedValue([row('1', 'First'), row('2', 'Hidden'), row('3', 'Last')])
  api.reorderTutorials.mockResolvedValue({})
})
afterEach(() => { wrappers.splice(0).forEach(wrapper => wrapper.unmount()); vi.useRealTimers() })
describe('bounded tutorial administration', () => {
  it('requests one SQL-backed page even with a thousand tutorials', async () => {
    const wrapper = open(); await flushPromises()
    expect(api.listAdminTutorials).toHaveBeenCalledOnce()
    expect(api.listAdminTutorials).toHaveBeenLastCalledWith({ page: 1, pageSize: 20, categoryId: '1', keyword: undefined })
    expect(wrapper.text()).toContain('体系共 1200 个章节')
    expect(api.listTutorialOrderItems).not.toHaveBeenCalled()
    await wrapper.find('[data-page-two]').trigger('click'); await flushPromises()
    expect(api.listAdminTutorials).toHaveBeenLastCalledWith({ page: 2, pageSize: 20, categoryId: '1', keyword: undefined })
  })
  it('debounces search and resets paging without fetching all pages', async () => {
    const wrapper = open(); await flushPromises(); vi.useFakeTimers()
    await wrapper.find('input[type="search"]').setValue('J')
    await wrapper.find('input[type="search"]').setValue('Java')
    expect(api.listAdminTutorials).toHaveBeenCalledOnce()
    await vi.advanceTimersByTimeAsync(300); await flushPromises()
    expect(api.listAdminTutorials).toHaveBeenCalledTimes(2)
    expect(api.listAdminTutorials.mock.lastCall[0]).toMatchObject({ page: 1, keyword: 'Java' })
  })
  it('ignores a stale result when switching categories quickly', async () => {
    let oldResolve
    api.listAdminTutorials.mockReturnValueOnce(new Promise(resolve => { oldResolve = resolve }))
      .mockResolvedValueOnce({ items: [{ ...row('2', 'New category result'), categoryId: '2' }], total: 3 })
    const wrapper = open(); await flushPromises()
    await wrapper.findAll('.tutorial-manage__system')[1].trigger('click'); await flushPromises()
    oldResolve({ items: [row('1', 'Stale result')], total: 1000 }); await flushPromises()
    expect(wrapper.text()).toContain('New category result')
    expect(wrapper.text()).not.toContain('Stale result')
  })
  it('loads the complete lightweight order only on demand and includes hidden-page IDs when sorting', async () => {
    const wrapper = open(); await flushPromises()
    const toggle = wrapper.findAll('button').find(button => button.text() === '调整顺序')
    await toggle.trigger('click'); await flushPromises()
    expect(api.listTutorialOrderItems).toHaveBeenCalledWith('1')
    const items = wrapper.findAll('.tutorial-manage__order-item')
    await items[2].trigger('dragstart'); await items[0].trigger('drop'); await flushPromises()
    expect(api.reorderTutorials).toHaveBeenCalledWith('1', ['3', '1', '2'])
  })
  it('allows direct card dragging without entering the separate order workspace',async()=>{
    api.listAdminTutorials.mockResolvedValue({items:[row('1','First'),row('3','Last')],total:3})
    const wrapper=open();await flushPromises();const cards=wrapper.findAll('.tutorial-manage__card'),dataTransfer={setData:vi.fn()}
    expect(cards[0].attributes('draggable')).toBe('true');await cards[0].trigger('dragstart',{dataTransfer});await cards[1].trigger('drop');await flushPromises()
    expect(dataTransfer.setData).toHaveBeenCalledWith('text/plain','1');expect(api.listTutorialOrderItems).toHaveBeenCalledWith('1');expect(api.reorderTutorials).toHaveBeenCalledWith('1',['2','3','1'])
    await cards[0].trigger('click');expect(state.push).not.toHaveBeenCalled()
  })
  it('does not apply a late full-order request to a different category',async()=>{
    let resolve;api.listTutorialOrderItems.mockReturnValueOnce(new Promise(done=>{resolve=done}));api.listAdminTutorials.mockResolvedValue({items:[row('1','First'),row('3','Last')],total:3})
    const wrapper=open();await flushPromises();const cards=wrapper.findAll('.tutorial-manage__card');await cards[0].trigger('dragstart');await cards[1].trigger('drop');await flushPromises()
    await wrapper.findAll('.tutorial-manage__system')[1].trigger('click');await flushPromises();resolve([row('1','First'),row('3','Last')]);await flushPromises();expect(api.reorderTutorials).not.toHaveBeenCalled()
  })
  it('keeps card order unchanged when the reorder API fails',async()=>{
    api.listAdminTutorials.mockResolvedValue({items:[row('1','First'),row('3','Last')],total:3});api.reorderTutorials.mockRejectedValue({response:{status:409,data:{message:'排序保存失败'}}})
    const wrapper=open();await flushPromises();const cards=wrapper.findAll('.tutorial-manage__card');await cards[0].trigger('dragstart');await cards[1].trigger('drop');await flushPromises()
    expect(wrapper.get('[role=alert]').text()).toContain('排序保存失败');expect(wrapper.findAll('.tutorial-manage__card h3').map(item=>item.text())).toEqual(['First','Last'])
  })
})
