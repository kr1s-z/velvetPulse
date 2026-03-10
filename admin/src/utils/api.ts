const BASE = import.meta.env.VITE_API_BASE ?? '/api/admin';

async function request<T>(path: string, opts: RequestInit = {}): Promise<T> {
  const token = localStorage.getItem('admin_token');
  const headers: Record<string, string> = {
    'Content-Type': 'application/json',
    ...((opts.headers as Record<string, string>) ?? {}),
  };
  if (token) headers['Authorization'] = `Bearer ${token}`;

  const res = await fetch(`${BASE}${path}`, { ...opts, headers });

  if (res.status === 401) {
    localStorage.removeItem('admin_token');
    window.location.href = '/login';
    throw new Error('Unauthorized');
  }

  if (!res.ok) {
    const body = await res.json().catch(() => ({}));
    throw new Error((body as { error?: string }).error ?? `Request failed (${res.status})`);
  }

  return res.json() as Promise<T>;
}

function qs(params: Record<string, string | number | undefined>): string {
  const p = new URLSearchParams();
  for (const [k, v] of Object.entries(params)) {
    if (v !== undefined && v !== '') p.set(k, String(v));
  }
  const s = p.toString();
  return s ? `?${s}` : '';
}

export const api = {
  login(email: string, password: string) {
    return request<{ token: string; admin: { id: string; email: string } }>(
      '/auth/login',
      { method: 'POST', body: JSON.stringify({ email, password }) },
    );
  },

  getUsers(params: { page?: number; limit?: number; locale?: string; search?: string } = {}) {
    return request<{ users: any[]; total: number; page: number; limit: number }>(
      `/users${qs(params as any)}`,
    );
  },

  getUser(id: string) {
    return request<any>(`/users/${id}`);
  },

  getUserOrders(id: string) {
    return request<{ orders: any[] }>(`/users/${id}/orders`);
  },

  getUserAnswers(id: string) {
    return request<{ answers: any[] }>(`/users/${id}/answers`);
  },

  getOrders(params: { page?: number; limit?: number; status?: string; search?: string } = {}) {
    return request<{ orders: any[]; total: number; page: number; limit: number }>(
      `/orders${qs(params as any)}`,
    );
  },

  getOrder(id: string) {
    return request<any>(`/orders/${id}`);
  },

  getProducts(params: { page?: number; limit?: number; brand?: string; category?: string; search?: string } = {}) {
    return request<{ products: any[]; total: number; page: number; limit: number; brands: string[]; categories: string[] }>(
      `/products${qs(params as any)}`,
    );
  },

  getCampaigns(params: { page?: number; limit?: number; status?: string } = {}) {
    return request<{ campaigns: any[]; total: number; page: number; limit: number }>(
      `/campaigns${qs(params as any)}`,
    );
  },

  getCampaign(id: string) {
    return request<any>(`/campaigns/${id}`);
  },

  getCampaignResponses(id: string, params: { page?: number; limit?: number } = {}) {
    return request<{ respondents: any[]; total: number; page: number; limit: number }>(
      `/campaigns/${id}/responses${qs(params as any)}`,
    );
  },

  getPredictions(userId: string) {
    return request<any>(`/predictions/users/${userId}`);
  },

  getProductPredictions(userId: string) {
    return request<{ recommendations: any[]; based_on: string }>(`/predictions/users/${userId}/products`);
  },
};
