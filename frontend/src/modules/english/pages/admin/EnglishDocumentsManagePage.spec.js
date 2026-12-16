/**
 * EnglishDocumentsManagePage.spec.js：英语学习模块的自动化测试。
 * 职责范围：文档、词汇、语法、阅读听力及复习记录。
 * 使用模拟接口、固定输入或组件挂载验证行为，测试标题与断言说明期望结果。
 * 主要依赖：@vue/test-utils、vitest、./EnglishDocumentsManagePage.vue。
 * 验证场景：keeps reading management and its specific editor without old writing types or level badges。
 */

import { mount,flushPromises } from '@vue/test-utils'
import { expect,it,vi } from 'vitest'
import EnglishDocumentsManagePage from './EnglishDocumentsManagePage.vue'
import { deleteReading } from '../../api/englishApi'
const listReading=vi.hoisted(()=>vi.fn())
vi.mock('../../api/englishApi',()=>({listReading,deleteReading:vi.fn(),setReadingPublished:vi.fn()}))
vi.mock('../../../../shared/viewMode',()=>({accountPath:path=>'/useradmin'+path}))
it('keeps world management, taxonomy and its specific editor without old writing types or level badges',async()=>{
 listReading.mockResolvedValue({items:[{id:'1',title:'Reading title',summary:'Reading summary',publishStatus:'DRAFT',cefrLevel:'C2',difficultyLevel:3}],total:1})
 const wrapper=mount(EnglishDocumentsManagePage,{global:{stubs:{RouterLink:{props:['to'],template:'<a :href="to"><slot /></a>'}}}})
 await flushPromises();expect(wrapper.text()).toContain('Reading title');expect(wrapper.text()).not.toContain('C2');expect(wrapper.text()).not.toContain('难度');expect(wrapper.text()).not.toContain('写作素材');expect(wrapper.find('a[href="/useradmin/english/manage/editor/world/new"]').exists()).toBe(true);expect(wrapper.find('a[href="/useradmin/english/manage/taxonomy"]').exists()).toBe(true);expect(wrapper.find('a[href="/useradmin/english/manage/editor/world/1"]').exists()).toBe(true);wrapper.unmount()
})
it('requires in-page confirmation before deleting a world article',async()=>{
 listReading.mockResolvedValue({items:[{id:'1',title:'World article',summary:'Summary',publishStatus:'DRAFT'}],total:1});deleteReading.mockResolvedValue({})
 const wrapper=mount(EnglishDocumentsManagePage,{global:{stubs:{RouterLink:{props:['to'],template:'<a :href="to"><slot /></a>'}}}})
 await flushPromises();await wrapper.find('.english-docs-admin__delete').trigger('click');expect(deleteReading).not.toHaveBeenCalled();expect(wrapper.text()).toContain('确定删除「World article」')
 const confirm=wrapper.findAll('button').find(button=>button.text()==='确认删除');await confirm.trigger('click');await flushPromises();expect(deleteReading).toHaveBeenCalledWith('1');wrapper.unmount()
})
