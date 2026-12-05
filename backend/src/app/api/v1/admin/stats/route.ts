import { errorWithCors, jsonWithCors, optionsResponse } from '@/lib/cors';
import { serializeOrder } from '@/lib/serializers';
import { getSupabase } from '@/lib/supabase';

export const dynamic = 'force-dynamic';

export async function OPTIONS() {
  return optionsResponse();
}

export async function GET() {
  try {
    const supabase = getSupabase();
    const [ordersRes, restaurantsRes, dishesRes, categoriesRes, inquiriesRes] =
      await Promise.all([
        supabase.from('orders').select('*').order('created_at', { ascending: false }),
        supabase.from('restaurants').select('id', { count: 'exact', head: true }),
        supabase.from('food_items').select('id', { count: 'exact', head: true }),
        supabase.from('categories').select('id', { count: 'exact', head: true }),
        supabase
          .from('contact_inquiries')
          .select('id', { count: 'exact', head: true })
          .eq('status', 'New'),
      ]);

    const firstError =
      ordersRes.error ||
      restaurantsRes.error ||
      dishesRes.error ||
      categoriesRes.error ||
      inquiriesRes.error;

    if (firstError) {
      return errorWithCors(firstError.message, 500);
    }

    const orders = ordersRes.data ?? [];
    const totalRevenue = orders
      .filter((order) => order.status !== 'Cancelled')
      .reduce((sum, order) => sum + order.total_amount, 0);

    const activeOrders = orders.filter(
      (order) => order.status !== 'Delivered' && order.status !== 'Cancelled',
    ).length;

    return jsonWithCors({
      totalRevenue,
      totalOrders: orders.length,
      activeOrders,
      totalRestaurants: restaurantsRes.count ?? 0,
      totalDishes: dishesRes.count ?? 0,
      totalCategories: categoriesRes.count ?? 0,
      openInquiries: inquiriesRes.count ?? 0,
      recentOrders: orders.slice(0, 5).map(serializeOrder),
    });
  } catch (err) {
    return errorWithCors(
      err instanceof Error ? err.message : 'Failed to load admin stats.',
      500,
    );
  }
}
