/**
 * EnglishDocumentsManagePage.spec.js：英语学习模块的自动化测试。
 * 职责范围：文档、词汇、语法、阅读听力及复习记录。
 * 使用模拟接口、固定输入或组件挂载验证行为，测试标题与断言说明期望结果。
 * 主要依赖：@vue/test-utils、vitest、./EnglishDocumentsManagePage.vue。
 * 验证场景：世界文章管理页的二级分类筛选、文章卡片展示与删除确认。
 */

import { mount, flushPromises } from '@vue/test-utils'
import { beforeEach, expect, it, vi } from 'vitest'
import EnglishDocumentsManagePage from './EnglishDocumentsManagePage.vue'
import { deleteReading } from '../../api/englishApi'
const listReading = vi.hoisted(() => vi.fn())
const getTaxonomy = vi.hoisted(() => vi.fn())
vi.mock('../../api/englishApi', () => ({ listReading, deleteReading: vi.fn(), setReadingPublished: vi.fn() }))
vi.mock('../../api/englishRwApi', () => ({ getTaxonomy }))
vi.mock('../../../../shared/viewMode', () => ({ accountPath: path => '/useradmin' + path }))

beforeEach(() => {
  listReading.mockReset()
  getTaxonomy.mockReset()
  getTaxonomy.mockResolvedValue([
    {
      id: '10', dimension: 'TOPIC', parentId: null, name: '自然科学', nameEn: 'Natural Sciences', enabled: true, sortOrder: 1,
      children: [
        { id: '11', dimension: 'TOPIC', parentId: '10', name: '物理学', nameEn: 'Physics', enabled: true, children: [] },
        { id: '12', dimension: 'TOPIC', parentId: '10', name: '生物学', nameEn: 'Biology', enabled: true, children: [] },
      ],
    },
    { id: '20', dimension: 'TOPIC', parentId: null, name: '文化与传统', nameEn: 'Culture and Traditions', enabled: true, sortOrder: 2, children: [] },
  ])
})

it('keeps world management, taxonomy and its specific editor without old writing types or level badges', async () => {
  listReading.mockResolvedValue({ items: [{ id: '1', title: 'Reading title', summary: 'Reading summary', publishStatus: 'DRAFT', cefrLevel: 'C2', difficultyLevel: 3 }], total: 1 })
  const wrapper = mount(EnglishDocumentsManagePage, { global: { stubs: { RouterLink: { props: ['to'], template: '<a :href="to"><slot /></a>' } } } })
  await flushPromises(); await flushPromises()
  expect(wrapper.text()).toContain('Reading title'); expect(wrapper.text()).not.toContain('C2'); expect(wrapper.text()).not.toContain('难度'); expect(wrapper.text()).not.toContain('写作素材'); expect(wrapper.find('a[href="/useradmin/english/manage/editor/world/new"]').exists()).toBe(true); expect(wrapper.find('a[href="/useradmin/english/manage/taxonomy"]').exists()).toBe(true); expect(wrapper.find('a[href="/useradmin/english/manage/editor/world/1"]').exists()).toBe(true); wrapper.unmount()
})

it('shows the two-level world category hierarchy with counts and filters by root and topic', async () => {
  const items = [
    { id: '1', title: 'Quantum Notes', summary: 'Physics article', publishStatus: 'DRAFT', primaryTopicId: '11', otherTopicIds: [] },
    { id: '2', title: 'Culture Piece', summary: 'Culture article', publishStatus: 'PUBLISHED', primaryTopicId: '20', otherTopicIds: [] },
  ]
  listReading.mockResolvedValue({ items, total: 2, page: 1, size: 20, totalPages: 1 })
  const wrapper = mount(EnglishDocumentsManagePage, { global: { stubs: { RouterLink: { props: ['to'], template: '<a :href="to"><slot /></a>' } } } })
  await flushPromises(); await flushPromises()
  const chips = () => wrapper.findAll('.english-docs-admin__chip')
  const rootButton = chips().find(button => button.text().startsWith('自然科学'))
  expect(rootButton).toBeTruthy()
  expect(rootButton.text()).toContain('1')
  expect(wrapper.text()).toContain('选择一级分类后，可继续筛选主题')
  await rootButton.trigger('click'); await flushPromises()
  expect(listReading).toHaveBeenLastCalledWith(expect.objectContaining({ topicId: '10', page: 1, size: 20 }), true)
  expect(wrapper.find('.english-docs-admin__toolbar h2').text()).toBe('自然科学')
  const childButton = chips().find(button => button.text().startsWith('物理学'))
  expect(childButton).toBeTruthy()
  expect(childButton.text()).toContain('1')
  await childButton.trigger('click'); await flushPromises()
  expect(listReading).toHaveBeenLastCalledWith(expect.objectContaining({ topicId: '11', page: 1, size: 20 }), true)
  expect(wrapper.find('.english-docs-admin__toolbar h2').text()).toBe('物理学')
  expect(wrapper.text()).toContain('自然科学 / 物理学')
  wrapper.unmount()
})

it('requires in-page confirmation before deleting a world article', async () => {
  listReading.mockResolvedValue({ items: [{ id: '1', title: 'World article', summary: 'Summary', publishStatus: 'DRAFT' }], total: 1 }); deleteReading.mockResolvedValue({})
  const wrapper = mount(EnglishDocumentsManagePage, { global: { stubs: { RouterLink: { props: ['to'], template: '<a :href="to"><slot /></a>' } } } })
  await flushPromises(); await flushPromises(); await wrapper.find('.english-docs-admin__delete').trigger('click'); expect(deleteReading).not.toHaveBeenCalled(); expect(wrapper.text()).toContain('确定删除「World article」')
  const confirm = wrapper.findAll('button').find(button => button.text() === '确认删除'); await confirm.trigger('click'); await flushPromises(); expect(deleteReading).toHaveBeenCalledWith('1'); wrapper.unmount()
})