import { useEffect, useState, useCallback } from 'react';
import { useSearchParams } from 'react-router-dom';
import { api } from '../utils/api';
import Pagination from '../components/Pagination';
import s from './ProductsPage.module.css';

export default function ProductsPage() {
  const [params, setParams] = useSearchParams();
  const page = Number(params.get('page') || '1');
  const brand = params.get('brand') || '';
  const category = params.get('category') || '';
  const search = params.get('search') || '';

  const [data, setData] = useState<{ products: any[]; total: number; brands: string[]; categories: string[] } | null>(null);
  const [loading, setLoading] = useState(true);

  const load = useCallback(async () => {
    setLoading(true);
    try {
      const res = await api.getProducts({
        page, limit: 20,
        brand: brand || undefined,
        category: category || undefined,
        search: search || undefined,
      });
      setData(res);
    } catch {
      /* ignore */
    } finally {
      setLoading(false);
    }
  }, [page, brand, category, search]);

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
        <h1>Products</h1>
        <p>Browse the product catalog</p>
      </div>
      <div className="filters-row">
        <input
          placeholder="Search products…"
          value={search}
          onChange={(e) => setParam('search', e.target.value)}
        />
        <select value={brand} onChange={(e) => setParam('brand', e.target.value)}>
          <option value="">All Brands</option>
          {data?.brands.map((b) => <option key={b} value={b}>{b}</option>)}
        </select>
        <select value={category} onChange={(e) => setParam('category', e.target.value)}>
          <option value="">All Categories</option>
          {data?.categories.map((c) => <option key={c} value={c}>{c}</option>)}
        </select>
      </div>
      {loading ? (
        <div className="loading">Loading…</div>
      ) : !data?.products.length ? (
        <div className="empty-state">No products found</div>
      ) : (
        <>
          <div className={s.grid}>
            {data.products.map((p) => (
              <div key={p.id} className={s.productCard}>
                <div className={s.productBrand}>{p.brand}</div>
                <div className={s.productName}>{p.name}</div>
                <span className="badge badge-grey">{p.category}</span>
                <div className={s.productMeta}>
                  <span className={s.price}>€{parseFloat(p.price).toFixed(2)}</span>
                </div>
              </div>
            ))}
          </div>
          <div className={s.paginationWrap}>
            <Pagination
              page={page}
              total={data.total}
              limit={20}
              onPageChange={(p) => setParam('page', String(p))}
            />
          </div>
        </>
      )}
    </>
  );
}
