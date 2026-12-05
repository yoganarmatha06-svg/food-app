import {
  IndianRupee,
  MessageSquare,
  ShoppingBag,
  UtensilsCrossed,
} from 'lucide-react';
import type { AdminTab, DashboardStats } from '../types';

interface DashboardPageProps {
  stats: DashboardStats | null;
  onNavigate: (tab: AdminTab) => void;
}

export function DashboardPage({ stats, onNavigate }: DashboardPageProps) {
  if (!stats) {
    return <div className="card">Loading Hungry Red metrics...</div>;
  }

  const kpis = [
    {
      label: 'Total Revenue',
      value: `₹${stats.totalRevenue.toLocaleString('en-IN')}`,
      icon: IndianRupee,
      tab: 'orders' as AdminTab,
    },
    {
      label: 'Active Orders',
      value: `${stats.activeOrders} / ${stats.totalOrders}`,
      icon: ShoppingBag,
      tab: 'orders' as AdminTab,
    },
    {
      label: 'Menu Dishes',
      value: `${stats.totalDishes}`,
      icon: UtensilsCrossed,
      tab: 'dishes' as AdminTab,
    },
    {
      label: 'Open Inquiries',
      value: `${stats.openInquiries}`,
      icon: MessageSquare,
      tab: 'contacts' as AdminTab,
    },
  ];

  return (
    <div>
      <div className="kpi-grid">
        {kpis.map((item) => {
          const Icon = item.icon;
          return (
            <div
              key={item.label}
              className="card"
              style={{ cursor: 'pointer' }}
              onClick={() => onNavigate(item.tab)}
            >
              <div
                style={{
                  display: 'flex',
                  justifyContent: 'space-between',
                  alignItems: 'center',
                  marginBottom: 12,
                }}
              >
                <span
                  style={{
                    fontSize: 13,
                    fontWeight: 600,
                    color: 'var(--hr-muted)',
                  }}
                >
                  {item.label}
                </span>
                <span
                  style={{
                    width: 36,
                    height: 36,
                    borderRadius: 10,
                    background: 'var(--hr-light-bg)',
                    color: 'var(--hr-primary)',
                    display: 'grid',
                    placeItems: 'center',
                  }}
                >
                  <Icon size={18} />
                </span>
              </div>
              <div style={{ fontSize: 24, fontWeight: 800 }}>{item.value}</div>
            </div>
          );
        })}
      </div>

      <div className="card">
        <div className="card-header">
          <div>
            <h2 style={{ margin: 0, fontSize: 17, fontWeight: 800 }}>
              Recent Orders
            </h2>
            <p style={{ margin: '4px 0 0', fontSize: 13, color: 'var(--hr-muted)' }}>
              Live status across Hungry Red orders
            </p>
          </div>
          <button
            type="button"
            className="btn btn-outline"
            onClick={() => onNavigate('orders')}
          >
            Manage All Orders
          </button>
        </div>

        <div className="table-wrap">
          <table>
            <thead>
              <tr>
                <th>Order ID</th>
                <th>Customer</th>
                <th>Items</th>
                <th>Total</th>
                <th>Status</th>
              </tr>
            </thead>
            <tbody>
              {stats.recentOrders.map((order) => (
                <tr key={order.id}>
                  <td style={{ fontWeight: 700 }}>{order.id}</td>
                  <td>{order.customerName}</td>
                  <td style={{ color: 'var(--hr-muted)' }}>
                    {order.itemsSummary}
                  </td>
                  <td style={{ fontWeight: 700 }}>₹{order.totalAmount}</td>
                  <td>
                    <span
                      className={`badge ${
                        order.status === 'Delivered'
                          ? 'badge-green'
                          : order.status === 'Cancelled'
                            ? 'badge-red'
                            : 'badge-amber'
                      }`}
                    >
                      {order.status}
                    </span>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>
    </div>
  );
}
