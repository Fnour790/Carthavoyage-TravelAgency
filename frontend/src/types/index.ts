export interface User {
  id: number;
  name: string;
  email: string;
  role: 'client' | 'admin';
  phone?: string;
  address?: string;
}

export interface Destination {
  id: number;
  name: string;
  country: string;
  city: string;
  description: string;
  images?: string[];
  latitude?: number;
  longitude?: number;
  is_active: boolean;
}

export interface Voyage {
  id: number;
  destination_id: number;
  destination?: Destination;
  title: string;
  description: string;
  price: number;
  duration_days: number;
  start_date: string;
  end_date: string;
  available_spots: number;
  total_spots: number;
  included_services?: string[];
  excluded_services?: string[];
  status: 'draft' | 'published' | 'completed' | 'cancelled';
}

export interface Reservation {
  user: any;
  id: number;
  user_id: number;
  voyage_id: number;
  voyage?: Voyage;
  reservation_number: string;
  number_of_people: number;
  total_price: number;
  status: 'pending' | 'confirmed' | 'cancelled' | 'rejected';
  special_requests?: string;
  passenger_details?: PassengerDetail[];
  reservation_date: string;
  cancelled_at?: string;
  cancellation_reason?: string;
}

export interface PassengerDetail {
  full_name: string;
  passport_number: string;
  date_of_birth: string;
  special_needs?: string;
}

export interface Payment {
  id: number;
  reservation_id: number;
  transaction_id: string;
  amount: number;
  status: 'pending' | 'completed' | 'failed' | 'refunded';
  payment_method: string;
  payment_provider?: string;
  paid_at?: string;
}

export interface Review {
  id: number;
  user_id: number;
  voyage_id: number;
  rating: number;
  comment: string;
  images?: string[];
  is_approved: boolean;
  created_at: string;
  user?: User;
}

export interface ApiResponse<T> {
  data: T;
  message?: string;
}