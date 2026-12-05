import { errorWithCors, jsonWithCors, optionsResponse } from '@/lib/cors';
import { serializeOrder } from '@/lib/serializers';
import { getSupabase } from '@/lib/supabase';
import type { OrderStatus } from '@/types/hungry-red';

const validStatuses: OrderStatus[] = [
  'Pending',
  'Preparing',
  'Out for Delivery',
  'Delivered',
  'Cancelled',
];

export async function OPTIONS() {
  return optionsResponse();
}

export async function PATCH(
  request: Request,
  context: { params: Promise<{ id: string }> },
) {
  try {
    const { id } = await context.params;
    const body = (await request.json()) as { status?: OrderStatus };

    if (!body.status || !validStatuses.includes(body.status)) {
      return errorWithCors('Valid order status is required.');
    }

    const supabase = getSupabase();
    const { data: order, error } = await supabase
      .from('orders')
      .update({ status: body.status })
      .eq('id', id)
      .select('*')
      .maybeSingle();

    if (error) {
      return errorWithCors(error.message, 500);
    }
    if (!order) {
      return errorWithCors('Order not found.', 404);
    }

    return jsonWithCors({ order: serializeOrder(order) });
  } catch {
    return errorWithCors('Invalid order status payload.');
  }
}
