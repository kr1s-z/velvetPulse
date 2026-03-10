import { useState } from 'react';
import { Search, TrendingUp, ShoppingBag } from 'lucide-react';
import { api } from '../utils/api';
import s from './PredictionsPage.module.css';

export default function PredictionsPage() {
  const [userId, setUserId] = useState('');
  const [data, setData] = useState<any>(null);
  const [products, setProducts] = useState<{ recommendations: any[]; based_on: string } | null>(null);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');

  const handleSearch = async () => {
    const id = userId.trim();
    if (!id) return;
    setError('');
    setLoading(true);
    setData(null);
    setProducts(null);
    try {
      const [res, prods] = await Promise.all([
        api.getPredictions(id),
        api.getProductPredictions(id).catch(() => null),
      ]);
      setData(res);
      setProducts(prods);
    } catch (err: any) {
      setError(err.message || 'Failed to load predictions');
    } finally {
      setLoading(false);
    }
  };

  const tiers = data?.tier_probabilities || data?.probabilities || {};
  const entries = Object.entries(tiers) as [string, number][];
  const maxVal = Math.max(...entries.map(([, v]) => v as number), 0.01);

  return (
    <>
      <div className="page-header">
        <h1>Predictions</h1>
        <p>View spend-tier and product purchase predictions for individual users</p>
      </div>
      <div className={s.searchRow}>
        <input
          placeholder="Enter user ID…"
          value={userId}
          onChange={(e) => setUserId(e.target.value)}
          onKeyDown={(e) => e.key === 'Enter' && handleSearch()}
        />
        <button className="btn btn-gold" onClick={handleSearch} disabled={loading}>
          <Search size={16} />
          {loading ? 'Loading…' : 'Predict'}
        </button>
      </div>
      {error && <div className="error-msg" style={{ marginBottom: '1rem' }}>{error}</div>}

      {data && (
        <div className={s.resultCard}>
          <h3 className={s.sectionTitle}><TrendingUp size={18} /> Spend Tier Prediction</h3>
          <div className={s.tier}>
            Predicted Tier: <strong>{data.spend_tier ?? data.predicted_tier ?? '–'}</strong>
          </div>
          {data.predicted_monthly_spend != null && (
            <div className={s.spend}>
              Predicted Monthly Spend: <strong>${parseFloat(data.predicted_monthly_spend).toFixed(2)}</strong>
            </div>
          )}
          {entries.length > 0 && (
            <div className={s.chart}>
              {entries.map(([tier, prob]) => (
                <div key={tier} className={s.chartRow}>
                  <span className={s.chartLabel}>{tier}</span>
                  <div className={s.chartBarBg}>
                    <div
                      className={s.chartBar}
                      style={{ width: `${((prob as number) / maxVal) * 100}%` }}
                    />
                  </div>
                  <span className={s.chartValue}>{((prob as number) * 100).toFixed(1)}%</span>
                </div>
              ))}
            </div>
          )}
        </div>
      )}

      {products && (
        <div className={s.resultCard} style={{ marginTop: '1rem' }}>
          <h3 className={s.sectionTitle}><ShoppingBag size={18} /> Predicted Next Purchases</h3>
          <p className={s.basedOn}>{products.based_on}</p>
          {!products.recommendations?.length ? (
            <div className="empty-state">No product predictions available</div>
          ) : (
            <div className={s.productGrid}>
              {products.recommendations.map((p: any) => (
                <div key={p.id} className={s.productCard}>
                  <div className={s.productHeader}>
                    <span className={s.productBrand}>{p.brand}</span>
                    <span className={s.productScore}>{Math.round((p.score || 0) * 100)}%</span>
                  </div>
                  <div className={s.productName}>{p.name}</div>
                  <div className={s.productFooter}>
                    <span className="badge badge-grey">{p.category}</span>
                    <span className={s.productPrice}>${p.price?.toLocaleString()}</span>
                  </div>
                </div>
              ))}
            </div>
          )}
        </div>
      )}
    </>
  );
}
