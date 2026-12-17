/** Identity generations guard responses; server login/logout mutations execute in order. */
import { defineStore } from 'pinia'
import * as api from '../api/accountApi'
import { invalidateAccountRequests } from '../../../shared/http'

const mutations = new WeakMap()
function mutate(store, operation) {
  const pending = (mutations.get(store) || Promise.resolve()).catch(() => {}).then(operation)
  mutations.set(store, pending)
  return pending
}
export const useAuthStore = defineStore('account-auth', {
  state: () => ({
    currentUser: null, initialized: false, identityVersion: 0, readVersion: 0,
    loginBusy: false, logoutBusy: false,
  }),
  getters: {
    hasPermission: (state) => (code) => state.currentUser?.permissions?.includes(code) ?? false,
    canManage: (state) => (code) => Boolean(state.currentUser?.roles?.includes('SUPER_ADMIN') && state.currentUser?.permissions?.includes(code)),
  },
  actions: {
    invalidateIdentity() {
      this.identityVersion++
      invalidateAccountRequests()
    },
    expireSession() {
      this.invalidateIdentity()
      this.currentUser = null
      this.initialized = true
    },
    async initialize() { return this.readAccount(true) },
    async refresh() { return this.readAccount(false) },
    async readAccount(anonymousAllowed) {
      const identity = this.identityVersion, read = ++this.readVersion
      try {
        await mutations.get(this)
        if (identity !== this.identityVersion || this.logoutBusy) return false
        const user = await api.currentAccount()
        if (identity !== this.identityVersion || read !== this.readVersion || this.logoutBusy) return false
        this.currentUser = user
        return true
      } catch (error) {
        if (identity !== this.identityVersion || read !== this.readVersion) return false
        if (error.response?.status === 401) this.currentUser = null
        else throw error
        if (!anonymousAllowed) throw error
      } finally {
        if (identity === this.identityVersion && read === this.readVersion) this.initialized = true
      }
    },
    async login(identifier, password) {
      if (this.loginBusy || this.logoutBusy) return false
      this.loginBusy = true
      this.invalidateIdentity()
      const identity = this.identityVersion
      try {
        const user = await mutate(this, () => api.login({ identifier, password }))
        if (identity !== this.identityVersion) return false
        this.currentUser = user
        invalidateAccountRequests()
        this.initialized = true
        return true
      } finally { this.loginBusy = false }
    },
    /** A late profile/email response cannot restore an identity that has logged out. */
    async updateCurrent(action) {
      const identity = this.identityVersion, account = this.currentUser?.id
      const user = await action()
      if (identity !== this.identityVersion || account !== this.currentUser?.id || this.logoutBusy) return false
      this.currentUser = user
      return true
    },
    async logout() {
      if (this.logoutBusy) return false
      this.logoutBusy = true
      try {
        this.invalidateIdentity()
        try {
          await mutate(this, () => api.logout())
        } catch (error) {
          if (error.response?.status !== 401) throw error
        }
        this.expireSession()
        return true
      } finally { this.logoutBusy = false }
    },
  },
})
