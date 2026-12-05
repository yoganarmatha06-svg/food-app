-- Run this in Supabase Dashboard -> SQL Editor after schema.sql to insert initial sample data.

insert into public.delivery_locations (id, label, address) values
  ('loc_1', 'Home', '12, MG Road, Bengaluru'),
  ('loc_2', 'Work', '420 Tech Park Phase 2, Indiranagar'),
  ('loc_3', 'Riverside Loft', '88 Koramangala 4th Block, Apt 14B'),
  ('loc_4', 'Campus', 'North Quad Student Center, Gate 3')
on conflict (id) do nothing;

insert into public.banners (id, title, subtitle, badge_text, promo_code, image_url) values
  ('ban_1', E'Fresh & Delicious\nFood Delivered!', 'On all biryanis & thalis • Today only', 'FLAT 40% OFF • HUNGRY40', 'HUNGRY40', 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?auto=format&fit=crop&w=1000&q=80'),
  ('ban_2', E'Wood-Fired Pizza\nWeekend Fiesta!', 'Buy 1 get 1 free on artisanal pizzas', 'WEEKEND SPECIAL • PIZZA2X', 'PIZZA2X', 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=1000&q=80'),
  ('ban_3', E'Zero Delivery Fee\nAll Week Long!', 'Order from top-rated kitchens near you', 'FREE DELIVERY • FREERED', 'FREERED', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=1000&q=80')
on conflict (id) do nothing;

insert into public.categories (id, title, image_url) values
  ('cat_south_indian', 'South Indian', 'https://images.unsplash.com/photo-1630383249896-424e482df921?auto=format&fit=crop&w=400&q=80'),
  ('cat_north_indian', 'North Indian', 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?auto=format&fit=crop&w=400&q=80'),
  ('cat_starters', 'Starters', 'https://images.unsplash.com/photo-1599487488170-d11ec9c172f0?auto=format&fit=crop&w=400&q=80'),
  ('cat_biryani', 'Biryani', 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=400&q=80'),
  ('cat_pizza', 'Pizza', 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=400&q=80'),
  ('cat_burger', 'Burger', 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=400&q=80'),
  ('cat_chinese', 'Chinese', 'https://images.unsplash.com/photo-1585032226651-759b368d7246?auto=format&fit=crop&w=400&q=80'),
  ('cat_desserts', 'Desserts', 'https://images.unsplash.com/photo-1551024601-bec78aea704b?auto=format&fit=crop&w=400&q=80'),
  ('cat_beverages', 'Beverages', 'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=400&q=80')
on conflict (id) do nothing;

insert into public.restaurants (id, name, image_url, rating, review_count, delivery_time, cuisine, delivery_info, discount_tag, distance, is_promoted) values
  ('rest_1', 'Nizam Royal Biryani House', 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=800&q=80', 4.9, 2340, '25-30 min', 'Biryani • North Indian • Kebabs', 'Free delivery above ₹299', '40% OFF up to ₹120', '1.4 km', true),
  ('rest_2', 'Dakshin Spice Kitchen', 'https://images.unsplash.com/photo-1514933651103-005eec06c04b?auto=format&fit=crop&w=800&q=80', 4.7, 1150, '15-20 min', 'South Indian • Dosa • Filter Coffee', 'Free delivery • Pure Veg', '20% OFF', '0.9 km', false),
  ('rest_3', 'Napoli Firehouse Pizza', 'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?auto=format&fit=crop&w=800&q=80', 4.8, 1420, '20-25 min', 'Pizza • Italian • Starters', 'Free delivery above ₹299', 'Flat ₹80 OFF', '1.2 km', true),
  ('rest_4', 'Flame & Bun Craft Burgers', 'https://images.unsplash.com/photo-1552566626-52f8b828add9?auto=format&fit=crop&w=800&q=80', 4.6, 980, '22-28 min', 'Burger • American • Beverages', '₹29 delivery • Fast dispatch', null, '1.9 km', false),
  ('rest_5', 'Red Lantern Wok Express', 'https://images.unsplash.com/photo-1552566626-2d907dab0dff?auto=format&fit=crop&w=800&q=80', 4.5, 760, '22-28 min', 'Chinese • Starters • Noodles', 'Free delivery above ₹249', null, '1.6 km', false),
  ('rest_6', 'Sugar Bloom Patisserie', 'https://images.unsplash.com/photo-1559925393-8be0ec4767c8?auto=format&fit=crop&w=800&q=80', 4.8, 890, '15-20 min', 'Desserts • Bakery • Beverages', '20% OFF on Desserts', null, '1.4 km', false)
on conflict (id) do nothing;

insert into public.food_items (id, name, image_url, price, original_price, rating, review_count_label, badge_label, category, restaurant_name, description, is_veg, is_trending, is_recommended, is_special, prep_time) values
  ('food_special_1', 'Hyderabadi Dum Biryani', 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?auto=format&fit=crop&w=600&q=80', 199, 299, 4.8, '2.3k', 'CHEF''S SPECIAL • -30%', 'Biryani', 'Nizam Royal Biryani House', 'Slow-cooked saffron basmati rice with aromatic spices', false, true, true, true, '30 min'),
  ('food_pop_1', 'Masala Dosa', 'https://images.unsplash.com/photo-1668236543090-82eba5ee5976?auto=format&fit=crop&w=600&q=80', 129, null, 4.7, null, 'Bestseller', 'South Indian', 'Dakshin Spice Kitchen', 'Golden crispy dosa with spiced potato, chutney & sambar', true, true, true, false, '15 min'),
  ('food_pop_2', 'Chicken Biryani', 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?auto=format&fit=crop&w=600&q=80', 249, null, 4.8, null, null, 'Biryani', 'Nizam Royal Biryani House', 'Royal dum-cooked chicken biryani served with raita', false, true, true, false, '30 min'),
  ('food_list_1', 'Paneer Tikka Platter', 'https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?auto=format&fit=crop&w=600&q=80', 199, 259, 4.6, null, '-23%', 'Starters', 'Nizam Royal Biryani House', 'Char-grilled cottage cheese cubes marinated in tandoori spices', true, false, true, false, '25 min'),
  ('food_list_2', 'Farmhouse Pizza', 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=600&q=80', 299, null, 4.5, null, null, 'Pizza', 'Napoli Firehouse Pizza', 'Loaded with crisp peppers, mushrooms, onions & mozzarella', true, false, true, false, '25 min'),
  ('food_extra_1', 'Double Smash Burger', 'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=600&q=80', 189, null, 4.7, null, null, 'Burger', 'Flame & Bun Craft Burgers', 'Aged cheddar, caramelized onions & house smoky glaze', false, true, false, false, '18 min'),
  ('food_extra_2', 'Szechuan Hakka Noodles', 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=600&q=80', 169, null, 4.5, null, null, 'Chinese', 'Red Lantern Wok Express', 'Wok-tossed noodles with crisp veggies & toasted sesame', true, false, false, false, '18 min'),
  ('food_extra_3', 'Molten Choco Lava Cake', 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=600&q=80', 119, null, 4.9, null, '20% OFF', 'Desserts', 'Sugar Bloom Patisserie', 'Warm Belgian dark chocolate center with vanilla bean dust', true, true, false, false, '12 min'),
  ('food_extra_4', 'Iced Caramel Cold Brew', 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=600&q=80', 109, null, 4.6, null, null, 'Beverages', 'Sugar Bloom Patisserie', 'Slow-steeped arabica espresso over cream and caramel', true, true, false, false, '10 min')
on conflict (id) do nothing;

insert into public.orders (id, customer_name, customer_phone, address, restaurant_name, items_summary, total_amount, status, created_at) values
  ('ORD-1042', 'Aarav Sharma', '+91 98765 43210', '12, MG Road, Bengaluru', 'Nizam Royal Biryani House', '2x Hyderabadi Dum Biryani, 1x Paneer Tikka Platter', 597, 'Preparing', now() - interval '18 minutes'),
  ('ORD-1041', 'Priya Nair', '+91 98450 11223', '420 Tech Park Phase 2, Indiranagar', 'Dakshin Spice Kitchen', '2x Masala Dosa, 1x Iced Caramel Cold Brew', 367, 'Out for Delivery', now() - interval '35 minutes'),
  ('ORD-1040', 'Rohan Verma', '+91 99001 55443', '88 Koramangala 4th Block, Apt 14B', 'Napoli Firehouse Pizza', '1x Farmhouse Pizza, 1x Molten Choco Lava Cake', 418, 'Delivered', now() - interval '120 minutes')
on conflict (id) do nothing;

insert into public.contact_inquiries (id, reference_id, name, email, phone, subject, message, status, created_at) values
  ('con_1', 'HR-88412', 'Meera Krishnan', 'meera@dakshin.in', '+91 98111 22334', 'Restaurant Onboarding', 'We would like to add our Indiranagar branch to Hungry Red.', 'New', now() - interval '90 minutes')
on conflict (id) do nothing;
