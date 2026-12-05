import type { OrderRecord, OrderStatus } from '../types';

interface OrdersPageProps {
  orders: OrderRecord[];
  onStatusChange: (id: string, status: OrderStatus) => Promise<void>;
}

const statuses: OrderStatus[] = [
  'Pending',
  'Preparing',
  'Out for Delivery',
  'Delivered',
  'Cancelled',
];

export function OrdersPage({ orders, onStatusChange }: OrdersPageProps) {
  return (
    <div className="card">
      <div className="card-header">
        <div>
          <h2 style={{ margin: 0, fontSize: 18, fontWeight: 800 }}>
            Live Orders ({orders.length})
          </h2>
          <p style={{ margin: '4px 0 0', fontSize: 13, color: 'var(--hr-muted)' }}>
            Update preparation & delivery progress in real time
          </p>
        </div>
      </div>

      <div className="table-wrap">
        <table>
          <thead>
            <tr>
              <th>Order ID</th>
              <th>Customer & Address</th>
              <th>Items</th>
              <th>Amount</th>
              <th>Payment</th>
              <th>Status</th>
            </tr>
          </thead>
          <tbody>
            {orders.map((order) => (
              <tr key={order.id}>
                <td style={{ fontWeight: 800 }}>{order.id}</td>
                <td>
                  <div style={{ fontWeight: 700 }}>{order.customerName}</div>
                  <div style={{ fontSize: 12, color: 'var(--hr-muted)' }}>
                    {order.address}
                  </div>
                </td>
                <td style={{ maxWidth: 240 }}>{order.itemsSummary}</td>
                <td style={{ fontWeight: 800 }}>₹{order.totalAmount}</td>
                <td>
                  <span
                    className={`badge ${
                      order.paymentMethod === 'Online Payment'
                        ? 'badge-green'
                        : 'badge-amber'
                    }`}
                  >
                    {order.paymentMethod ?? 'COD'}
                  </span>
                </td>
                <td>
                  <select
                    className="select"
                    style={{ minWidth: 160 }}
                    value={order.status}
                    onChange={(e) =>
                      onStatusChange(order.id, e.target.value as OrderStatus)
                    }
                  >
                    {statuses.map((st) => (
                      <option key={st} value={st}>
                        {st}
                      </option>
                    ))}
                  </select>
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
}
