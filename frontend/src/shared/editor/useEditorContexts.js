import { useAuthStore } from '../../modules/account/stores/authStore'

/** Document identity and server version for selection, uploads and import/export. No content storage. */
export function useEditorContexts(module) {
  const auth=useAuthStore(),newDocuments=new Map()
  return (documentId,field,serverVersion,baseline='',scope='')=>{
    const accountId=auth.currentUser?.id,slot=`${accountId}:${scope}:${field}`
    let id=documentId
    if(id==null || id==='' || id==='new'){
      if(!newDocuments.has(slot))newDocuments.set(slot,`new:${crypto.randomUUID()}`)
      id=newDocuments.get(slot)
    }
    return {accountId,module,documentId:String(id),field,serverVersion,baseline}
  }
}
