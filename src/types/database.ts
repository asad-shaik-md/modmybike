export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export interface Database {
  public: {
    Tables: {
      manufacturers: {
        Row: {
          id: string
          name: string
          created_at: string
        }
        Insert: {
          id?: string
          name: string
          created_at?: string
        }
        Update: {
          id?: string
          name?: string
          created_at?: string
        }
      }
      bikes: {
        Row: {
          id: string
          manufacturer_id: string
          name: string
          type: string
          engine: string
          power: string
          mileage: number
          weight: number
          image: string
          created_at: string
        }
        Insert: {
          id?: string
          manufacturer_id: string
          name: string
          type: string
          engine: string
          power: string
          mileage: number
          weight: number
          image: string
          created_at?: string
        }
        Update: {
          id?: string
          manufacturer_id?: string
          name?: string
          type?: string
          engine?: string
          power?: string
          mileage?: number
          weight?: number
          image?: string
          created_at?: string
        }
      }
      parts: {
        Row: {
          id: string
          key: string
          name: string
          price: number
          category: string | null
          part_type: 'mod' | 'accessory'
          image: string
          link: string | null
          created_at: string
        }
        Insert: {
          id?: string
          key: string
          name: string
          price: number
          category?: string | null
          part_type: 'mod' | 'accessory'
          image: string
          link?: string | null
          created_at?: string
        }
        Update: {
          id?: string
          key?: string
          name?: string
          price?: number
          category?: string | null
          part_type?: 'mod' | 'accessory'
          image?: string
          link?: string | null
          created_at?: string
        }
      }
      bike_parts: {
        Row: {
          id: string
          bike_id: string
          part_id: string
          part_type: 'mod' | 'accessory'
          created_at: string
        }
        Insert: {
          id?: string
          bike_id: string
          part_id: string
          part_type: 'mod' | 'accessory'
          created_at?: string
        }
        Update: {
          id?: string
          bike_id?: string
          part_id?: string
          part_type?: 'mod' | 'accessory'
          created_at?: string
        }
      }
      gear: {
        Row: {
          id: string
          name: string
          price: number
          type: string
          icon: string
          link: string
          created_at: string
        }
        Insert: {
          id?: string
          name: string
          price: number
          type: string
          icon: string
          link: string
          created_at?: string
        }
        Update: {
          id?: string
          name?: string
          price?: number
          type?: string
          icon?: string
          link?: string
          created_at?: string
        }
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      [_ in never]: never
    }
    Enums: {
      [_ in never]: never
    }
  }
}

// Helper types
export type Manufacturer = Database['public']['Tables']['manufacturers']['Row']
export type Bike = Database['public']['Tables']['bikes']['Row']
export type Part = Database['public']['Tables']['parts']['Row']
export type BikePart = Database['public']['Tables']['bike_parts']['Row']
export type Gear = Database['public']['Tables']['gear']['Row']

export type BikeWithManufacturer = Bike & {
  manufacturer: Manufacturer
}

export type BikeWithParts = Bike & {
  mods: Part[]
  accessories: Part[]
}
