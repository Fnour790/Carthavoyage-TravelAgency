import axios from 'axios';
import type { User, Voyage, Reservation, Destination, Review } from '../types';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000/api';

const api = axios.create({
  baseURL: API_URL,
  headers: {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  },
});

api.interceptors.request.use((config) => {
  const token = localStorage.getItem('token');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

api.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401) {
      localStorage.removeItem('token');
      localStorage.removeItem('user');
      window.location.href = '/login';
    }
    return Promise.reject(error);
  }
);

// Auth endpoints
export const authApi = {
  login: (email: string, password: string) =>
    api.post<{ user: User; token: string; role: string }>('/login', { email, password }),
  register: (data: any) =>
    api.post<{ user: User; token: string }>('/register', data),
  logout: () => api.post('/logout'),
  me: () => api.get<{ user: User }>('/me'),
};

// Voyage endpoints
export const voyageApi = {
  getAll: () => api.get<any[]>('/voyages'),
  search: (params: any) => api.get<any[]>('/voyages/search', { params }),
  getById: (id: any) => api.get<any>(`/voyages/${id}`),
  create: (data: Partial<any>) => api.post<any>('/voyages', data),
  update: (id: any, data: Partial<any>) => api.put<any>(`/voyages/${id}`, data),
  delete: (id: any) => api.delete(`/voyages/${id}`),
};

// Destination endpoints
export const destinationApi = {
  getAll: () => api.get<Destination[]>('/destinations'),
  getById: (id: number) => api.get<Destination>(`/destinations/${id}`),
  create: (data: Partial<Destination>) => api.post<Destination>('/destinations', data),
  update: (id: number, data: Partial<Destination>) => api.put<Destination>(`/destinations/${id}`, data),
  delete: (id: number) => api.delete(`/destinations/${id}`),
};

// Reservation endpoints
export const reservationApi = {
  getAll: () => api.get<Reservation[]>('/reservations'),
  getById: (id: number) => api.get<Reservation>(`/reservations/${id}`),
  create: (data: any) => api.post<Reservation>('/reservations', data),
  cancel: (id: number) => api.post(`/reservations/${id}/cancel`),
  updateStatus: (id: number, status: string) =>
    api.put(`/reservations/${id}/status`, { status }),
};

// Review endpoints
export const reviewApi = {
  getAll: () => api.get<Review[]>('/reviews'),
  create: (data: any) => api.post<Review>('/reviews', data),
  approve: (id: number, isApproved: boolean) =>
    api.put(`/reviews/${id}/approve`, { is_approved: isApproved }),
};

export default api;