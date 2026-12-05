import { errorWithCors, jsonWithCors, optionsResponse } from '@/lib/cors';
import { serializeFoodItem } from '@/lib/serializers';
import { getSupabase, type Database } from '@/lib/supabase';

export async function OPTIONS() {
  return optionsResponse();
}

export async function PATCH(
  request: Request,
  context: { params: Promise<{ id: string }> },
) {
  try {
    const { id } = await context.params;
    const body = (await request.json()) as Partial<{
      name: string;
      price: number;
      originalPrice: number | null;
      isVeg: boolean;
      isSpecial: boolean;
      isRecommended: boolean;
      isTrending: boolean;
      badgeLabel: string;
    }>;

    const updates: Database['public']['Tables']['food_items']['Update'] = {
      ...(body.name !== undefined ? { name: body.name.trim() } : {}),
      ...(body.price !== undefined ? { price: Number(body.price) } : {}),
      ...(body.originalPrice !== undefined
        ? {
            original_price:
              body.originalPrice === null ? null : Number(body.originalPrice),
          }
        : {}),
      ...(body.isVeg !== undefined ? { is_veg: body.isVeg } : {}),
      ...(body.isSpecial !== undefined ? { is_special: body.isSpecial } : {}),
      ...(body.isRecommended !== undefined
        ? { is_recommended: body.isRecommended }
        : {}),
      ...(body.isTrending !== undefined ? { is_trending: body.isTrending } : {}),
      ...(body.badgeLabel !== undefined
        ? { badge_label: body.badgeLabel.trim() || null }
        : {}),
    };

    const supabase = getSupabase();
    const { data: dish, error } = await supabase
      .from('food_items')
      .update(updates)
      .eq('id', id)
      .select('*')
      .maybeSingle();

    if (error) {
      return errorWithCors(error.message, 500);
    }
    if (!dish) {
      return errorWithCors('Dish not found.', 404);
    }

    return jsonWithCors({ dish: serializeFoodItem(dish) });
  } catch {
    return errorWithCors('Invalid dish update payload.');
  }
}

export async function DELETE(
  _request: Request,
  context: { params: Promise<{ id: string }> },
) {
  try {
    const { id } = await context.params;
    const supabase = getSupabase();
    const { data: removed, error } = await supabase
      .from('food_items')
      .delete()
      .eq('id', id)
      .select('*')
      .maybeSingle();

    if (error) {
      return errorWithCors(error.message, 500);
    }
    if (!removed) {
      return errorWithCors('Dish not found.', 404);
    }

    return jsonWithCors({ deleted: serializeFoodItem(removed) });
  } catch (err) {
    return errorWithCors(
      err instanceof Error ? err.message : 'Failed to delete dish.',
      500,
    );
  }
}
