import type {
  BannerRow,
  CategoryRow,
  ContactInquiryRow,
  DeliveryLocationRow,
  FoodItemRow,
  OrderRow,
  RestaurantRow,
} from '@/lib/supabase';
import type {
  Banner,
  Category,
  ContactInquiry,
  DeliveryLocation,
  FoodItem,
  OrderRecord,
  OrderStatus,
  PaymentMethod,
  Restaurant,
} from '@/types/hungry-red';

export function serializeCategory(row: CategoryRow): Category {
  return {
    id: row.id,
    title: row.title,
    imageUrl: row.image_url,
  };
}

export function serializeBanner(row: BannerRow): Banner {
  return {
    id: row.id,
    title: row.title,
    subtitle: row.subtitle,
    badgeText: row.badge_text,
    promoCode: row.promo_code,
    imageUrl: row.image_url,
  };
}

export function serializeLocation(row: DeliveryLocationRow): DeliveryLocation {
  return {
    id: row.id,
    label: row.label,
    address: row.address,
  };
}

export function serializeRestaurant(row: RestaurantRow): Restaurant {
  return {
    id: row.id,
    name: row.name,
    imageUrl: row.image_url,
    rating: row.rating,
    reviewCount: row.review_count,
    deliveryTime: row.delivery_time,
    cuisine: row.cuisine,
    deliveryInfo: row.delivery_info,
    ...(row.discount_tag ? { discountTag: row.discount_tag } : {}),
    distance: row.distance,
    isPromoted: row.is_promoted,
  };
}

export function serializeFoodItem(row: FoodItemRow): FoodItem {
  return {
    id: row.id,
    name: row.name,
    imageUrl: row.image_url,
    price: row.price,
    ...(row.original_price !== null ? { originalPrice: row.original_price } : {}),
    rating: row.rating,
    ...(row.review_count_label ? { reviewCountLabel: row.review_count_label } : {}),
    ...(row.badge_label ? { badgeLabel: row.badge_label } : {}),
    category: row.category,
    restaurantName: row.restaurant_name,
    description: row.description,
    isVeg: row.is_veg,
    isTrending: row.is_trending,
    isRecommended: row.is_recommended,
    isSpecial: row.is_special,
    prepTime: row.prep_time,
  };
}

export function serializeOrder(row: OrderRow): OrderRecord {
  const paymentMethod: PaymentMethod =
    row.payment_method === 'Online Payment' ? 'Online Payment' : 'COD';

  return {
    id: row.id,
    customerName: row.customer_name,
    customerPhone: row.customer_phone,
    address: row.address,
    restaurantName: row.restaurant_name,
    itemsSummary: row.items_summary,
    totalAmount: row.total_amount,
    paymentMethod,
    status: row.status as OrderStatus,
    createdAt: row.created_at,
  };
}

export function serializeContact(row: ContactInquiryRow): ContactInquiry {
  return {
    id: row.id,
    referenceId: row.reference_id,
    name: row.name,
    email: row.email,
    phone: row.phone,
    subject: row.subject,
    message: row.message,
    status: row.status as 'New' | 'Resolved',
    createdAt: row.created_at,
  };
}
