import { errorWithCors, jsonWithCors, optionsResponse } from '@/lib/cors';
import { serializeRestaurant } from '@/lib/serializers';
import { getSupabase } from '@/lib/supabase';

export const dynamic = 'force-dynamic';

export async function OPTIONS() {
  return optionsResponse();
}

export async function GET() {
  try {
    const supabase = getSupabase();
    const { data, error } = await supabase
      .from('restaurants')
      .select('*')
      .order('created_at', { ascending: false });

    if (error) {
      return errorWithCors(error.message, 500);
    }

    return jsonWithCors({ restaurants: (data ?? []).map(serializeRestaurant) });
  } catch (err) {
    return errorWithCors(
      err instanceof Error ? err.message : 'Failed to load restaurants.',
      500,
    );
  }
}

export async function POST(request: Request) {
  try {
    const body = (await request.json()) as {
      name?: string;
      imageUrl?: string;
      rating?: number;
      deliveryTime?: string;
      cuisine?: string;
      deliveryInfo?: string;
      discountTag?: string;
      distance?: string;
      isPromoted?: boolean;
    };

    if (!body.name?.trim() || !body.cuisine?.trim()) {
      return errorWithCors('Restaurant name and cuisine are required.');
    }

    const supabase = getSupabase();
    const { data, error } = await supabase
      .from('restaurants')
      .insert({
        id: `rest_${Date.now()}`,
        name: body.name.trim(),
        image_url:
          body.imageUrl?.trim() ||
          'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=800&q=80',
        rating: Number(body.rating ?? 4.5),
        review_count: 1,
        delivery_time: body.deliveryTime?.trim() || '25-30 min',
        cuisine: body.cuisine.trim(),
        delivery_info: body.deliveryInfo?.trim() || 'Free delivery above ₹299',
        discount_tag: body.discountTag?.trim() || null,
        distance: body.distance?.trim() || '1.5 km',
        is_promoted: Boolean(body.isPromoted),
      })
      .select('*')
      .single();

    if (error) {
      return errorWithCors(error.message, 500);
    }

    return jsonWithCors({ restaurant: serializeRestaurant(data) }, 201);
  } catch {
    return errorWithCors('Invalid restaurant payload.');
  }
}
