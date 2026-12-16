/**
 * MarkdownEditor.spec.js：跨模块基础模块的自动化测试。
 * 职责范围：路由、应用装配、共享组件或样式能力。
 * 使用模拟接口、固定输入或组件挂载验证行为，测试标题与断言说明期望结果。
 * 主要依赖：vitest、@vue/test-utils、pinia、../../modules/account/stores/authStore、./MarkdownEditor.vue、../../modules/blog/components/admin/MarkdownEditor.vue。
 * 阅读入口：editor（editor的处理函数）；transfer（transfer的处理函数）。
 * 验证场景：shared Markdown editor；keeps the legacy blog import pointing to the same editor；uploads pasted and dropped images once each and inserts registered media URLs；does not insert into another document after an upload finishes late；keeps the document untouched on upload failure and on unmount。
 */

import { beforeEach, describe, expect, it, vi } from 'vitest'
import { flushPromises, mount } from '@vue/test-utils'
import { createPinia, setActivePinia } from 'pinia'
import { useAuthStore } from '../../modules/account/stores/authStore'
const state = vi.hoisted(() => ({ options: null, insert: vi.fn(), upload: vi.fn(), prepare:vi.fn(), remote:vi.fn(),read:vi.fn(),write:vi.fn(),editor:null }))
vi.mock('../../modules/media/api/mediaApi', () => ({ uploadMedia: state.upload, getMedia: vi.fn(), prepareEditorImage:state.prepare, importEditorImage:state.remote }))
vi.mock('../markdown/mathJax', () => ({ prepareMathJax: vi.fn().mockResolvedValue(undefined) }))
vi.mock('vditor', () => ({ default: class {
  constructor(host, options) { state.editor=this;state.options = options; this.value = options.value; host.innerHTML = '<div contenteditable="true"><p>原文</p></div>' }
  getValue() { state.read();return this.value }
  setValue(value) { state.write(value);this.value = value }
  setTheme() {}
  disabled() {}
  enable() {}
  insertMD(value) { state.insert(value) }
  destroy() {}
} }))
import MarkdownEditor from './MarkdownEditor.vue'
import LegacyMarkdownEditor from '../../modules/blog/components/admin/MarkdownEditor.vue'

describe('shared Markdown editor', () => {
  beforeEach(() => { vi.clearAllMocks();localStorage.clear(); state.options = null; setActivePinia(createPinia()); useAuthStore().currentUser = { permissions: ['media:upload'] } })
  it('accepts an explicit null database body without breaking page rendering', async () => {
    const wrapper=mount(MarkdownEditor,{props:{modelValue:null},attachTo:document.body})
    await flushPromises()
    await vi.waitFor(()=>expect(state.options).toBeTruthy())
    expect(state.options.value).toBe('')
    wrapper.unmount()
  })
  it('keeps the legacy blog import pointing to the same editor', () => {
    expect(LegacyMarkdownEditor).toBe(MarkdownEditor)
  })
  it('renders normally when an optional Markdown field is null', async () => {
    const wrapper = mount(MarkdownEditor, { props: { modelValue: null }, attachTo: document.body })
    await vi.waitFor(() => expect(state.options).toBeTruthy())
    state.options.after()
    await flushPromises()
    expect(state.options.value).toBe('')
    expect(wrapper.find('[contenteditable]').exists()).toBe(true)
    wrapper.unmount()
  })
  it('moves the same editor for fullscreen and releases page state on unmount', async () => {
    const wrapper = await editor()
    await flushPromises()
    const original = wrapper.find('[contenteditable]').element
    await wrapper.find('.editor-menubar__fullscreen').trigger('click')
    await flushPromises()
    expect(document.querySelector('.markdown-editor--fullscreen [contenteditable]')).toBe(original)
    expect(document.documentElement.classList.contains('is-vditor-fullscreen')).toBe(true)
    wrapper.unmount()
    expect(document.querySelector('.markdown-editor--fullscreen')).toBeNull()
    expect(document.documentElement.classList.contains('is-vditor-fullscreen')).toBe(false)
  })
  /**
   * editor的处理函数。
   * 主要协作：mount、.toBeTruthy、state.options.after。
   * @returns {Promise} 异步处理结果；请求或校验失败时由 Promise 的拒绝路径报告。
   */
  async function editor(props={}) {
    const wrapper = mount(MarkdownEditor, { props: { modelValue: '原文',...props }, attachTo: document.body })
    await vi.waitFor(() => expect(state.options).toBeTruthy())
    state.options.after()
    return wrapper
  }
  /**
   * transfer的处理函数。
   * 主要协作：Object.defineProperty、.element.dispatchEvent、wrapper.find。
   * @param wrapper wrapper；默认值、解构字段与可选参数见函数签名。
   * @param type 类型；默认值、解构字段与可选参数见函数签名。
   * @param files files；默认值、解构字段与可选参数见函数签名。
   * @returns 本函数计算或组装的结果，具体结构由返回表达式定义。
   */
  function transfer(wrapper, type, files) {
    const event = new Event(type, { bubbles: true, cancelable: true })
    Object.defineProperty(event, type === 'paste' ? 'clipboardData' : 'dataTransfer', { value: { files } })
    wrapper.find('[contenteditable]').element.dispatchEvent(event)
    return event
  }
  it('hides the outline by default for English and toggles it without rebuilding the editor',async()=>{
    const wrapper=await editor({outlineDefault:false,editorContext:{accountId:1,module:'english-writing',field:'bodyMarkdown'}})
    const original=wrapper.get('[contenteditable]').element
    expect(wrapper.find('[aria-label="文档大纲"]').exists()).toBe(false)
    await wrapper.get('.editor-menubar__outline').trigger('click');await flushPromises()
    expect(wrapper.get('[aria-label="文档大纲"]').exists()).toBe(true)
    expect(wrapper.get('.editor-menubar__outline').attributes('aria-pressed')).toBe('true')
    await wrapper.get('[aria-label="文档大纲"] [aria-label="隐藏大纲"]').trigger('click');await flushPromises()
    expect(wrapper.find('[aria-label="文档大纲"]').exists()).toBe(false);expect(wrapper.get('[contenteditable]').element).toBe(original);expect(wrapper.vm.getMarkdown()).toBe('原文')
    wrapper.unmount()
  })
  it('keeps the general editor outline available by default',async()=>{const wrapper=await editor();expect(wrapper.find('[aria-label="文档大纲"]').exists()).toBe(true);wrapper.unmount()})
  it('does not convert the whole editor DOM again when its input is echoed by v-model',async()=>{
    const wrapper=await editor({outlineDefault:false});state.read.mockClear();state.write.mockClear();state.editor.value='Typed immediately';state.options.input('Typed immediately');await wrapper.setProps({modelValue:'Typed immediately'})
    expect(state.read).not.toHaveBeenCalled();expect(state.write).not.toHaveBeenCalled();expect(wrapper.vm.getMarkdown()).toBe('Typed immediately');wrapper.unmount()
  })
  it('does not persist document content to a browser draft database or expose recovery menus',async()=>{
    const open=vi.fn();vi.stubGlobal('indexedDB',{open})
    const wrapper=await editor({outlineDefault:false,editorContext:{accountId:1,module:'blog',documentId:'2',field:'bodyMarkdown'}})
    try{
      vi.useFakeTimers();state.editor.value='Only server drafts';state.options.input('Only server drafts');await wrapper.setProps({modelValue:'Only server drafts'});await vi.advanceTimersByTimeAsync(2000)
      expect(open).not.toHaveBeenCalled();expect(wrapper.find('.editor-recovery').exists()).toBe(false)
      await wrapper.find('[data-group=file]').trigger('click');expect(document.querySelector('[role=menu]').textContent).not.toContain('恢复')
    }finally{wrapper.unmount();vi.useRealTimers();vi.unstubAllGlobals()}
  })
  it('uploads pasted and dropped images once each and inserts registered media URLs', async () => {
    state.upload.mockResolvedValue({ originalName: '截图.png', contentUrl: '/api/media/assets/19/content' })
    const wrapper = await editor()
    for (const type of ['paste', 'drop']) {
      const file = new File(['PNG'], '截图.png', { type: 'image/png' })
      expect(transfer(wrapper, type, [file]).defaultPrevented).toBe(true)
      await flushPromises()
      expect(state.upload).toHaveBeenLastCalledWith(file, 'PUBLIC', expect.objectContaining({ signal: expect.any(AbortSignal) }))
    }
    expect(state.upload).toHaveBeenCalledTimes(2)
    expect(state.insert).toHaveBeenCalledTimes(2)
    expect(state.insert.mock.calls[0][0]).toContain('/api/media/assets/19/content')
    expect(wrapper.text()).toContain('加入媒体库')
    wrapper.unmount()
  })
  it('does not insert into another document after an upload finishes late', async () => {
    let resolve
    state.upload.mockReturnValue(new Promise(done => { resolve = done }))
    const wrapper = await editor()
    transfer(wrapper, 'paste', [new File(['PNG'], 'late.png')])
    await wrapper.setProps({ modelValue: '另一篇正文' })
    resolve({ originalName: 'late.png', contentUrl: '/api/media/assets/20/content' })
    await flushPromises()
    expect(state.insert).not.toHaveBeenCalled()
    wrapper.unmount()
  })
  it('aborts an old upload on a context switch even when both fields have identical text', async () => {
    let resolve
    state.upload.mockReturnValue(new Promise(done => { resolve = done }))
    const wrapper = await editor()
    await wrapper.setProps({editorContext:{accountId:1,module:'blog',documentId:'A',field:'body',baseline:'原文'}})
    transfer(wrapper,'paste',[new File(['PNG'],'late.png')])
    await wrapper.setProps({editorContext:{accountId:1,module:'blog',documentId:'B',field:'body',baseline:'原文'}})
    expect(state.upload.mock.calls[0][2].signal.aborted).toBe(true)
    resolve({originalName:'late.png',contentUrl:'/api/media/assets/20/content'});await flushPromises()
    expect(state.insert).not.toHaveBeenCalled();wrapper.unmount()
  })
  it('does not insert an upload that finishes after the document becomes read-only',async()=>{
    let resolve
    state.upload.mockReturnValue(new Promise(done=>{resolve=done}))
    const wrapper=await editor()
    transfer(wrapper,'paste',[new File(['PNG'],'late.png')])
    await wrapper.setProps({readOnly:true})
    resolve({originalName:'late.png',contentUrl:'/api/media/assets/21/content'})
    await flushPromises()
    expect(state.insert).not.toHaveBeenCalled()
    wrapper.unmount()
  })
  it('keeps the document untouched on upload failure and on unmount', async () => {
    state.upload.mockRejectedValue({ response: { status: 500, data: { code: 'MEDIA_STORAGE_WRITE_FAILED' } } })
    const wrapper = await editor()
    transfer(wrapper, 'paste', [new File(['PNG'], 'fail.png')])
    await flushPromises()
    expect(wrapper.find('[role="alert"]').text()).toContain('目录无法写入')
    expect(state.insert).not.toHaveBeenCalled()
    let resolve
    state.upload.mockReturnValue(new Promise(done => { resolve = done }))
    transfer(wrapper, 'drop', [new File(['PNG'], 'late.png')])
    wrapper.unmount()
    resolve({ originalName: 'late.png', contentUrl: '/api/media/assets/20/content' })
    await flushPromises()
    expect(state.insert).not.toHaveBeenCalled()
  })
  it('does not offer uploads or send files without media permission', async () => {
    useAuthStore().currentUser = { permissions: [] }
    const wrapper = await editor()
    expect(state.options.toolbar.some(item => item.name === 'image-upload')).toBe(false)
    transfer(wrapper, 'paste', [new File(['PNG'], 'private.png')])
    await flushPromises()
    expect(state.upload).not.toHaveBeenCalled()
    expect(state.insert).not.toHaveBeenCalled()
    expect(wrapper.text()).toContain('没有媒体上传权限')
    wrapper.unmount()
  })
  it('reuses and releases the same outside listener over a hundred table openings', async () => {
    const add = vi.spyOn(document, 'addEventListener'), remove = vi.spyOn(document, 'removeEventListener')
    const wrapper = await editor()
    for (let index = 0; index < 100; index++) {
      state.options.toolbar.find(item => item.name === 'table-size').click()
      await flushPromises()
      document.body.dispatchEvent(new Event('pointerdown', { bubbles: true }))
      await flushPromises()
    }
    wrapper.unmount()
    for (const [event, handler] of add.mock.calls.filter(([name]) => name === 'pointerdown')) expect(remove.mock.calls.some(([name, callback]) => name === event && callback === handler)).toBe(true)
    add.mockRestore(); remove.mockRestore()
  })
})
