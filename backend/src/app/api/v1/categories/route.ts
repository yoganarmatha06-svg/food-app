import { errorWithCors, jsonWithCors, optionsResponse } from '@/lib/cors';
import { serializeCategory } from '@/lib/serializers';
import { getSupabase } from '@/lib/supabase';

export const dynamic = 'force-dynamic';

export async function OPTIONS() {
  return optionsResponse();
}

export async function GET() {
  try {
    const supabase = getSupabase();
    const { data, error } = await supabase
      .from('categories')
      .select('*')
      .order('created_at', { ascending: true });

    if (error) {
      return errorWithCors(error.message, 500);
    }

    return jsonWithCors({ categories: (data ?? []).map(serializeCategory) });
  } catch (err) {
    return errorWithCors(
      err instanceof Error ? err.message : 'Failed to load categories.',
      500,
    );
  }
}

export async function POST(request: Request) {
  try {
    const body = (await request.json()) as {
      title?: string;
      imageUrl?: string;
    };
    const title = body.title?.trim();
    const imageUrl = body.imageUrl?.trim();

    if (!title || !imageUrl) {
      return errorWithCors('Both title and imageUrl are required.');
    }

    const supabase = getSupabase();
    const { data, error } = await supabase
      .from('categories')
      .insert({
        id: `cat_${Date.now()}`,
        title,
        image_url: imageUrl,
      })
      .select('*')
      .single();

    if (error) {
      return errorWithCors(error.message, 500);
    }

    return jsonWithCors({ category: serializeCategory(data) }, 201);
  } catch {
    return errorWithCors('Invalid request body.');
  }
}
