import { useState, type FormEvent } from 'react';
import { Plus, Trash2 } from 'lucide-react';
import type { Category } from '../types';

interface CategoriesPageProps {
  categories: Category[];
  onCreate: (payload: { title: string; imageUrl: string }) => Promise<void>;
  onDelete: (id: string) => Promise<void>;
}

export function CategoriesPage({
  categories,
  onCreate,
  onDelete,
}: CategoriesPageProps) {
  const [title, setTitle] = useState('');
  const [imageUrl, setImageUrl] = useState('');
  const [saving, setSaving] = useState(false);

  async function handleSubmit(e: FormEvent) {
    e.preventDefault();
    if (!title.trim()) return;
    setSaving(true);
    try {
      await onCreate({
        title: title.trim(),
        imageUrl:
          imageUrl.trim() ||
          'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=400&q=80',
      });
      setTitle('');
      setImageUrl('');
    } finally {
      setSaving(false);
    }
  }

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 20 }}>
      <form className="card" onSubmit={handleSubmit}>
        <div className="card-header">
          <h2 style={{ margin: 0, fontSize: 17, fontWeight: 800 }}>
            Add Food Category
          </h2>
        </div>
        <div className="form-grid">
          <input
            className="input"
            placeholder="Category Title (e.g. Rolls, Wraps) *"
            value={title}
            onChange={(e) => setTitle(e.target.value)}
            required
          />
          <input
            className="input"
            placeholder="Category Image URL (optional)"
            value={imageUrl}
            onChange={(e) => setImageUrl(e.target.value)}
          />
        </div>
        <div style={{ marginTop: 14 }}>
          <button type="submit" className="btn btn-primary" disabled={saving}>
            <Plus size={16} />
            <span>{saving ? 'Adding...' : 'Add Category'}</span>
          </button>
        </div>
      </form>

      <div className="cards-grid">
        {categories.map((cat) => (
          <div
            key={cat.id}
            className="card"
            style={{
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'space-between',
              gap: 12,
              padding: 14,
            }}
          >
            <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
              <img
                src={cat.imageUrl}
                alt={cat.title}
                style={{
                  width: 50,
                  height: 50,
                  borderRadius: '50%',
                  objectFit: 'cover',
                  border: '2px solid var(--hr-light-bg)',
                }}
              />
              <div style={{ fontWeight: 700 }}>{cat.title}</div>
            </div>
            <button
              type="button"
              className="btn btn-danger-soft"
              style={{ padding: '7px 9px' }}
              onClick={() => onDelete(cat.id)}
              aria-label={`Delete ${cat.title}`}
            >
              <Trash2 size={15} />
            </button>
          </div>
        ))}
      </div>
    </div>
  );
}
