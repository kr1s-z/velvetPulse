import { useEffect, useState } from 'react';
import { useParams, useNavigate, Link } from 'react-router-dom';
import { ArrowLeft } from 'lucide-react';
import { api } from '../utils/api';
import Pagination from '../components/Pagination';
import s from './CampaignDetailPage.module.css';

export default function CampaignDetailPage() {
  const { id } = useParams<{ id: string }>();
  const navigate = useNavigate();
  const [campaign, setCampaign] = useState<any>(null);
  const [respondents, setRespondents] = useState<{ list: any[]; total: number }>({ list: [], total: 0 });
  const [respPage, setRespPage] = useState(1);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (!id) return;
    setLoading(true);
    api.getCampaign(id).then(setCampaign).finally(() => setLoading(false));
  }, [id]);

  useEffect(() => {
    if (!id) return;
    api.getCampaignResponses(id, { page: respPage, limit: 20 }).then((r) =>
      setRespondents({ list: r.respondents, total: r.total }),
    );
  }, [id, respPage]);

  if (loading) return <div className="loading">Loading…</div>;
  if (!campaign) return <div className="empty-state">Campaign not found</div>;

  function label(obj: any): string {
    if (!obj) return '–';
    if (typeof obj === 'string') return obj;
    return obj.en || obj[Object.keys(obj)[0]] || '–';
  }

  const statusCls =
    campaign.status === 'active' ? 'badge-gold'
    : campaign.status === 'completed' ? 'badge-green'
    : 'badge-grey';

  return (
    <>
      <button className="btn btn-ghost" onClick={() => navigate('/campaigns')} style={{ marginBottom: '1rem' }}>
        <ArrowLeft size={16} /> Back to Campaigns
      </button>

      <div className={s.info}>
        <div className={s.headerRow}>
          <h1 style={{ fontSize: '1.5rem' }}>{campaign.title}</h1>
          <span className={`badge ${statusCls}`}>{campaign.status}</span>
        </div>
        {campaign.description && <p>{campaign.description}</p>}
        <div className={s.metaRow}>
          {campaign.starts_at && <span>Starts: <strong>{new Date(campaign.starts_at).toLocaleDateString()}</strong></span>}
          {campaign.ends_at && <span>Ends: <strong>{new Date(campaign.ends_at).toLocaleDateString()}</strong></span>}
          <span>Created: <strong>{new Date(campaign.created_at).toLocaleDateString()}</strong></span>
        </div>
      </div>

      <div className={s.section}>
        <h2>Questions ({campaign.questions?.length ?? 0})</h2>
        {campaign.questions?.map((q: any, i: number) => (
          <div key={q.id} className={s.questionCard}>
            <div className={s.position}>Q{q.position ?? i + 1} · {q.question_type}{q.is_required ? ' · Required' : ''}</div>
            <div className={s.label}>{label(q.label)}</div>
            {q.options?.length > 0 && (
              <div className={s.optionsList}>
                {q.options.map((o: any) => (
                  <span key={o.id} className="badge badge-grey">{label(o.label)}</span>
                ))}
              </div>
            )}
          </div>
        ))}
      </div>

      <div className={s.section}>
        <h2>Respondents ({respondents.total})</h2>
        <div className={s.respondentsCard}>
          <div className={s.respondentsScroll}>
            {respondents.list.length === 0 ? (
              <div className="empty-state">No responses yet</div>
            ) : (
              <table>
                <thead>
                  <tr>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Locale</th>
                    <th>First Response</th>
                    <th>Last Response</th>
                  </tr>
                </thead>
                <tbody>
                  {respondents.list.map((r) => (
                    <tr key={r.user_id} className="clickable" onClick={() => navigate(`/users/${r.user_id}`)}>
                      <td><Link to={`/users/${r.user_id}`}>{r.first_name} {r.last_name}</Link></td>
                      <td>{r.email}</td>
                      <td><span className="badge badge-grey">{r.locale}</span></td>
                      <td>{new Date(r.first_response).toLocaleDateString()}</td>
                      <td>{new Date(r.last_response).toLocaleDateString()}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            )}
          </div>
          <div className={s.paginationWrap}>
            <Pagination
              page={respPage}
              total={respondents.total}
              limit={20}
              onPageChange={setRespPage}
            />
          </div>
        </div>
      </div>
    </>
  );
}
