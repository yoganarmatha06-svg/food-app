import { NextResponse } from 'next/server';

const corsHeaders: Record<string, string> = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, POST, PUT, PATCH, DELETE, OPTIONS',
  'Access-Control-Allow-Headers': 'Content-Type, Authorization, X-Requested-With',
};

export function jsonWithCors<T>(data: T, status = 200) {
  return NextResponse.json(data, { status, headers: corsHeaders });
}

export function errorWithCors(message: string, status = 400) {
  return NextResponse.json({ error: message, message }, { status, headers: corsHeaders });
}

export function optionsResponse() {
  return new NextResponse(null, { status: 204, headers: corsHeaders });
}
