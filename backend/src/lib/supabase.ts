import { createClient, type SupabaseClient } from '@supabase/supabase-js';

export type CategoryRow = {
  id: string;
  title: string;
  image_url: string;
  created_at: string;
};

export type BannerRow = {
  id: string;
  title: string;
  subtitle: string;
  badge_text: string;
  promo_code: string;
  image_url: string;
  created_at: string;
};

export type DeliveryLocationRow = {
  id: string;
  label: string;
  address: string;
  created_at: string;
};

export type RestaurantRow = {
  id: string;
  name: string;
  image_url: string;
  rating: number;
  review_count: number;
  delivery_time: string;
  cuisine: string;
  delivery_info: string;
  discount_tag: string | null;
  distance: string;
  is_promoted: boolean;
  created_at: string;
};

export type FoodItemRow = {
  id: string;
  name: string;
  image_url: string;
  price: number;
  original_price: number | null;
  rating: number;
  review_count_label: string | null;
  badge_label: string | null;
  category: string;
  restaurant_name: string;
  description: string;
  is_veg: boolean;
  is_trending: boolean;
  is_recommended: boolean;
  is_special: boolean;
  prep_time: string;
  created_at: string;
};

export type OrderRow = {
  id: string;
  customer_name: string;
  customer_phone: string;
  address: string;
  restaurant_name: string;
  items_summary: string;
  total_amount: number;
  payment_method?: string | null;
  status: string;
  created_at: string;
};

export type ContactInquiryRow = {
  id: string;
  reference_id: string;
  name: string;
  email: string;
  phone: string;
  subject: string;
  message: string;
  status: string;
  created_at: string;
};

export type Database = {
  public: {
    Tables: {
      categories: {
        Row: CategoryRow;
        Insert: Omit<CategoryRow, 'created_at'> & { created_at?: string };
        Update: Partial<Omit<CategoryRow, 'id'>>;
        Relationships: [];
      };
      banners: {
        Row: BannerRow;
        Insert: Omit<BannerRow, 'created_at'> & { created_at?: string };
        Update: Partial<Omit<BannerRow, 'id'>>;
        Relationships: [];
      };
      delivery_locations: {
        Row: DeliveryLocationRow;
        Insert: Omit<DeliveryLocationRow, 'created_at'> & { created_at?: string };
        Update: Partial<Omit<DeliveryLocationRow, 'id'>>;
        Relationships: [];
      };
      restaurants: {
        Row: RestaurantRow;
        Insert: Omit<RestaurantRow, 'created_at'> & { created_at?: string };
        Update: Partial<Omit<RestaurantRow, 'id'>>;
        Relationships: [];
      };
      food_items: {
        Row: FoodItemRow;
        Insert: Omit<FoodItemRow, 'created_at'> & { created_at?: string };
        Update: Partial<Omit<FoodItemRow, 'id'>>;
        Relationships: [];
      };
      orders: {
        Row: OrderRow;
        Insert: Omit<OrderRow, 'created_at'> & { created_at?: string };
        Update: Partial<Omit<OrderRow, 'id'>>;
        Relationships: [];
      };
      contact_inquiries: {
        Row: ContactInquiryRow;
        Insert: Omit<ContactInquiryRow, 'created_at'> & { created_at?: string };
        Update: Partial<Omit<ContactInquiryRow, 'id'>>;
        Relationships: [];
      };
    };
    Views: Record<string, never>;
    Functions: Record<string, never>;
    Enums: Record<string, never>;
    CompositeTypes: Record<string, never>;
  };
};

let cachedClient: SupabaseClient<Database> | null = null;

/**
 * Lazily creates and caches the server-side Supabase client.
 */
export function getSupabase(): SupabaseClient<Database> {
  if (cachedClient) return cachedClient;

  const supabaseUrl =
    process.env.SUPABASE_URL || process.env.NEXT_PUBLIC_SUPABASE_URL;
  const supabaseKey =
    process.env.SUPABASE_SERVICE_ROLE_KEY ||
    process.env.SUPABASE_ANON_KEY ||
    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

  if (!supabaseUrl || !supabaseKey || supabaseUrl.includes('<PROJECT-REF>')) {
    throw new Error(
      'Supabase is not configured. Set SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY in backend/.env.local.',
    );
  }

  cachedClient = createClient<Database>(supabaseUrl, supabaseKey, {
    auth: {
      persistSession: false,
      autoRefreshToken: false,
    },
  });

  return cachedClient;
}
