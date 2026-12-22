import { defineStore } from 'pinia'
import api from '@/api/axios'

export const useAuthStore = defineStore('auth', {
  state: () => ({
    user: null,
    token: localStorage.getItem('token') || null,
    facilityId: localStorage.getItem('active_facility_id') || null,
    facilities: null,
    permissions: [],
    contextError: null,
    contextLoaded: false,
    logoutError: null,
  }),

  getters: {
    isAuthenticated: (state) => Boolean(state.token),
    userRole: (state) => state.permissions?.roles?.[0] || state.user?.role || null,

    // --- role helpers ---
    isAdmin: (state) => {
      const roles = state.permissions?.roles || []
      return roles.includes('SUPER_ADMIN') || roles.includes('FACILITY_ADMIN')
    },
    isSuperAdmin: (state) => {
      const roles = state.permissions?.roles || []
      return roles.includes('SUPER_ADMIN')
    },
    isClinician: (state) => {
      const roles = state.permissions?.roles || []
      return (
        roles.includes('DOCTOR') ||
        roles.includes('NURSE') ||
        roles.includes('MIDWIFE') ||
        roles.includes('HEALTH_OFFICER')
      )
    },
    // permission check that tolerates several shapes of /auth/permissions
    can: (state) => (permission) => {
      const p = state.permissions
      if (!p) return false
      if (Array.isArray(p)) return p.includes(permission)
      if (Array.isArray(p.abilities)) return p.abilities.includes(permission)
      if (Array.isArray(p.permissions)) return p.permissions.includes(permission)
      return false
    },
  },

  actions: {
    async login({ phoneNumber, password }) {
      const { data } = await api.post('/auth/login', {
        phone_number: phoneNumber,
        password,
      })

      this.logoutError = null
      this.token = data.access_token
      this.facilityId = data.active_facility_id || null
      this.user = data.user || null
      this.permissions = []
      this.facilities = null
      this.contextError = null
      this.contextLoaded = false
      localStorage.setItem('token', this.token)
      if (this.facilityId) localStorage.setItem('active_facility_id', this.facilityId)
      else localStorage.removeItem('active_facility_id')

      await this.loadContext()
    },

    async loadContext() {
      if (!this.token) return

      const results = await Promise.allSettled([
        api.get('/auth/me'),
        api.get('/auth/permissions'),
        api.get('/auth/facilities'),
      ])

      const failures = []
      if (results[0].status === 'fulfilled') this.user = results[0].value.data
      else failures.push(results[0].reason)
      if (results[1].status === 'fulfilled') this.permissions = results[1].value.data
      else failures.push(results[1].reason)
      if (results[2].status === 'fulfilled') {
        this.facilities = results[2].value.data
      } else failures.push(results[2].reason)

      this.contextLoaded = true
      this.contextError = failures[0]?.message || null
    },

    async logout() {
      this.logoutError = null
      try {
        if (this.token) await api.post('/auth/logout')
      } catch {
        this.logoutError =
          'The server could not confirm session revocation. Local credentials were cleared.'
      } finally {
        this.clearSession({ preserveLogoutError: true })
      }
    },

    clearSession({ preserveLogoutError = false } = {}) {
      this.user = null
      this.token = null
      this.facilityId = null
      this.facilities = null
      this.permissions = []
      this.contextError = null
      this.contextLoaded = false
      if (!preserveLogoutError) this.logoutError = null
      localStorage.removeItem('token')
      localStorage.removeItem('active_facility_id')
    },
  },
})