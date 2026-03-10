import { NavLink, Outlet, useNavigate } from 'react-router-dom';
import {
  LayoutDashboard,
  Users,
  ShoppingBag,
  Package,
  Megaphone,
  BarChart3,
  LogOut,
} from 'lucide-react';
import { useAuth } from '../hooks/useAuth';
import s from './Layout.module.css';

const navItems = [
  { to: '/', icon: LayoutDashboard, label: 'Dashboard' },
  { to: '/users', icon: Users, label: 'Users' },
  { to: '/orders', icon: ShoppingBag, label: 'Orders' },
  { to: '/products', icon: Package, label: 'Products' },
  { to: '/campaigns', icon: Megaphone, label: 'Campaigns' },
  { to: '/predictions', icon: BarChart3, label: 'Predictions' },
];

export default function Layout() {
  const { logout } = useAuth();
  const navigate = useNavigate();

  const handleLogout = () => {
    logout();
    navigate('/login');
  };

  return (
    <div className={s.layout}>
      <aside className={s.sidebar}>
        <div className={s.brand}>
          <h1>VelvetPulse</h1>
          <span>Admin Console</span>
        </div>
        <nav className={s.nav}>
          {navItems.map(({ to, icon: Icon, label }) => (
            <NavLink
              key={to}
              to={to}
              end={to === '/'}
              className={({ isActive }) =>
                `${s.navLink}${isActive ? ` ${s.active}` : ''}`
              }
            >
              <Icon />
              {label}
            </NavLink>
          ))}
        </nav>
        <div className={s.footer}>
          <button className={s.logoutBtn} onClick={handleLogout}>
            <LogOut size={18} />
            Sign Out
          </button>
        </div>
      </aside>
      <main className={s.main}>
        <Outlet />
      </main>
    </div>
  );
}
