import type {
  Category,
  ContactInquiry,
  DashboardStats,
  FoodItem,
  OrderRecord,
  OrderStatus,
} from '../types';

export const API_BASE_URL = (
  import.meta.env.VITE_API_BASE_URL || 'http://localhost:3000/api/v1'
).replace(/\/+$/, '');

async function request<T>(path: string, options?: RequestInit): Promise<T> {
  const token = localStorage.getItem('hr_admin_token');
  let response: Response;
  try {
    response = await fetch(`${API_BASE_URL}${path}`, {
      ...options,
      headers: {
        'Content-Type': 'application/json',
        ...(token ? { Authorization: `Bearer ${token}` } : {}),
        ...(options?.headers ?? {}),
      },
    });
  } catch (err) {
    const detail = err instanceof Error ? err.message : 'Network error';
    throw new Error(`${detail} (API: ${API_BASE_URL})`);
  }

  const data = await response.json().catch(() => ({}));
  if (!response.ok) {
    throw new Error(data.message || `Request failed (${response.status})`);
  }
  return data as T;
}

export const adminApi = {
  login: (email: string, password: string) =>
    request<{ token: string; admin: { name: string; email: string } }>(
      '/admin/auth/login',
      {
        method: 'POST',
        body: JSON.stringify({ email, password }),
      },
    ),

  getStats: () => request<DashboardStats>('/admin/stats'),

  getCategories: () => request<{ categories: Category[] }>('/categories'),
  createCategory: (payload: { title: string; imageUrl: string }) =>
    request<{ category: Category }>('/categories', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  deleteCategory: (id: string) =>
    request<{ deleted: Category }>(`/categories/${id}`, { method: 'DELETE' }),

  getDishes: () => request<{ dishes: FoodItem[] }>('/dishes'),
  createDish: (payload: {
    name: string;
    category: string;
    restaurantName?: string;
    price: number;
    originalPrice?: number;
    prepTime: string;
    isVeg: boolean;
    isSpecial: boolean;
    badgeLabel?: string;
    imageUrl?: string;
  }) =>
    request<{ dish: FoodItem }>('/dishes', {
      method: 'POST',
      body: JSON.stringify(payload),
    }),
  updateDish: (id: string, payload: Partial<FoodItem>) =>
    request<{ dish: FoodItem }>(`/dishes/${id}`, {
      method: 'PATCH',
      body: JSON.stringify(payload),
    }),
  deleteDish: (id: string) =>
    request<{ deleted: FoodItem }>(`/dishes/${id}`, { method: 'DELETE' }),

  getOrders: () => request<{ orders: OrderRecord[] }>('/orders'),
  updateOrderStatus: (id: string, status: OrderStatus) =>
    request<{ order: OrderRecord }>(`/orders/${id}`, {
      method: 'PATCH',
      body: JSON.stringify({ status }),
    }),

  getContacts: () => request<{ contacts: ContactInquiry[] }>('/contact'),
  updateContactStatus: (id: string, status: 'New' | 'Resolved') =>
    request<{ inquiry: ContactInquiry }>(`/contact/${id}`, {
      method: 'PATCH',
      body: JSON.stringify({ status }),
    }),
};
