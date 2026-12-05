import { errorWithCors, jsonWithCors, optionsResponse } from '@/lib/cors';
import { serializeFoodItem } from '@/lib/serializers';
import { getSupabase } from '@/lib/supabase';

export const dynamic = 'force-dynamic';

export async function OPTIONS() {
  return optionsResponse();
}

export async function GET() {
  try {
    const supabase = getSupabase();
    const { data, error } = await supabase
      .from('food_items')
      .select('*')
      .order('created_at', { ascending: false });

    if (error) {
      return errorWithCors(error.message, 500);
    }

    return jsonWithCors({ dishes: (data ?? []).map(serializeFoodItem) });
  } catch (err) {
    return errorWithCors(
      err instanceof Error ? err.message : 'Failed to load dishes.',
      500,
    );
  }
}

export async function POST(request: Request) {
  try {
    const body = (await request.json()) as {
      name?: string;
      imageUrl?: string;
      price?: number;
      originalPrice?: number;
      rating?: number;
      badgeLabel?: string;
      category?: string;
      restaurantName?: string;
      description?: string;
      isVeg?: boolean;
      isSpecial?: boolean;
      isRecommended?: boolean;
      isTrending?: boolean;
      prepTime?: string;
    };

    if (!body.name?.trim() || !body.category?.trim() || body.price === undefined) {
      return errorWithCors('Dish name, category, and price are required.');
    }

    const supabase = getSupabase();
    const { data, error } = await supabase
      .from('food_items')
      .insert({
        id: `food_${Date.now()}`,
        name: body.name.trim(),
        image_url:
          body.imageUrl?.trim() ||
          'https://images.unsplash.com/photo-1589302168068-964664d93dc0?auto=format&fit=crop&w=600&q=80',
        price: Number(body.price),
        original_price: body.originalPrice ? Number(body.originalPrice) : null,
        rating: Number(body.rating ?? 4.6),
        review_count_label: null,
        badge_label: body.badgeLabel?.trim() || null,
        category: body.category.trim(),
        restaurant_name: body.restaurantName?.trim() || 'Hungry Red Kitchen',
        description:
          body.description?.trim() || 'Freshly prepared with signature spices',
        is_veg: Boolean(body.isVeg ?? true),
        is_special: Boolean(body.isSpecial),
        is_recommended: Boolean(body.isRecommended ?? true),
        is_trending: Boolean(body.isTrending),
        prep_time: body.prepTime?.trim() || '20 min',
      })
      .select('*')
      .single();

    if (error) {
      return errorWithCors(error.message, 500);
    }

    return jsonWithCors({ dish: serializeFoodItem(data) }, 201);
  } catch {
    return errorWithCors('Invalid dish payload.');
  }
}
