import {mount,flushPromises} from '@vue/test-utils'
import {createRouter,createMemoryHistory} from 'vue-router'
import {afterEach,beforeEach,expect,it,vi} from 'vitest'
import Page from './PortfolioManagePage.vue'
import PublicPagination from '../../../../shared/ui/PublicPagination.vue'
const api=vi.hoisted(()=>({listAdminWorks:vi.fn(),getWorkTaxonomy:vi.fn(),deleteWork:vi.fn(),publishWork:vi.fn(),withdrawWork:vi.fn(),restoreWork:vi.fn()}))
vi.mock('../../api/portfolioApi',()=>api)
let wrapper,router
const row={id:'1',slug:'rain',title:'作品',status:'DRAFT',workType:'SOFTWARE'}
beforeEach(()=>{vi.clearAllMocks();api.getWorkTaxonomy.mockResolvedValue({categories:[]});api.listAdminWorks.mockResolvedValue({items:[row],total:1})})
afterEach(()=>wrapper?.unmount())
async function open(query=''){
 router=createRouter({history:createMemoryHistory(),routes:[{path:'/portfolio/manage',component:Page},{path:'/portfolio/editor/:id',component:{template:'<p>编辑作品</p>'}}]});await router.push('/portfolio/manage'+query)
 wrapper=mount(Page,{global:{plugins:[router],stubs:{AppConfirmDialog:{setup(_,{expose}){expose({ask:async()=>true})},template:'<div/>'}}}});await flushPromises()
}
it('always shows pagination, including a single page',async()=>{await open();expect(wrapper.get('[aria-label="作品管理分页"]').text()).toContain('共 1 件作品');expect(wrapper.get('[aria-label="下一页"]').attributes('disabled')).toBeDefined()})
it('passes restored filters and paging to the server',async()=>{api.listAdminWorks.mockResolvedValue({items:[row],total:35});await open('?page=2&pageSize=10&categoryId=7&status=DRAFT&q=rain');expect(api.listAdminWorks).toHaveBeenLastCalledWith(expect.objectContaining({page:2,pageSize:10,categoryId:'7',status:'DRAFT',q:'rain'}))})
it('keeps filters while changing the page size and returns to the first page',async()=>{api.listAdminWorks.mockResolvedValue({items:[row],total:35});await open('?page=2&status=DRAFT');wrapper.findComponent(PublicPagination).vm.$emit('page-size',10);await flushPromises();expect(api.listAdminWorks).toHaveBeenLastCalledWith(expect.objectContaining({page:1,pageSize:10,status:'DRAFT'}))})
it('navigates when a work card is clicked',async()=>{await open();await wrapper.get('.portfolio-card').trigger('click');await flushPromises();expect(router.currentRoute.value.path).toBe('/portfolio/editor/1')})
it('falls back from an empty last page after deletion',async()=>{api.listAdminWorks.mockResolvedValue({items:[row],total:21});await open('?page=2');api.listAdminWorks.mockResolvedValue({items:[],total:20});await wrapper.findAll('button').find(button=>button.text()==='删除').trigger('click');await flushPromises();expect(api.deleteWork).toHaveBeenCalledWith('1');expect(api.listAdminWorks).toHaveBeenLastCalledWith(expect.objectContaining({page:1}))})
