import { errorWithCors, jsonWithCors, optionsResponse } from '@/lib/cors';
import { serializeCategory } from '@/lib/serializers';
import { getSupabase } from '@/lib/supabase';

export async function OPTIONS() {
  return optionsResponse();
}

export async function DELETE(
  _request: Request,
  context: { params: Promise<{ id: string }> },
) {
  try {
    const { id } = await context.params;
    const supabase = getSupabase();
    const { data: removed, error } = await supabase
      .from('categories')
      .delete()
      .eq('id', id)
      .select('*')
      .maybeSingle();

    if (error) {
      return errorWithCors(error.message, 500);
    }
    if (!removed) {
      return errorWithCors('Category not found.', 404);
    }

    return jsonWithCors({ deleted: serializeCategory(removed) });
  } catch (err) {
    return errorWithCors(
      err instanceof Error ? err.message : 'Failed to delete category.',
      500,
    );
  }
}
