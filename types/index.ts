export interface Brand {
  id: string;
  name: string;
  logo_url: string | null;
  created_at: string;
}

export interface Flavor {
  id: string;
  brand_id: string;
  name: string;
  image_url: string | null;
  tags: string[];
  created_at: string;
  brand?: Brand;
  average_rating?: number;
  rating_count?: number;
  user_rating?: number | null;
  user_tried?: boolean;
}

export interface Rating {
  id: string;
  user_id: string;
  flavor_id: string;
  score: number;
  created_at: string;
}

export interface TriedListEntry {
  user_id: string;
  flavor_id: string;
  tried_at: string;
}
