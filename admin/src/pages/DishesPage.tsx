import { useState, type FormEvent } from 'react';
import { Flame, Plus, Trash2 } from 'lucide-react';
import type { Category, FoodItem } from '../types';

interface DishesPageProps {
  dishes: FoodItem[];
  categories: Category[];
  onCreate: (payload: {
    name: string;
    category: string;
    price: number;
    originalPrice?: number;
    prepTime: string;
    isVeg: boolean;
    isSpecial: boolean;
    badgeLabel?: string;
    imageUrl?: string;
  }) => Promise<void>;
  onToggleVeg: (id: string, isVeg: boolean) => Promise<void>;
  onToggleSpecial: (id: string, isSpecial: boolean) => Promise<void>;
  onDelete: (id: string) => Promise<void>;
}

export function DishesPage({
  dishes,
  categories,
  onCreate,
  onToggleVeg,
  onToggleSpecial,
  onDelete,
}: DishesPageProps) {
  const [name, setName] = useState('');
  const [category, setCategory] = useState(
    categories[0]?.title ?? 'South Indian',
  );
  const [price, setPrice] = useState('199');
  const [originalPrice, setOriginalPrice] = useState('');
  const [prepTime, setPrepTime] = useState('20 min');
  const [badgeLabel, setBadgeLabel] = useState('');
  const [imageUrl, setImageUrl] = useState('');
  const [isVeg, setIsVeg] = useState(true);
  const [isSpecial, setIsSpecial] = useState(false);
  const [dietFilter, setDietFilter] = useState<'all' | 'veg' | 'non-veg'>('all');
  const [saving, setSaving] = useState(false);

  const visibleDishes = dishes.filter((dish) => {
    if (dietFilter === 'veg') return dish.isVeg;
    if (dietFilter === 'non-veg') return !dish.isVeg;
    return true;
  });

  async function handleSubmit(e: FormEvent) {
    e.preventDefault();
    if (!name.trim() || !price) return;
    setSaving(true);
    try {
      await onCreate({
        name: name.trim(),
        category,
        price: Number(price),
        originalPrice: originalPrice ? Number(originalPrice) : undefined,
        prepTime: prepTime.trim(),
        isVeg,
        isSpecial,
        badgeLabel: badgeLabel.trim() || undefined,
        imageUrl: imageUrl.trim() || undefined,
      });
      setName('');
      setOriginalPrice('');
      setBadgeLabel('');
      setImageUrl('');
      setIsSpecial(false);
    } finally {
      setSaving(false);
    }
  }

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 20 }}>
      <form className="card" onSubmit={handleSubmit}>
        <div className="card-header">
          <h2 style={{ margin: 0, fontSize: 17, fontWeight: 800 }}>
            Add Menu Dish
          </h2>
        </div>

        <div className="form-grid">
          <input
            className="input"
            placeholder="Dish Name *"
            value={name}
            onChange={(e) => setName(e.target.value)}
            required
          />
          <select
            className="select"
            value={category}
            onChange={(e) => setCategory(e.target.value)}
          >
            {categories.map((cat) => (
              <option key={cat.id} value={cat.title}>
                {cat.title}
              </option>
            ))}
          </select>
          <input
            className="input"
            type="number"
            min="1"
            placeholder="Price (₹) *"
            value={price}
            onChange={(e) => setPrice(e.target.value)}
            required
          />
          <input
            className="input"
            type="number"
            min="1"
            placeholder="Original Price (optional)"
            value={originalPrice}
            onChange={(e) => setOriginalPrice(e.target.value)}
          />
          <input
            className="input"
            placeholder="Prep Time (e.g. 20 min)"
            value={prepTime}
            onChange={(e) => setPrepTime(e.target.value)}
          />
          <input
            className="input"
            placeholder="Badge (e.g. Bestseller, -20%)"
            value={badgeLabel}
            onChange={(e) => setBadgeLabel(e.target.value)}
          />
          <input
            className="input"
            placeholder="Image URL (optional)"
            value={imageUrl}
            onChange={(e) => setImageUrl(e.target.value)}
          />
        </div>

        <div
          style={{
            display: 'flex',
            alignItems: 'center',
            gap: 20,
            marginTop: 14,
            flexWrap: 'wrap',
          }}
        >
          <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
            <label style={{ display: 'flex', alignItems: 'center', gap: 6, fontSize: 13.5, fontWeight: 600, cursor: 'pointer' }}>
              <input
                type="radio"
                name="dishDiet"
                checked={isVeg}
                onChange={() => setIsVeg(true)}
              />
              <span className="badge badge-green">Veg</span>
            </label>
            <label style={{ display: 'flex', alignItems: 'center', gap: 6, fontSize: 13.5, fontWeight: 600, cursor: 'pointer' }}>
              <input
                type="radio"
                name="dishDiet"
                checked={!isVeg}
                onChange={() => setIsVeg(false)}
              />
              <span className="badge badge-red">Non-Veg</span>
            </label>
          </div>
          <label style={{ display: 'flex', alignItems: 'center', gap: 7, fontSize: 13.5, fontWeight: 600 }}>
            <input
              type="checkbox"
              checked={isSpecial}
              onChange={(e) => setIsSpecial(e.target.checked)}
            />
            Mark as Today's Special
          </label>
          <button type="submit" className="btn btn-primary" disabled={saving}>
            <Plus size={16} />
            <span>{saving ? 'Adding...' : 'Add Dish'}</span>
          </button>
        </div>
      </form>

      <div className="card">
        <div className="card-header">
          <h2 style={{ margin: 0, fontSize: 17, fontWeight: 800 }}>
            Menu Items ({visibleDishes.length})
          </h2>
          <div style={{ display: 'flex', gap: 8, flexWrap: 'wrap' }}>
            <button
              type="button"
              className={`btn ${dietFilter === 'all' ? 'btn-primary' : 'btn-outline'}`}
              style={{ padding: '6px 12px', fontSize: 12 }}
              onClick={() => setDietFilter('all')}
            >
              All ({dishes.length})
            </button>
            <button
              type="button"
              className={`btn ${dietFilter === 'veg' ? 'btn-primary' : 'btn-outline'}`}
              style={{ padding: '6px 12px', fontSize: 12 }}
              onClick={() => setDietFilter('veg')}
            >
              Veg ({dishes.filter((d) => d.isVeg).length})
            </button>
            <button
              type="button"
              className={`btn ${dietFilter === 'non-veg' ? 'btn-primary' : 'btn-outline'}`}
              style={{ padding: '6px 12px', fontSize: 12 }}
              onClick={() => setDietFilter('non-veg')}
            >
              Non-Veg ({dishes.filter((d) => !d.isVeg).length})
            </button>
          </div>
        </div>

        <div className="table-wrap">
          <table>
            <thead>
              <tr>
                <th>Dish</th>
                <th>Category</th>
                <th>Price</th>
                <th>Diet</th>
                <th>Special</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              {visibleDishes.map((dish) => (
                <tr key={dish.id}>
                  <td>
                    <div style={{ display: 'flex', alignItems: 'center', gap: 10 }}>
                      <img className="thumb" src={dish.imageUrl} alt={dish.name} />
                      <div>
                        <div style={{ fontWeight: 700 }}>{dish.name}</div>
                        <div style={{ fontSize: 12, color: 'var(--hr-muted)' }}>
                          {dish.prepTime}
                        </div>
                      </div>
                    </div>
                  </td>
                  <td>
                    <span className="badge badge-red">{dish.category}</span>
                  </td>
                  <td>
                    <span style={{ fontWeight: 800 }}>₹{dish.price}</span>
                    {dish.originalPrice && (
                      <span
                        style={{
                          marginLeft: 6,
                          fontSize: 12,
                          color: 'var(--hr-muted)',
                          textDecoration: 'line-through',
                        }}
                      >
                        ₹{dish.originalPrice}
                      </span>
                    )}
                  </td>
                  <td>
                    <button
                      type="button"
                      className={`badge ${
                        dish.isVeg ? 'badge-green' : 'badge-red'
                      }`}
                      style={{ border: 'none', cursor: 'pointer' }}
                      title="Click to switch Veg / Non-Veg"
                      onClick={() => onToggleVeg(dish.id, !dish.isVeg)}
                    >
                      {dish.isVeg ? 'Veg' : 'Non-Veg'}
                    </button>
                  </td>
                  <td>
                    <button
                      type="button"
                      className={`btn ${
                        dish.isSpecial ? 'btn-primary' : 'btn-outline'
                      }`}
                      style={{ padding: '6px 12px', fontSize: 12 }}
                      onClick={() => onToggleSpecial(dish.id, !dish.isSpecial)}
                    >
                      <Flame size={13} />
                      <span>{dish.isSpecial ? 'Special' : 'Normal'}</span>
                    </button>
                  </td>
                  <td>
                    <button
                      type="button"
                      className="btn btn-danger-soft"
                      style={{ padding: '7px 10px' }}
                      onClick={() => onDelete(dish.id)}
                      aria-label={`Delete ${dish.name}`}
                    >
                      <Trash2 size={15} />
                    </button>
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
