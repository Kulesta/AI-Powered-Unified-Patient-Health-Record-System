import { defineStore } from 'pinia'
import api from '@/api/axios'

export const useQueueStore = defineStore('queue', {
  state: () => ({
    tickets: [],
    isLoading: false,
    error: null,
  }),

  getters: {
    waitingCount: (state) => state.tickets.filter((ticket) => ticket.status === 'WAITING').length,
    inServiceTicket: (state) => state.tickets.find((ticket) => ticket.status === 'IN_SERVICE'),
    urgentCount: (state) => state.tickets.filter((ticket) => ticket.priority === 'URGENT').length,
  },

  actions: {
    async fetchQueue() {
      this.isLoading = true
      this.error = null
      try {
        const { data } = await api.get('/queue', { params: { page: 1, per_page: 20 } })
        this.tickets = Array.isArray(data) ? data : []
      } catch (error) {
        this.tickets = []
        this.error = error
      } finally {
        this.isLoading = false
      }
    },
  },
})
