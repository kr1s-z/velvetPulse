const BASE_URL = '/api/user';

let currentToken: string | null = null;

export function setToken(token: string) {
  currentToken = token;
}

export function getToken(): string | null {
  return currentToken;
}

async function request<T>(path: string, options: RequestInit = {}): Promise<T> {
  const headers: Record<string, string> = {
    'Content-Type': 'application/json',
    ...(options.headers as Record<string, string>),
  };

  if (currentToken) {
    headers['Authorization'] = `Bearer ${currentToken}`;
  }

  const res = await fetch(`${BASE_URL}${path}`, { ...options, headers });

  if (!res.ok) {
    const body = await res.json().catch(() => ({}));
    throw new Error(body.error || `Request failed: ${res.status}`);
  }

  return res.json();
}

export const api = {
  getFeedbackForm: () => request<any>('/feedback'),
  submitFeedback: (answers: any[]) => request<any>('/feedback', {
    method: 'POST',
    body: JSON.stringify({ answers }),
  }),
  getRecommendations: () => request<any>('/recommendations'),
  getProfile: () => request<any>('/profile'),
};
