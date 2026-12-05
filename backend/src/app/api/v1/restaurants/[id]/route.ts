import { errorWithCors, jsonWithCors, optionsResponse } from '@/lib/cors';
import { serializeRestaurant } from '@/lib/serializers';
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
      cuisine: string;
      deliveryTime: string;
      deliveryInfo: string;
      discountTag: string;
      isPromoted: boolean;
      rating: number;
    }>;

    const updates: Database['public']['Tables']['restaurants']['Update'] = {
      ...(body.name !== undefined ? { name: body.name.trim() } : {}),
      ...(body.cuisine !== undefined ? { cuisine: body.cuisine.trim() } : {}),
      ...(body.deliveryTime !== undefined
        ? { delivery_time: body.deliveryTime.trim() }
        : {}),
      ...(body.deliveryInfo !== undefined
        ? { delivery_info: body.deliveryInfo.trim() }
        : {}),
      ...(body.discountTag !== undefined
        ? { discount_tag: body.discountTag.trim() || null }
        : {}),
      ...(body.isPromoted !== undefined ? { is_promoted: body.isPromoted } : {}),
      ...(body.rating !== undefined ? { rating: Number(body.rating) } : {}),
    };

    const supabase = getSupabase();
    const { data: restaurant, error } = await supabase
      .from('restaurants')
      .update(updates)
      .eq('id', id)
      .select('*')
      .maybeSingle();

    if (error) {
      return errorWithCors(error.message, 500);
    }
    if (!restaurant) {
      return errorWithCors('Restaurant not found.', 404);
    }

    return jsonWithCors({ restaurant: serializeRestaurant(restaurant) });
  } catch {
    return errorWithCors('Invalid update payload.');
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
      .from('restaurants')
      .delete()
      .eq('id', id)
      .select('*')
      .maybeSingle();

    if (error) {
      return errorWithCors(error.message, 500);
    }
    if (!removed) {
      return errorWithCors('Restaurant not found.', 404);
    }

    return jsonWithCors({ deleted: serializeRestaurant(removed) });
  } catch (err) {
    return errorWithCors(
      err instanceof Error ? err.message : 'Failed to delete restaurant.',
      500,
    );
  }
}
