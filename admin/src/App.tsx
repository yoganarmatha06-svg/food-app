import { useCallback, useEffect, useState } from 'react';
import { LoginScreen } from './components/LoginScreen';
import { Sidebar } from './components/Sidebar';
import { Topbar } from './components/Topbar';
import { CategoriesPage } from './pages/CategoriesPage';
import { ContactsPage } from './pages/ContactsPage';
import { DashboardPage } from './pages/DashboardPage';
import { DishesPage } from './pages/DishesPage';
import { OrdersPage } from './pages/OrdersPage';
import { adminApi } from './services/api';
import type {
  AdminTab,
  Category,
  ContactInquiry,
  DashboardStats,
  FoodItem,
  OrderRecord,
} from './types';

export function App() {
  const [adminEmail, setAdminEmail] = useState<string | null>(() =>
    localStorage.getItem('hr_admin_email'),
  );
  const [activeTab, setActiveTab] = useState<AdminTab>('dashboard');
  const [sidebarOpen, setSidebarOpen] = useState(false);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const [stats, setStats] = useState<DashboardStats | null>(null);
  const [orders, setOrders] = useState<OrderRecord[]>([]);
  const [dishes, setDishes] = useState<FoodItem[]>([]);
  const [categories, setCategories] = useState<Category[]>([]);
  const [contacts, setContacts] = useState<ContactInquiry[]>([]);

  const loadAll = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      const [statsRes, ordersRes, dishRes, catRes, contactRes] =
        await Promise.all([
          adminApi.getStats(),
          adminApi.getOrders(),
          adminApi.getDishes(),
          adminApi.getCategories(),
          adminApi.getContacts(),
        ]);

      setStats(statsRes);
      setOrders(ordersRes.orders);
      setDishes(dishRes.dishes);
      setCategories(catRes.categories);
      setContacts(contactRes.contacts);
    } catch (err) {
      setError(
        err instanceof Error
          ? err.message
          : 'Failed to reach Next.js backend. Make sure `backend` is running on port 3000.',
      );
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    if (adminEmail) {
      void loadAll();
    }
  }, [adminEmail, loadAll]);

  function handleLogout() {
    localStorage.removeItem('hr_admin_token');
    localStorage.removeItem('hr_admin_email');
    setAdminEmail(null);
  }

  if (!adminEmail) {
    return <LoginScreen onLoginSuccess={setAdminEmail} />;
  }

  return (
    <div className="admin-shell">
      <Sidebar
        activeTab={activeTab}
        onSelectTab={setActiveTab}
        activeOrdersCount={stats?.activeOrders ?? 0}
        openInquiriesCount={stats?.openInquiries ?? 0}
        isOpen={sidebarOpen}
        onClose={() => setSidebarOpen(false)}
        onLogout={handleLogout}
      />

      <div className="main-area">
        <Topbar
          activeTab={activeTab}
          adminEmail={adminEmail}
          onToggleSidebar={() => setSidebarOpen((v) => !v)}
          onRefresh={loadAll}
          loading={loading}
        />

        <main className="page-content">
          {error && (
            <div
              className="card"
              style={{
                borderColor: 'var(--hr-primary)',
                background: 'var(--hr-light-bg)',
                marginBottom: 18,
                color: 'var(--hr-dark)',
                fontWeight: 600,
              }}
            >
              {error}
            </div>
          )}

          {activeTab === 'dashboard' && (
            <DashboardPage stats={stats} onNavigate={setActiveTab} />
          )}

          {activeTab === 'orders' && (
            <OrdersPage
              orders={orders}
              onStatusChange={async (id, status) => {
                await adminApi.updateOrderStatus(id, status);
                await loadAll();
              }}
            />
          )}

          {activeTab === 'dishes' && (
            <DishesPage
              dishes={dishes}
              categories={categories}
              onCreate={async (payload) => {
                await adminApi.createDish(payload);
                await loadAll();
              }}
              onToggleVeg={async (id, isVeg) => {
                await adminApi.updateDish(id, { isVeg });
                await loadAll();
              }}
              onToggleSpecial={async (id, isSpecial) => {
                await adminApi.updateDish(id, { isSpecial });
                await loadAll();
              }}
              onDelete={async (id) => {
                await adminApi.deleteDish(id);
                await loadAll();
              }}
            />
          )}

          {activeTab === 'categories' && (
            <CategoriesPage
              categories={categories}
              onCreate={async (payload) => {
                await adminApi.createCategory(payload);
                await loadAll();
              }}
              onDelete={async (id) => {
                await adminApi.deleteCategory(id);
                await loadAll();
              }}
            />
          )}

          {activeTab === 'contacts' && (
            <ContactsPage
              contacts={contacts}
              onToggleStatus={async (id, status) => {
                await adminApi.updateContactStatus(id, status);
                await loadAll();
              }}
            />
          )}
        </main>
      </div>
    </div>
  );
}

export default App;
