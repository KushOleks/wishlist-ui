import axios, { type InternalAxiosRequestConfig } from 'axios'
import { useAuthStore } from './store/auth'

declare global {
  interface Window {
    __APP_CONFIG__?: { apiBase?: string }
  }
}

const API_BASE = window.__APP_CONFIG__?.apiBase || import.meta.env.VITE_API_BASE as string
if (!API_BASE) throw new Error('API address must be configured at container startup')

const api = axios.create({
  baseURL: API_BASE,
})

api.interceptors.request.use((config: InternalAxiosRequestConfig) => {
  const auth = useAuthStore()
  if (auth.token) {
    config.headers.Authorization = `Bearer ${auth.token}`
  }
  return config
})

export default api