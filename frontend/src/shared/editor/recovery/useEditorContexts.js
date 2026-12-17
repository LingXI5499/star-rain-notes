import { useAuthStore } from '../../../modules/account/stores/authStore'

/** Called by business owners, with explicit document and field. */
export function useEditorContexts(module) {
  const auth = useAuthStore()
  return (documentId, field, serverVersion, baseline = '') => ({
    accountId: auth.currentUser?.id,
    module,
    documentId: String(documentId || 'new'),
    field,
    serverVersion,
    baseline,
  })
}
