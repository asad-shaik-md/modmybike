-- ModMyRide Database Schema
-- Run this in your Supabase SQL Editor

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Manufacturers Table
CREATE TABLE IF NOT EXISTS manufacturers (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Bikes Table
CREATE TABLE IF NOT EXISTS bikes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    manufacturer_id UUID NOT NULL REFERENCES manufacturers(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    type VARCHAR(100) NOT NULL,
    engine VARCHAR(50) NOT NULL,
    power VARCHAR(50) NOT NULL,
    mileage INTEGER NOT NULL,
    weight INTEGER NOT NULL,
    image TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Parts Table (for both mods and accessories)
CREATE TABLE IF NOT EXISTS parts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    key VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    price INTEGER NOT NULL,
    category VARCHAR(100),
    part_type VARCHAR(20) NOT NULL CHECK (part_type IN ('mod', 'accessory')),
    image TEXT NOT NULL,
    link TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Bike Parts Junction Table
CREATE TABLE IF NOT EXISTS bike_parts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    bike_id UUID NOT NULL REFERENCES bikes(id) ON DELETE CASCADE,
    part_id UUID NOT NULL REFERENCES parts(id) ON DELETE CASCADE,
    part_type VARCHAR(20) NOT NULL CHECK (part_type IN ('mod', 'accessory')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(bike_id, part_id)
);

-- Gear Table
CREATE TABLE IF NOT EXISTS gear (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    price INTEGER NOT NULL,
    type VARCHAR(100) NOT NULL,
    icon VARCHAR(100) NOT NULL,
    link TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_bikes_manufacturer ON bikes(manufacturer_id);
CREATE INDEX IF NOT EXISTS idx_bike_parts_bike ON bike_parts(bike_id);
CREATE INDEX IF NOT EXISTS idx_bike_parts_part ON bike_parts(part_id);
CREATE INDEX IF NOT EXISTS idx_parts_type ON parts(part_type);

-- Row Level Security (optional - enable if needed)
ALTER TABLE manufacturers ENABLE ROW LEVEL SECURITY;
ALTER TABLE bikes ENABLE ROW LEVEL SECURITY;
ALTER TABLE parts ENABLE ROW LEVEL SECURITY;
ALTER TABLE bike_parts ENABLE ROW LEVEL SECURITY;
ALTER TABLE gear ENABLE ROW LEVEL SECURITY;

-- Public read access policies
CREATE POLICY "Allow public read access on manufacturers" ON manufacturers FOR SELECT USING (true);
CREATE POLICY "Allow public read access on bikes" ON bikes FOR SELECT USING (true);
CREATE POLICY "Allow public read access on parts" ON parts FOR SELECT USING (true);
CREATE POLICY "Allow public read access on bike_parts" ON bike_parts FOR SELECT USING (true);
CREATE POLICY "Allow public read access on gear" ON gear FOR SELECT USING (true);
