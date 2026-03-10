import { useEffect, useState, useCallback } from 'react';
import { useNavigate, useSearchParams } from 'react-router-dom';
import { api } from '../utils/api';
import Pagination from '../components/Pagination';
import s from './CampaignsPage.module.css';

const STATUS_OPTIONS = ['', 'draft', 'active', 'completed'];

function StatusBadge({ status }: { status: string }) {
  const cls =
    status === 'active' ? 'badge-gold'
    : status === 'completed' ? 'badge-green'
    : 'badge-grey';
  return <span className={`badge ${cls}`}>{status}</span>;
}

export default function CampaignsPage() {
  const navigate = useNavigate();
  const [params, setParams] = useSearchParams();
  const page = Number(params.get('page') || '1');
  const status = params.get('status') || '';

  const [data, setData] = useState<{ campaigns: any[]; total: number } | null>(null);
  const [loading, setLoading] = useState(true);

  const load = useCallback(async () => {
    setLoading(true);
    try {
      const res = await api.getCampaigns({ page, limit: 20, status: status || undefined });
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
        <h1>Campaigns</h1>
        <p>Manage survey campaigns</p>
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
          ) : !data?.campaigns.length ? (
            <div className="empty-state">No campaigns found</div>
          ) : (
            <table>
              <thead>
                <tr>
                  <th>Title</th>
                  <th>Status</th>
                  <th>Questions</th>
                  <th>Responses</th>
                  <th>Created</th>
                </tr>
              </thead>
              <tbody>
                {data.campaigns.map((c) => (
                  <tr
                    key={c.id}
                    className="clickable"
                    onClick={() => navigate(`/campaigns/${c.id}`)}
                  >
                    <td>{c.title}</td>
                    <td><StatusBadge status={c.status} /></td>
                    <td>{c.question_count}</td>
                    <td>{c.response_count}</td>
                    <td>{new Date(c.created_at).toLocaleDateString()}</td>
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
