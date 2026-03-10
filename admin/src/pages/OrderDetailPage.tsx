import { useEffect, useState } from 'react';
import { useParams, useNavigate, Link } from 'react-router-dom';
import { ArrowLeft } from 'lucide-react';
import { api } from '../utils/api';
import s from './OrderDetailPage.module.css';

export default function OrderDetailPage() {
  const { id } = useParams<{ id: string }>();
  const navigate = useNavigate();
  const [order, setOrder] = useState<any>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (!id) return;
    api.getOrder(id).then(setOrder).finally(() => setLoading(false));
  }, [id]);

  if (loading) return <div className="loading">Loading…</div>;
  if (!order) return <div className="empty-state">Order not found</div>;

  const statusCls =
    order.status === 'delivered' ? 'badge-green'
    : order.status === 'shipped' ? 'badge-gold'
    : order.status === 'cancelled' ? 'badge-red'
    : 'badge-grey';

  return (
    <>
      <button className="btn btn-ghost" onClick={() => navigate('/orders')} style={{ marginBottom: '1rem' }}>
        <ArrowLeft size={16} /> Back to Orders
      </button>
      <div className="page-header">
        <h1>Order #{order.id}</h1>
      </div>
      <div className={s.grid}>
        <div className={s.infoCard}>
          <h3>Order Info</h3>
          <div className={s.row}><span>Status</span><span className={`badge ${statusCls}`}>{order.status}</span></div>
          <div className={s.row}><span>Total</span><span>€{parseFloat(order.total_amount).toFixed(2)}</span></div>
          <div className={s.row}><span>Date</span><span>{new Date(order.ordered_at).toLocaleDateString()}</span></div>
          {order.shipping_address && (
            <div className={s.row}><span>Shipping</span><span>{order.shipping_address}</span></div>
          )}
        </div>
        <div className={s.infoCard}>
          <h3>Customer</h3>
          <div className={s.row}>
            <span>Name</span>
            <Link to={`/users/${order.user_id}`}>{order.first_name} {order.last_name}</Link>
          </div>
          <div className={s.row}><span>Email</span><span>{order.email}</span></div>
        </div>
      </div>
      <div className={s.itemsCard}>
        <h3>Items ({order.items?.length ?? 0})</h3>
        <div className={s.itemsScroll}>
          <table>
            <thead>
              <tr>
                <th>Product</th>
                <th>Brand</th>
                <th>Category</th>
                <th>Qty</th>
                <th>Price</th>
                <th>Subtotal</th>
              </tr>
            </thead>
            <tbody>
              {order.items?.map((item: any, i: number) => (
                <tr key={i}>
                  <td>{item.product_name}</td>
                  <td>{item.brand}</td>
                  <td>{item.category}</td>
                  <td>{item.quantity}</td>
                  <td>€{parseFloat(item.unit_price).toFixed(2)}</td>
                  <td>€{(item.quantity * parseFloat(item.unit_price)).toFixed(2)}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>
    </>
  );
}
