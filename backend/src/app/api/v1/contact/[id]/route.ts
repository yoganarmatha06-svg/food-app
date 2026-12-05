import { errorWithCors, jsonWithCors, optionsResponse } from '@/lib/cors';
import { serializeContact } from '@/lib/serializers';
import { getSupabase } from '@/lib/supabase';

export async function OPTIONS() {
  return optionsResponse();
}

export async function PATCH(
  request: Request,
  context: { params: Promise<{ id: string }> },
) {
  try {
    const { id } = await context.params;
    const body = (await request.json()) as { status?: 'New' | 'Resolved' };
    if (body.status !== 'New' && body.status !== 'Resolved') {
      return errorWithCors('Status must be New or Resolved.');
    }

    const supabase = getSupabase();
    const { data: inquiry, error } = await supabase
      .from('contact_inquiries')
      .update({ status: body.status })
      .eq('id', id)
      .select('*')
      .maybeSingle();

    if (error) {
      return errorWithCors(error.message, 500);
    }
    if (!inquiry) {
      return errorWithCors('Inquiry not found.', 404);
    }

    return jsonWithCors({ inquiry: serializeContact(inquiry) });
  } catch {
    return errorWithCors('Invalid inquiry status update.');
  }
}
