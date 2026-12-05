import {
  LayoutDashboard,
  LogOut,
  MessageSquare,
  ShoppingBag,
  Tags,
  UtensilsCrossed,
} from 'lucide-react';
import type { AdminTab } from '../types';

interface SidebarProps {
  activeTab: AdminTab;
  onSelectTab: (tab: AdminTab) => void;
  openInquiriesCount: number;
  activeOrdersCount: number;
  isOpen: boolean;
  onClose: () => void;
  onLogout: () => void;
}

const navItems: { id: AdminTab; label: string; icon: typeof LayoutDashboard }[] = [
  { id: 'dashboard', label: 'Dashboard', icon: LayoutDashboard },
  { id: 'orders', label: 'Live Orders', icon: ShoppingBag },
  { id: 'dishes', label: 'Food Menu', icon: UtensilsCrossed },
  { id: 'categories', label: 'Categories', icon: Tags },
  { id: 'contacts', label: 'Inquiries', icon: MessageSquare },
];

export function Sidebar({
  activeTab,
  onSelectTab,
  openInquiriesCount,
  activeOrdersCount,
  isOpen,
  onClose,
  onLogout,
}: SidebarProps) {
  return (
    <aside className={`sidebar ${isOpen ? 'open' : ''}`}>
      <div className="brand-box">
        <div className="brand-icon">HR</div>
        <div>
          <div style={{ fontWeight: 800, fontSize: 16 }}>Hungry Red</div>
          <div style={{ fontSize: 11.5, color: 'var(--hr-muted)' }}>
            Admin Workspace
          </div>
        </div>
      </div>

      <nav className="nav-list">
        {navItems.map((item) => {
          const Icon = item.icon;
          const badge =
            item.id === 'orders' && activeOrdersCount > 0
              ? activeOrdersCount
              : item.id === 'contacts' && openInquiriesCount > 0
                ? openInquiriesCount
                : null;

          return (
            <button
              key={item.id}
              type="button"
              className={`nav-item ${activeTab === item.id ? 'active' : ''}`}
              onClick={() => {
                onSelectTab(item.id);
                onClose();
              }}
            >
              <Icon size={18} />
              <span style={{ flex: 1 }}>{item.label}</span>
              {badge !== null && (
                <span className="badge badge-red">{badge}</span>
              )}
            </button>
          );
        })}
      </nav>

      <button
        type="button"
        className="nav-item"
        style={{ color: 'var(--hr-dark)' }}
        onClick={onLogout}
      >
        <LogOut size={18} />
        <span>Sign Out</span>
      </button>
    </aside>
  );
}
