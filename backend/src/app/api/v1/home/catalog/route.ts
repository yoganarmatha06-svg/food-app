import { errorWithCors, jsonWithCors, optionsResponse } from '@/lib/cors';
import {
  serializeBanner,
  serializeCategory,
  serializeFoodItem,
  serializeLocation,
  serializeRestaurant,
} from '@/lib/serializers';
import { getSupabase } from '@/lib/supabase';

export const dynamic = 'force-dynamic';

export async function OPTIONS() {
  return optionsResponse();
}

export async function GET() {
  try {
    const supabase = getSupabase();
    const [bannersRes, categoriesRes, restaurantsRes, foodItemsRes, locationsRes] =
      await Promise.all([
        supabase.from('banners').select('*').order('created_at', { ascending: true }),
        supabase.from('categories').select('*').order('created_at', { ascending: true }),
        supabase.from('restaurants').select('*').order('created_at', { ascending: false }),
        supabase.from('food_items').select('*').order('created_at', { ascending: false }),
        supabase
          .from('delivery_locations')
          .select('*')
          .order('created_at', { ascending: true }),
      ]);

    const firstError =
      bannersRes.error ||
      categoriesRes.error ||
      restaurantsRes.error ||
      foodItemsRes.error ||
      locationsRes.error;

    if (firstError) {
      return errorWithCors(firstError.message, 500);
    }

    return jsonWithCors({
      banners: (bannersRes.data ?? []).map(serializeBanner),
      categories: (categoriesRes.data ?? []).map(serializeCategory),
      restaurants: (restaurantsRes.data ?? []).map(serializeRestaurant),
      foodItems: (foodItemsRes.data ?? []).map(serializeFoodItem),
      locations: (locationsRes.data ?? []).map(serializeLocation),
    });
  } catch (err) {
    return errorWithCors(
      err instanceof Error ? err.message : 'Failed to load catalog.',
      500,
    );
  }
}
