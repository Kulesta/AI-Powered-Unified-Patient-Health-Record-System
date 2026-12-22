import axios from 'axios'
import { useAuthStore } from '@/stores/auth'
import { createRequestId } from '@/api/requestId'

const api = axios.create({
  baseURL: import.meta.env.VITE_API_URL || 'http://localhost:8000/api/v1',
  headers: {
    Accept: 'application/json',
    'Content-Type': 'application/json',
    'Accept-Language': localStorage.getItem('language') || 'en',
  },
})

api.interceptors.request.use((config) => {
  const auth = useAuthStore()
  config.headers.set('X-Request-ID', createRequestId())
  config.headers.set('Accept-Language', localStorage.getItem('language') || 'en')

  if (auth.token) config.headers.set('Authorization', `Bearer ${auth.token}`)
  if (auth.facilityId) config.headers.set('X-Active-Facility-ID', auth.facilityId)

  return config
})

api.interceptors.response.use(
  (response) => {
    const body = response.data
    if (body && typeof body === 'object' && Object.prototype.hasOwnProperty.call(body, 'data')) {
      response.data = body.data
    }
    return response
  },
  (error) => {
    const body = error.response?.data
    const apiError = body?.error
    if (apiError) {
      error.message = apiError.message || 'The request could not be completed.'
      error.code = apiError.code
      error.details = apiError.details
      error.requestId = apiError.request_id
    } else if (!error.response) {
      error.message = 'Unable to reach the service. Check your connection and try again.'
    }

    if (error.response?.status === 401) {
      const auth = useAuthStore()
      auth.clearSession()
      if (window.location.pathname !== '/login') window.location.href = '/login'
    }

    return Promise.reject(error)
  }
)

export default api
