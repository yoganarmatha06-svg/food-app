import { Menu, RefreshCw } from 'lucide-react';
import type { AdminTab } from '../types';

interface TopbarProps {
  activeTab: AdminTab;
  adminEmail: string;
  onToggleSidebar: () => void;
  onRefresh: () => void;
  loading: boolean;
}

const tabTitles: Record<AdminTab, string> = {
  dashboard: 'Dashboard Overview',
  orders: 'Live Order Management',
  dishes: 'Food Menu & Specials',
  categories: 'Food Categories',
  contacts: 'Customer Inquiries',
};

export function Topbar({
  activeTab,
  adminEmail,
  onToggleSidebar,
  onRefresh,
  loading,
}: TopbarProps) {
  return (
    <header className="topbar">
      <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
        <button
          type="button"
          className="btn btn-outline mobile-menu-btn"
          onClick={onToggleSidebar}
          aria-label="Open menu"
        >
          <Menu size={18} />
        </button>
        <div>
          <h1 style={{ margin: 0, fontSize: 18, fontWeight: 800 }}>
            {tabTitles[activeTab]}
          </h1>
          <div style={{ fontSize: 12, color: 'var(--hr-muted)' }}>
            Synced with Next.js API & Flutter App
          </div>
        </div>
      </div>

      <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
        <button
          type="button"
          className="btn btn-outline"
          onClick={onRefresh}
          disabled={loading}
        >
          <RefreshCw size={15} />
          <span>{loading ? 'Syncing...' : 'Refresh'}</span>
        </button>
        <span className="badge badge-red">{adminEmail}</span>
      </div>
    </header>
  );
}
