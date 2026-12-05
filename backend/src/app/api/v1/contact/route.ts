import { errorWithCors, jsonWithCors, optionsResponse } from '@/lib/cors';
import { serializeContact } from '@/lib/serializers';
import { getSupabase } from '@/lib/supabase';

export const dynamic = 'force-dynamic';

export async function OPTIONS() {
  return optionsResponse();
}

export async function GET() {
  try {
    const supabase = getSupabase();
    const { data, error } = await supabase
      .from('contact_inquiries')
      .select('*')
      .order('created_at', { ascending: false });

    if (error) {
      return errorWithCors(error.message, 500);
    }

    return jsonWithCors({ contacts: (data ?? []).map(serializeContact) });
  } catch (err) {
    return errorWithCors(
      err instanceof Error ? err.message : 'Failed to load inquiries.',
      500,
    );
  }
}

export async function POST(request: Request) {
  try {
    const body = (await request.json()) as {
      name?: string;
      email?: string;
      phone?: string;
      subject?: string;
      message?: string;
    };

    const phone = body.phone?.trim() || '';

    if (
      !body.name?.trim() ||
      !body.email?.trim() ||
      !body.subject?.trim() ||
      !body.message?.trim()
    ) {
      return errorWithCors('Name, email, subject, and message are required.');
    }

    if (!/^\d{10}$/.test(phone)) {
      return errorWithCors('Phone number must be exactly 10 digits.');
    }

    const referenceId = `HR-${Date.now().toString().slice(-5)}`;
    const supabase = getSupabase();
    const { data: inquiry, error } = await supabase
      .from('contact_inquiries')
      .insert({
        id: `con_${Date.now()}`,
        reference_id: referenceId,
        name: body.name.trim(),
        email: body.email.trim(),
        phone,
        subject: body.subject.trim(),
        message: body.message.trim(),
        status: 'New',
      })
      .select('*')
      .single();

    if (error) {
      return errorWithCors(error.message, 500);
    }

    return jsonWithCors(
      {
        success: true,
        referenceId,
        message: `Thank you, ${inquiry.name}! Your inquiry has been received. Our team will respond shortly.`,
        inquiry: serializeContact(inquiry),
      },
      201,
    );
  } catch {
    return errorWithCors('Invalid contact payload.');
  }
}
