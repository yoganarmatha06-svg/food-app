import { jsonWithCors, optionsResponse } from '@/lib/cors';
import { getSupabase } from '@/lib/supabase';

export const dynamic = 'force-dynamic';

export async function OPTIONS() {
  return optionsResponse();
}

export async function GET() {
  try {
    const supabase = getSupabase();
    const { error } = await supabase.from('categories').select('id').limit(1);

    if (error) {
      throw error;
    }

    return jsonWithCors({
      status: 'ok',
      service: 'hungry-red-nextjs-api',
      database: 'connected',
      timestamp: new Date().toISOString(),
    });
  } catch (err) {
    const message =
      err && typeof err === 'object' && 'message' in err
        ? String((err as { message: unknown }).message)
        : 'Database connection failed';
    return jsonWithCors(
      {
        status: 'error',
        service: 'hungry-red-nextjs-api',
        database: 'disconnected',
        error: message,
        timestamp: new Date().toISOString(),
      },
      503,
    );
  }
}
