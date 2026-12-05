export interface Category {
  id: string;
  title: string;
  imageUrl: string;
}

export interface Banner {
  id: string;
  title: string;
  subtitle: string;
  badgeText: string;
  promoCode: string;
  imageUrl: string;
}

export interface Restaurant {
  id: string;
  name: string;
  imageUrl: string;
  rating: number;
  reviewCount: number;
  deliveryTime: string;
  cuisine: string;
  deliveryInfo: string;
  discountTag?: string;
  distance: string;
  isPromoted: boolean;
}

export interface FoodItem {
  id: string;
  name: string;
  imageUrl: string;
  price: number;
  originalPrice?: number;
  rating: number;
  reviewCountLabel?: string;
  badgeLabel?: string;
  category: string;
  restaurantName: string;
  description: string;
  isVeg: boolean;
  isTrending: boolean;
  isRecommended: boolean;
  isSpecial: boolean;
  prepTime: string;
}

export interface DeliveryLocation {
  id: string;
  label: string;
  address: string;
}

export type OrderStatus =
  | 'Pending'
  | 'Preparing'
  | 'Out for Delivery'
  | 'Delivered'
  | 'Cancelled';

export type PaymentMethod = 'COD' | 'Online Payment';

export interface OrderRecord {
  id: string;
  customerName: string;
  customerPhone: string;
  address: string;
  restaurantName: string;
  itemsSummary: string;
  totalAmount: number;
  paymentMethod: PaymentMethod;
  status: OrderStatus;
  createdAt: string;
}

export interface ContactInquiry {
  id: string;
  referenceId: string;
  name: string;
  email: string;
  phone: string;
  subject: string;
  message: string;
  status: 'New' | 'Resolved';
  createdAt: string;
}
