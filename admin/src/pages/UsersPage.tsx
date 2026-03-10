import { useEffect, useState, useCallback } from 'react';
import { useNavigate, useSearchParams } from 'react-router-dom';
import { api } from '../utils/api';
import Pagination from '../components/Pagination';
import s from './UsersPage.module.css';

export default function UsersPage() {
  const navigate = useNavigate();
  const [params, setParams] = useSearchParams();
  const page = Number(params.get('page') || '1');
  const search = params.get('search') || '';
  const locale = params.get('locale') || '';

  const [data, setData] = useState<{ users: any[]; total: number } | null>(null);
  const [loading, setLoading] = useState(true);

  const load = useCallback(async () => {
    setLoading(true);
    try {
      const res = await api.getUsers({ page, limit: 20, search: search || undefined, locale: locale || undefined });
      setData(res);
    } catch {
      /* ignore */
    } finally {
      setLoading(false);
    }
  }, [page, search, locale]);

  useEffect(() => { load(); }, [load]);

  const setParam = (key: string, val: string) => {
    const p = new URLSearchParams(params);
    if (val) p.set(key, val); else p.delete(key);
    if (key !== 'page') p.delete('page');
    setParams(p);
  };

  return (
    <>
      <div className="page-header">
        <h1>Users</h1>
        <p>Manage customer accounts</p>
      </div>
      <div className="filters-row">
        <input
          placeholder="Search by name or email…"
          value={search}
          onChange={(e) => setParam('search', e.target.value)}
        />
        <select value={locale} onChange={(e) => setParam('locale', e.target.value)}>
          <option value="">All Locales</option>
          <option value="en">English</option>
          <option value="fr">French</option>
          <option value="de">German</option>
          <option value="ja">Japanese</option>
        </select>
      </div>
      <div className={s.tableWrap}>
        <div className={s.tableScroll}>
          {loading ? (
            <div className="loading">Loading…</div>
          ) : !data?.users.length ? (
            <div className="empty-state">No users found</div>
          ) : (
            <table>
              <thead>
                <tr>
                  <th>Name</th>
                  <th>Email</th>
                  <th>Locale</th>
                  <th>Orders</th>
                  <th>Total Spent</th>
                </tr>
              </thead>
              <tbody>
                {data.users.map((u) => (
                  <tr
                    key={u.id}
                    className="clickable"
                    onClick={() => navigate(`/users/${u.id}`)}
                  >
                    <td>{u.first_name} {u.last_name}</td>
                    <td>{u.email}</td>
                    <td><span className="badge badge-grey">{u.locale}</span></td>
                    <td>{u.order_count}</td>
                    <td>€{parseFloat(u.total_spent || '0').toFixed(2)}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          )}
        </div>
        {data && (
          <div className={s.paginationWrap}>
            <Pagination
              page={page}
              total={data.total}
              limit={20}
              onPageChange={(p) => setParam('page', String(p))}
            />
          </div>
        )}
      </div>
    </>
  );
}
