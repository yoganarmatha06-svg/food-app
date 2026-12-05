import { errorWithCors, jsonWithCors, optionsResponse } from '@/lib/cors';
import { serializeOrder } from '@/lib/serializers';
import { getSupabase } from '@/lib/supabase';
import type { PaymentMethod } from '@/types/hungry-red';

export const dynamic = 'force-dynamic';

const validPaymentMethods: PaymentMethod[] = ['COD', 'Online Payment'];

export async function OPTIONS() {
  return optionsResponse();
}

export async function GET(request: Request) {
  try {
    const { searchParams } = new URL(request.url);
    const idsParam = searchParams.get('ids')?.trim();
    const phoneParam = searchParams.get('phone')?.trim();

    const supabase = getSupabase();
    let query = supabase
      .from('orders')
      .select('*')
      .order('created_at', { ascending: false });

    if (idsParam) {
      const ids = idsParam
        .split(',')
        .map((id) => id.trim())
        .filter(Boolean);
      if (ids.length === 0) {
        return jsonWithCors({ orders: [] });
      }
      query = query.in('id', ids);
    } else if (phoneParam) {
      query = query.eq('customer_phone', phoneParam);
    }

    const { data, error } = await query;

    if (error) {
      return errorWithCors(error.message, 500);
    }

    return jsonWithCors({ orders: (data ?? []).map(serializeOrder) });
  } catch (err) {
    return errorWithCors(
      err instanceof Error ? err.message : 'Failed to load orders.',
      500,
    );
  }
}

export async function POST(request: Request) {
  try {
    const body = (await request.json()) as {
      customerName?: string;
      customerPhone?: string;
      address?: string;
      restaurantName?: string;
      itemsSummary?: string;
      totalAmount?: number;
      paymentMethod?: string;
    };

    const customerName = body.customerName?.trim();
    const customerPhone = body.customerPhone?.trim() ?? '';
    const itemsSummary = body.itemsSummary?.trim();
    const totalAmount = Number(body.totalAmount ?? 0);
    const rawPayment = body.paymentMethod?.trim() || 'COD';

    if (!customerName || !itemsSummary) {
      return errorWithCors('customerName and itemsSummary are required.');
    }

    if (!/^\d{10}$/.test(customerPhone)) {
      return errorWithCors('customerPhone must be a valid 10-digit phone number.');
    }

    if (!Number.isFinite(totalAmount) || totalAmount < 0) {
      return errorWithCors('totalAmount must be a valid non-negative number.');
    }

    if (!validPaymentMethods.includes(rawPayment as PaymentMethod)) {
      return errorWithCors('paymentMethod must be COD or Online Payment.');
    }

    const paymentMethod = rawPayment as PaymentMethod;
    const orderId = `ORD-${Date.now().toString().slice(-4)}${Math.floor(10 + Math.random() * 90)}`;
    const basePayload = {
      id: orderId,
      customer_name: customerName,
      customer_phone: customerPhone,
      address: body.address?.trim() || '12, MG Road, Bengaluru',
      restaurant_name: body.restaurantName?.trim() || 'Hungry Red Kitchen',
      items_summary: itemsSummary,
      total_amount: totalAmount,
      status: 'Pending',
    };

    const supabase = getSupabase();
    let { data, error } = await supabase
      .from('orders')
      .insert({
        ...basePayload,
        payment_method: paymentMethod,
      })
      .select('*')
      .single();

    // If the Supabase table hasn't had `payment_method` migrated yet, fall back
    // cleanly so customer orders still persist rather than failing with PGRST204.
    if (error && (error.code === 'PGRST204' || error.message.includes('payment_method'))) {
      const retry = await supabase
        .from('orders')
        .insert(basePayload)
        .select('*')
        .single();
      data = retry.data;
      error = retry.error;
      if (!error && data) {
        return jsonWithCors(
          {
            order: {
              ...serializeOrder(data),
              paymentMethod,
            },
          },
          201,
        );
      }
    }

    if (error || !data) {
      return errorWithCors(error?.message ?? 'Failed to save order.', 500);
    }

    return jsonWithCors({ order: serializeOrder(data) }, 201);
  } catch {
    return errorWithCors('Invalid order payload.');
  }
}
