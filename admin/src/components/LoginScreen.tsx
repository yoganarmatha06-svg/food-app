import { useState, type FormEvent } from 'react';
import { Lock, Mail } from 'lucide-react';
import { adminApi } from '../services/api';

interface LoginScreenProps {
  onLoginSuccess: (email: string) => void;
}

export function LoginScreen({ onLoginSuccess }: LoginScreenProps) {
  const [email, setEmail] = useState('admin@hungryred.com');
  const [password, setPassword] = useState('admin123');
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);

  async function handleSubmit(e: FormEvent) {
    e.preventDefault();
    setError(null);
    setLoading(true);
    try {
      const res = await adminApi.login(email, password);
      localStorage.setItem('hr_admin_token', res.token);
      localStorage.setItem('hr_admin_email', res.admin.email);
      onLoginSuccess(res.admin.email);
    } catch (err) {
      setError(
        err instanceof Error
          ? err.message
          : 'Unable to connect to Next.js API at port 3000.',
      );
    } finally {
      setLoading(false);
    }
  }

  return (
    <div
      style={{
        minHeight: '100vh',
        display: 'grid',
        placeItems: 'center',
        padding: 20,
      }}
    >
      <form
        className="card"
        style={{ width: '100%', maxWidth: 420, padding: 28 }}
        onSubmit={handleSubmit}
      >
        <div className="brand-box" style={{ padding: 0, marginBottom: 18 }}>
          <div className="brand-icon">HR</div>
          <div>
            <div style={{ fontWeight: 800, fontSize: 19 }}>Hungry Red Admin</div>
            <div style={{ fontSize: 12.5, color: 'var(--hr-muted)' }}>
              Sign in to manage menus, orders & inquiries
            </div>
          </div>
        </div>

        {error && (
          <div
            className="badge badge-red"
            style={{ width: '100%', padding: 10, borderRadius: 10, marginBottom: 14 }}
          >
            {error}
          </div>
        )}

        <label style={{ display: 'block', marginBottom: 14 }}>
          <div style={{ fontSize: 13, fontWeight: 700, marginBottom: 6 }}>
            Admin Email
          </div>
          <div style={{ position: 'relative' }}>
            <Mail
              size={16}
              style={{
                position: 'absolute',
                left: 12,
                top: 12,
                color: 'var(--hr-muted)',
              }}
            />
            <input
              className="input"
              style={{ paddingLeft: 36 }}
              type="email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              required
            />
          </div>
        </label>

        <label style={{ display: 'block', marginBottom: 18 }}>
          <div style={{ fontSize: 13, fontWeight: 700, marginBottom: 6 }}>
            Password
          </div>
          <div style={{ position: 'relative' }}>
            <Lock
              size={16}
              style={{
                position: 'absolute',
                left: 12,
                top: 12,
                color: 'var(--hr-muted)',
              }}
            />
            <input
              className="input"
              style={{ paddingLeft: 36 }}
              type="password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              required
            />
          </div>
        </label>

        <button
          type="submit"
          className="btn btn-primary"
          style={{ width: '100%', padding: '12px 16px' }}
          disabled={loading}
        >
          {loading ? 'Signing in...' : 'Sign In to Admin Panel'}
        </button>

        <div
          style={{
            marginTop: 14,
            fontSize: 12,
            color: 'var(--hr-muted)',
            textAlign: 'center',
          }}
        >
          Demo credentials pre-filled: <code>admin@hungryred.com</code> /{' '}
          <code>admin123</code>
        </div>
      </form>
    </div>
  );
}
