import { errorWithCors, jsonWithCors, optionsResponse } from '@/lib/cors';

export async function OPTIONS() {
  return optionsResponse();
}

export async function POST(request: Request) {
  try {
    const body = (await request.json()) as {
      email?: string;
      password?: string;
    };

    const email = body.email?.trim().toLowerCase();
    const password = body.password ?? '';

    // Demo credentials for local development; replace with hashed DB user + JWT in production.
    if (email === 'admin@hungryred.com' && password === 'admin123') {
      return jsonWithCors({
        token: 'hr-demo-admin-jwt-token',
        admin: {
          name: 'Hungry Red Admin',
          email: 'admin@hungryred.com',
          role: 'super_admin',
        },
      });
    }

    return errorWithCors('Invalid admin email or password.', 401);
  } catch {
    return errorWithCors('Invalid login payload.');
  }
}
