import { useEffect, useState } from 'react';
import { Users, Megaphone, ShoppingBag, TrendingUp } from 'lucide-react';
import { api } from '../utils/api';
import s from './DashboardPage.module.css';

interface Stats {
  totalUsers: number;
  activeCampaigns: number;
  totalOrders: number;
  avgSpend: string;
}

export default function DashboardPage() {
  const [stats, setStats] = useState<Stats | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    async function load() {
      try {
        const [usersData, campaignsData, ordersData] = await Promise.all([
          api.getUsers({ limit: 1 }),
          api.getCampaigns({ limit: 1, status: 'active' }),
          api.getOrders({ limit: 1 }),
        ]);

        const allUsers = await api.getUsers({ limit: 100 });
        const totalSpent = allUsers.users.reduce(
          (sum: number, u: any) => sum + parseFloat(u.total_spent || '0'),
          0,
        );
        const avg = allUsers.users.length ? totalSpent / allUsers.users.length : 0;

        setStats({
          totalUsers: usersData.total,
          activeCampaigns: campaignsData.total,
          totalOrders: ordersData.total,
          avgSpend: avg.toFixed(2),
        });
      } catch {
        // silently fail for dashboard
      } finally {
        setLoading(false);
      }
    }
    load();
  }, []);

  if (loading) return <div className="loading">Loading dashboard…</div>;

  const cards = [
    { icon: Users, label: 'Total Users', value: stats?.totalUsers ?? '–' },
    { icon: Megaphone, label: 'Active Campaigns', value: stats?.activeCampaigns ?? '–' },
    { icon: ShoppingBag, label: 'Total Orders', value: stats?.totalOrders ?? '–' },
    { icon: TrendingUp, label: 'Avg. Spend', value: stats ? `€${stats.avgSpend}` : '–' },
  ];

  return (
    <>
      <div className="page-header">
        <h1>Dashboard</h1>
        <p>Overview of your VelvetPulse operations</p>
      </div>
      <div className={s.grid}>
        {cards.map(({ icon: Icon, label, value }) => (
          <div key={label} className={s.kpi}>
            <div className={s.kpiIcon}>
              <Icon size={20} />
            </div>
            <div className={s.kpiValue}>{value}</div>
            <div className={s.kpiLabel}>{label}</div>
          </div>
        ))}
      </div>
    </>
  );
}
