import { defineStore } from 'pinia'
import axios from 'axios'

export const useAuthStore = defineStore('auth', {
  state: () => ({
    user: null,
    token: localStorage.getItem('token') || null,
    facilityId: localStorage.getItem('facility_id') || null,
    purpose: localStorage.getItem('purpose') || null,
  }),

  getters: {
    isAuthenticated: (state) => !!state.token,
    userRole: (state) => state.user?.role || null,
  },

  actions: {
    async login({ facilityId, identifier, purpose, password, otp }) {
      const response = await axios.post('/api/auth/login', {
        facility_id: facilityId,
        identifier,
        purpose,
        password,
        otp
      })

      this.token = response.data.access_token
      this.user = response.data.user
      this.facilityId = facilityId
      this.purpose = purpose

      localStorage.setItem('token', this.token)
      localStorage.setItem('facility_id', this.facilityId)
      localStorage.setItem('purpose', this.purpose)
    },

    logout() {
      this.user = null
      this.token = null
      this.facilityId = null
      this.purpose = null
      localStorage.clear()
    }
  }
})