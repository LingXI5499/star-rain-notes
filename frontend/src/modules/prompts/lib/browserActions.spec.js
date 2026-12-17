import { afterEach, describe, expect, it, vi } from 'vitest'
import { copyText, downloadMarkdown } from './browserActions.js'
import { readReturnPath, saveReturnPath } from './returnPath.js'

afterEach(() => {
  sessionStorage.clear()
  vi.restoreAllMocks()
  Object.defineProperty(navigator, 'clipboard', { value: undefined, configurable: true })
})

describe('browser actions', () => {
  it('copies plain text through the Clipboard API', async () => {
    const writeText = vi.fn().mockResolvedValue(undefined)
    Object.defineProperty(navigator, 'clipboard', { value: { writeText }, configurable: true })
    const result = await copyText('hello {{key}} $&')
    expect(result).toEqual({ ok: true })
    expect(writeText).toHaveBeenCalledWith('hello {{key}} $&')
  })

  it('reports failure when clipboard is missing or denied', async () => {
    expect((await copyText('x')).code).toBe('COPY_DENIED')
    Object.defineProperty(navigator, 'clipboard', { value: { writeText: vi.fn().mockRejectedValue(new Error('denied')) }, configurable: true })
    const denied = await copyText('x')
    expect(denied.ok).toBe(false)
    expect(denied.code).toBe('COPY_DENIED')
  })

  it('downloads UTF-8 markdown with safe file names for raw and rendered variants', () => {
    const created = []
    const revoked = []
    URL.createObjectURL = vi.fn((blob) => { created.push(blob); return 'blob:mock-url' })
    URL.revokeObjectURL = vi.fn((url) => { revoked.push(url) })
    const click = vi.spyOn(HTMLAnchorElement.prototype, 'click').mockImplementation(function () { created.push({ filename: this.download, href: this.href }) })

    const raw = downloadMarkdown('sql-optimization', '# 标题\n{{database}}', 'raw')
    expect(raw).toEqual({ ok: true, filename: 'sql-optimization.md' })
    expect(created[1]).toMatchObject({ filename: 'sql-optimization.md', href: 'blob:mock-url' })
    expect(created[0].type).toBe('text/markdown;charset=utf-8')

    const rendered = downloadMarkdown('../bad slug', 'filled', 'rendered')
    expect(rendered).toEqual({ ok: true, filename: 'prompt-filled.md' })
    expect(click).toHaveBeenCalledTimes(2)
  })

  it('only remembers internal prompt list paths', () => {
    saveReturnPath('/prompts?q=SQL&page=2')
    expect(readReturnPath('/prompts')).toBe('/prompts?q=SQL&page=2')
    saveReturnPath('https://evil.example/prompts')
    expect(readReturnPath('/prompts')).toBe('/prompts?q=SQL&page=2')
    saveReturnPath('/prompts/../../admin')
    expect(readReturnPath('/prompts')).toBe('/prompts?q=SQL&page=2')
    saveReturnPath('/useradmin/prompts?category=ai')
    expect(readReturnPath('/prompts')).toBe('/useradmin/prompts?category=ai')
  })
})
