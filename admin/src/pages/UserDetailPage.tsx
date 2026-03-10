import { useEffect, useState } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import { ArrowLeft, ShoppingBag, TrendingUp } from 'lucide-react';
import { api } from '../utils/api';
import s from './UserDetailPage.module.css';

export default function UserDetailPage() {
  const { id } = useParams<{ id: string }>();
  const navigate = useNavigate();
  const [user, setUser] = useState<any>(null);
  const [orders, setOrders] = useState<any[]>([]);
  const [answers, setAnswers] = useState<any[]>([]);
  const [tab, setTab] = useState<'orders' | 'answers' | 'predictions'>('orders');
  const [predictions, setPredictions] = useState<any>(null);
  const [productPredictions, setProductPredictions] = useState<{ recommendations: any[]; based_on: string } | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (!id) return;
    setLoading(true);
    Promise.all([
      api.getUser(id),
      api.getUserOrders(id),
      api.getUserAnswers(id),
      api.getPredictions(id).catch(() => null),
      api.getProductPredictions(id).catch(() => null),
    ]).then(([u, o, a, p, pp]) => {
      setUser(u);
      setOrders(o.orders);
      setAnswers(a.answers);
      setPredictions(p);
      setProductPredictions(pp);
    }).finally(() => setLoading(false));
  }, [id]);

  if (loading) return <div className="loading">Loading…</div>;
  if (!user) return <div className="empty-state">User not found</div>;

  const initials = `${user.first_name?.[0] ?? ''}${user.last_name?.[0] ?? ''}`.toUpperCase();

  function label(obj: any): string {
    if (!obj) return '–';
    if (typeof obj === 'string') return obj;
    return obj.en || obj[Object.keys(obj)[0]] || '–';
  }

  return (
    <>
      <button className="btn btn-ghost" onClick={() => navigate('/users')} style={{ marginBottom: '1rem' }}>
        <ArrowLeft size={16} /> Back to Users
      </button>
      <div className={s.header}>
        <div className={s.avatar}>{initials}</div>
        <div className={s.meta}>
          <h1>{user.first_name} {user.last_name}</h1>
          <p>{user.email}</p>
          <div className={s.stats}>
            <span className={s.stat}>Locale: <strong>{user.locale}</strong></span>
            <span className={s.stat}>Orders: <strong>{user.order_count}</strong></span>
            <span className={s.stat}>Spent: <strong>€{parseFloat(user.total_spent || '0').toFixed(2)}</strong></span>
          </div>
        </div>
      </div>

      <div className="tabs">
        <button className={`tab${tab === 'orders' ? ' active' : ''}`} onClick={() => setTab('orders')}>
          Orders ({orders.length})
        </button>
        <button className={`tab${tab === 'answers' ? ' active' : ''}`} onClick={() => setTab('answers')}>
          Answers ({answers.length})
        </button>
        <button className={`tab${tab === 'predictions' ? ' active' : ''}`} onClick={() => setTab('predictions')}>
          Predictions
        </button>
      </div>

      {tab === 'orders' && (
        <div className={s.section}>
          <div className={s.sectionScroll}>
            {orders.length === 0 ? (
              <div className="empty-state">No orders</div>
            ) : (
              <table>
                <thead>
                  <tr>
                    <th>Order ID</th>
                    <th>Total</th>
                    <th>Status</th>
                    <th>Date</th>
                    <th>Items</th>
                  </tr>
                </thead>
                <tbody>
                  {orders.map((o) => (
                    <tr
                      key={o.id}
                      className="clickable"
                      onClick={() => navigate(`/orders/${o.id}`)}
                    >
                      <td>{o.id}</td>
                      <td>€{parseFloat(o.total_amount).toFixed(2)}</td>
                      <td><StatusBadge status={o.status} /></td>
                      <td>{new Date(o.ordered_at).toLocaleDateString()}</td>
                      <td>{o.items?.length ?? '–'}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            )}
          </div>
        </div>
      )}

      {tab === 'answers' && (
        <div className={s.section}>
          <div className={s.sectionScroll}>
            {answers.length === 0 ? (
              <div className="empty-state">No survey answers</div>
            ) : (
              <table>
                <thead>
                  <tr>
                    <th>Campaign</th>
                    <th>Question</th>
                    <th>Answer</th>
                    <th>Date</th>
                  </tr>
                </thead>
                <tbody>
                  {answers.map((a, i) => (
                    <tr key={i}>
                      <td>{a.campaign_title}</td>
                      <td>{label(a.question_label)}</td>
                      <td>{a.text_value || label(a.option_label) || '–'}</td>
                      <td>{new Date(a.submitted_at).toLocaleDateString()}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            )}
          </div>
        </div>
      )}

      {tab === 'predictions' && (
        <>
          <div className={s.section} style={{ padding: '1.5rem' }}>
            <h3 style={{ fontFamily: 'var(--font-heading)', marginBottom: '1rem', display: 'flex', alignItems: 'center', gap: '0.5rem' }}>
              <TrendingUp size={18} /> Spend Tier Prediction
            </h3>
            {!predictions ? (
              <div className="empty-state">No predictions available</div>
            ) : (
              <PredictionDisplay data={predictions} />
            )}
          </div>
          <div className={s.section} style={{ padding: '1.5rem', marginTop: '1rem' }}>
            <h3 style={{ fontFamily: 'var(--font-heading)', marginBottom: '0.25rem', display: 'flex', alignItems: 'center', gap: '0.5rem' }}>
              <ShoppingBag size={18} /> Predicted Next Purchases
            </h3>
            <p style={{ color: 'var(--muted)', fontSize: '0.8rem', marginBottom: '1rem' }}>
              {productPredictions?.based_on || 'Products this user is likely to purchase based on similar customer behavior'}
            </p>
            {!productPredictions?.recommendations?.length ? (
              <div className="empty-state">No product predictions available</div>
            ) : (
              <div className={s.productGrid}>
                {productPredictions.recommendations.map((p: any) => (
                  <div key={p.id} className={s.productCard}>
                    <div className={s.productCardHeader}>
                      <span className={s.productBrand}>{p.brand}</span>
                      <span className={s.productScore}>{Math.round((p.score || 0) * 100)}% match</span>
                    </div>
                    <div className={s.productName}>{p.name}</div>
                    <div className={s.productMeta}>
                      <span className="badge badge-grey">{p.category}</span>
                      <span className={s.productPrice}>${p.price?.toLocaleString()}</span>
                    </div>
                  </div>
                ))}
              </div>
            )}
          </div>
        </>
      )}
    </>
  );
}

function StatusBadge({ status }: { status: string }) {
  const cls =
    status === 'delivered' ? 'badge-green'
    : status === 'shipped' ? 'badge-gold'
    : status === 'cancelled' ? 'badge-red'
    : 'badge-grey';
  return <span className={`badge ${cls}`}>{status}</span>;
}

function PredictionDisplay({ data }: { data: any }) {
  const tiers = data.tier_probabilities || data.probabilities || {};
  const entries = Object.entries(tiers) as [string, number][];
  const maxVal = Math.max(...entries.map(([, v]) => v as number), 0.01);

  return (
    <div>
      <p style={{ marginBottom: '0.5rem', color: 'var(--muted)', fontSize: '0.85rem' }}>
        Predicted tier: <strong style={{ color: 'var(--gold)' }}>{data.predicted_tier ?? data.tier ?? '–'}</strong>
        {data.predicted_monthly_spend != null && (
          <> · Monthly spend: <strong style={{ color: 'var(--cream)' }}>€{parseFloat(data.predicted_monthly_spend).toFixed(2)}</strong></>
        )}
      </p>
      <div style={{ display: 'flex', flexDirection: 'column', gap: '0.5rem', marginTop: '1rem' }}>
        {entries.map(([tier, prob]) => (
          <div key={tier} style={{ display: 'flex', alignItems: 'center', gap: '0.75rem' }}>
            <span style={{ width: '80px', fontSize: '0.8rem', color: 'var(--muted)', textAlign: 'right' }}>{tier}</span>
            <div style={{ flex: 1, height: '24px', background: 'var(--bg-primary)', borderRadius: '4px', overflow: 'hidden' }}>
              <div
                style={{
                  width: `${((prob as number) / maxVal) * 100}%`,
                  height: '100%',
                  background: 'linear-gradient(90deg, var(--gold), var(--gold-hover))',
                  borderRadius: '4px',
                  transition: 'width 0.5s ease',
                }}
              />
            </div>
            <span style={{ width: '50px', fontSize: '0.8rem', color: 'var(--cream)' }}>
              {((prob as number) * 100).toFixed(1)}%
            </span>
          </div>
        ))}
      </div>
    </div>
  );
}
