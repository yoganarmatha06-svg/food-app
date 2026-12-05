import { CheckCircle2 } from 'lucide-react';
import type { ContactInquiry } from '../types';

interface ContactsPageProps {
  contacts: ContactInquiry[];
  onToggleStatus: (id: string, status: 'New' | 'Resolved') => Promise<void>;
}

export function ContactsPage({ contacts, onToggleStatus }: ContactsPageProps) {
  return (
    <div className="card">
      <div className="card-header">
        <div>
          <h2 style={{ margin: 0, fontSize: 18, fontWeight: 800 }}>
            Customer & Partner Inquiries ({contacts.length})
          </h2>
          <p style={{ margin: '4px 0 0', fontSize: 13, color: 'var(--hr-muted)' }}>
            Messages submitted from the Flutter app Contact Us form appear here
          </p>
        </div>
      </div>

      {contacts.length === 0 ? (
        <div style={{ color: 'var(--hr-muted)', padding: '20px 0' }}>
          No inquiries yet.
        </div>
      ) : (
        <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
          {contacts.map((inquiry) => (
            <div
              key={inquiry.id}
              style={{
                border: '1px solid var(--hr-border)',
                borderRadius: 14,
                padding: 16,
                background:
                  inquiry.status === 'New' ? 'var(--hr-bg)' : '#ffffff',
              }}
            >
              <div
                style={{
                  display: 'flex',
                  justifyContent: 'space-between',
                  alignItems: 'center',
                  gap: 10,
                  flexWrap: 'wrap',
                  marginBottom: 8,
                }}
              >
                <div style={{ display: 'flex', alignItems: 'center', gap: 10 }}>
                  <span style={{ fontWeight: 800 }}>{inquiry.subject}</span>
                  <span className="badge badge-red">{inquiry.referenceId}</span>
                  <span
                    className={`badge ${
                      inquiry.status === 'Resolved'
                        ? 'badge-green'
                        : 'badge-amber'
                    }`}
                  >
                    {inquiry.status}
                  </span>
                </div>

                <button
                  type="button"
                  className={`btn ${
                    inquiry.status === 'Resolved' ? 'btn-outline' : 'btn-primary'
                  }`}
                  style={{ padding: '6px 12px', fontSize: 12 }}
                  onClick={() =>
                    onToggleStatus(
                      inquiry.id,
                      inquiry.status === 'New' ? 'Resolved' : 'New',
                    )
                  }
                >
                  <CheckCircle2 size={14} />
                  <span>
                    {inquiry.status === 'New'
                      ? 'Mark Resolved'
                      : 'Reopen Inquiry'}
                  </span>
                </button>
              </div>

              <p style={{ margin: '0 0 10px', fontSize: 14, lineHeight: 1.5 }}>
                {inquiry.message}
              </p>

              <div style={{ fontSize: 12.5, color: 'var(--hr-muted)' }}>
                From <strong>{inquiry.name}</strong> ({inquiry.email}
                {inquiry.phone ? ` • ${inquiry.phone}` : ''})
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
