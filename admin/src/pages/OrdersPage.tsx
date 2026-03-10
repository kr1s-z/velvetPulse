import { useEffect, useState, useCallback } from 'react';
import { useNavigate, useSearchParams } from 'react-router-dom';
import { api } from '../utils/api';
import Pagination from '../components/Pagination';
import s from './OrdersPage.module.css';

const STATUS_OPTIONS = ['', 'pending', 'confirmed', 'shipped', 'delivered', 'cancelled'];

function StatusBadge({ status }: { status: string }) {
  const cls =
    status === 'delivered' ? 'badge-green'
    : status === 'shipped' ? 'badge-gold'
    : status === 'cancelled' ? 'badge-red'
    : 'badge-grey';
  return <span className={`badge ${cls}`}>{status}</span>;
}

export default function OrdersPage() {
  const navigate = useNavigate();
  const [params, setParams] = useSearchParams();
  const page = Number(params.get('page') || '1');
  const status = params.get('status') || '';

  const [data, setData] = useState<{ orders: any[]; total: number } | null>(null);
  const [loading, setLoading] = useState(true);

  const load = useCallback(async () => {
    setLoading(true);
    try {
      const res = await api.getOrders({ page, limit: 20, status: status || undefined });
      setData(res);
    } catch {
      /* ignore */
    } finally {
      setLoading(false);
    }
  }, [page, status]);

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
        <h1>Orders</h1>
        <p>Track and manage orders</p>
      </div>
      <div className="filters-row">
        <select value={status} onChange={(e) => setParam('status', e.target.value)}>
          {STATUS_OPTIONS.map((s) => (
            <option key={s} value={s}>{s || 'All Statuses'}</option>
          ))}
        </select>
      </div>
      <div className={s.tableWrap}>
        <div className={s.tableScroll}>
          {loading ? (
            <div className="loading">Loading…</div>
          ) : !data?.orders.length ? (
            <div className="empty-state">No orders found</div>
          ) : (
            <table>
              <thead>
                <tr>
                  <th>Order ID</th>
                  <th>User</th>
                  <th>Total</th>
                  <th>Status</th>
                  <th>Date</th>
                </tr>
              </thead>
              <tbody>
                {data.orders.map((o) => (
                  <tr
                    key={o.id}
                    className="clickable"
                    onClick={() => navigate(`/orders/${o.id}`)}
                  >
                    <td>{o.id}</td>
                    <td>{o.first_name} {o.last_name}</td>
                    <td>€{parseFloat(o.total_amount).toFixed(2)}</td>
                    <td><StatusBadge status={o.status} /></td>
                    <td>{new Date(o.ordered_at).toLocaleDateString()}</td>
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
