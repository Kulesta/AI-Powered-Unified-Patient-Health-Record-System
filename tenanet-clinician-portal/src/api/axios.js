import axios from 'axios'
import { useAuthStore } from '@/stores/auth'

const api = axios.create({
  baseURL: import.meta.env.VITE_API_URL || 'http://localhost:8000/api',
  headers: {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  },
})

// Request interceptor — attaches security context on every call
api.interceptors.request.use((config) => {
  const auth = useAuthStore()

  if (auth.token) {
    config.headers.Authorization = `Bearer ${auth.token}`
  }
  if (auth.facilityId) {
    config.headers['X-Facility-Context'] = auth.facilityId
  }
  if (auth.purpose) {
    config.headers['X-Purpose-Of-Use'] = auth.purpose
  }

  return config
})

// Response interceptor — handles 401 and 403
api.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401) {
      const auth = useAuthStore()
      auth.logout()
      window.location.href = '/login'
    }
    if (error.response?.status === 403) {
      console.warn('Access denied by facility/purpose policy:', error.response.data)
    }
    return Promise.reject(error)
  }
)

export default api