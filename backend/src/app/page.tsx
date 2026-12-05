export default function ApiHomePage() {
  return (
    <main
      style={{
        minHeight: '100vh',
        display: 'grid',
        placeItems: 'center',
        background: '#FFF1F0',
        color: '#202124',
        padding: '24px',
      }}
    >
      <div
        style={{
          background: '#FFFFFF',
          border: '1px solid #EEEEEE',
          borderRadius: '16px',
          padding: '28px',
          maxWidth: '560px',
          width: '100%',
        }}
      >
        <span
          style={{
            display: 'inline-block',
            background: '#E53935',
            color: '#FFFFFF',
            fontWeight: 700,
            fontSize: '12px',
            padding: '4px 10px',
            borderRadius: '999px',
          }}
        >
          HUNGRY RED API • NEXT.JS
        </span>
        <h1 style={{ margin: '14px 0 8px', fontSize: '24px' }}>
          Hungry Red Unified Backend
        </h1>
        <p style={{ margin: '0 0 16px', color: '#757575', lineHeight: 1.5 }}>
          Serving both the <strong>Flutter Customer App</strong> and the{' '}
          <strong>React Admin Panel</strong>.
        </p>
        <ul style={{ margin: 0, paddingLeft: '18px', lineHeight: 1.8 }}>
          <li>
            <code>GET /api/v1/health</code>
          </li>
          <li>
            <code>GET /api/v1/home/catalog</code>
          </li>
          <li>
            <code>GET, POST /api/v1/categories</code>
          </li>
          <li>
            <code>GET, POST /api/v1/restaurants</code>
          </li>
          <li>
            <code>GET, POST /api/v1/dishes</code>
          </li>
          <li>
            <code>GET, POST /api/v1/orders</code>
          </li>
          <li>
            <code>GET, POST /api/v1/contact</code>
          </li>
          <li>
            <code>GET /api/v1/admin/stats</code>
          </li>
        </ul>
      </div>
    </main>
  );
}
