-- Supabase Schema for MindConnect
-- This script is idempotent - you can run it multiple times safely

-- Drop existing policies first
DROP POLICY IF EXISTS "Counsellors are viewable by everyone" ON counsellors;
DROP POLICY IF EXISTS "Users can create their own counsellor profile" ON counsellors;
DROP POLICY IF EXISTS "Counsellors can update their own profile" ON counsellors;
DROP POLICY IF EXISTS "Counsellees can view their own profile" ON counsellees;
DROP POLICY IF EXISTS "Users can create their own counsellee profile" ON counsellees;
DROP POLICY IF EXISTS "Counsellees can update their own profile" ON counsellees;
DROP POLICY IF EXISTS "Users can view their related appointments" ON appointments;
DROP POLICY IF EXISTS "Counsellees can book appointments" ON appointments;
DROP POLICY IF EXISTS "Participants can update appointment status" ON appointments;
DROP POLICY IF EXISTS "Participants can view their messages" ON messages;
DROP POLICY IF EXISTS "Participants can send messages" ON messages;
DROP POLICY IF EXISTS "Counsellors can manage their resources" ON resources;
DROP POLICY IF EXISTS "Public resources are viewable" ON resources;

-- Drop existing triggers and functions
DROP TRIGGER IF EXISTS on_review_added ON reviews;
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
DROP FUNCTION IF EXISTS update_counsellor_rating();
DROP FUNCTION IF EXISTS handle_new_user();

-- Drop existing tables (in reverse order of dependencies)
DROP TABLE IF EXISTS reviews CASCADE;
DROP TABLE IF EXISTS shared_resources CASCADE;
DROP TABLE IF EXISTS resources CASCADE;
DROP TABLE IF EXISTS messages CASCADE;
DROP TABLE IF EXISTS appointments CASCADE;
DROP TABLE IF EXISTS counsellees CASCADE;
DROP TABLE IF EXISTS counsellors CASCADE;

-- 1. Tables

-- Counsellors table
CREATE TABLE IF NOT EXISTS counsellors (
    id UUID REFERENCES auth.users ON DELETE CASCADE PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    specialization TEXT,
    qualifications TEXT,
    languages TEXT[] DEFAULT '{}',
    bio TEXT,
    profile_photo_url TEXT,
    availability JSONB DEFAULT '{"monday": [], "tuesday": [], "wednesday": [], "thursday": [], "friday": [], "saturday": [], "sunday": []}',
    rating NUMERIC(3, 2) DEFAULT 0.0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Counsellees table (Registered users)
CREATE TABLE IF NOT EXISTS counsellees (
    id UUID REFERENCES auth.users ON DELETE CASCADE PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    profile_photo_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Appointments table
CREATE TABLE IF NOT EXISTS appointments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    counsellor_id UUID REFERENCES counsellors(id) ON DELETE CASCADE NOT NULL,
    counsellee_id UUID NOT NULL, -- UUID from auth or guest ID
    appointment_date DATE NOT NULL,
    appointment_time TEXT NOT NULL,
    status TEXT DEFAULT 'pending' CHECK (status IN ('pending', 'confirmed', 'completed', 'cancelled', 'rescheduled')),
    notes TEXT,
    counsellor_notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Messages table
CREATE TABLE IF NOT EXISTS messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    sender_id UUID NOT NULL,
    receiver_id UUID NOT NULL,
    appointment_id UUID REFERENCES appointments(id) ON DELETE CASCADE,
    content TEXT NOT NULL,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Resources table
CREATE TABLE IF NOT EXISTS resources (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    counsellor_id UUID REFERENCES counsellors(id) ON DELETE CASCADE NOT NULL,
    title TEXT NOT NULL,
    description TEXT,
    file_url TEXT NOT NULL,
    file_type TEXT, -- e.g., 'pdf', 'image', 'video'
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Counselor-Counsellee shared resources access
CREATE TABLE IF NOT EXISTS shared_resources (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    resource_id UUID REFERENCES resources(id) ON DELETE CASCADE,
    counsellee_id UUID NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Reviews table
CREATE TABLE IF NOT EXISTS reviews (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    appointment_id UUID REFERENCES appointments(id) ON DELETE CASCADE,
    counsellor_id UUID REFERENCES counsellors(id) ON DELETE CASCADE,
    counsellee_id UUID NOT NULL,
    rating INTEGER CHECK (rating >= 1 AND rating <= 5),
    comment TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 2. Storage Buckets
-- Note: Create these manually in Supabase Dashboard > Storage or via SQL if supported:
-- INSERT INTO storage.buckets (id, name, public) VALUES ('profile-photos', 'profile-photos', true) ON CONFLICT DO NOTHING;
-- INSERT INTO storage.buckets (id, name, public) VALUES ('resources', 'resources', false) ON CONFLICT DO NOTHING;

-- 3. Row Level Security (RLS) policies

-- Enable RLS
ALTER TABLE counsellors ENABLE ROW LEVEL SECURITY;
ALTER TABLE counsellees ENABLE ROW LEVEL SECURITY;
ALTER TABLE appointments ENABLE ROW LEVEL SECURITY;
ALTER TABLE messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE resources ENABLE ROW LEVEL SECURITY;
ALTER TABLE shared_resources ENABLE ROW LEVEL SECURITY;
ALTER TABLE reviews ENABLE ROW LEVEL SECURITY;

-- Counsellors policies
CREATE POLICY "Counsellors are viewable by everyone" ON counsellors FOR SELECT USING (true);
CREATE POLICY "Users can insert their own counsellor profile" ON counsellors FOR INSERT WITH CHECK (auth.uid() = id);
CREATE POLICY "Counsellors can update their own profile" ON counsellors FOR UPDATE USING (auth.uid() = id);

-- Counsellees policies
CREATE POLICY "Counsellees can view their own profile" ON counsellees FOR SELECT USING (auth.uid() = id);
CREATE POLICY "Users can insert their own counsellee profile" ON counsellees FOR INSERT WITH CHECK (auth.uid() = id);
CREATE POLICY "Counsellees can update their own profile" ON counsellees FOR UPDATE USING (auth.uid() = id);

-- Appointments policies
CREATE POLICY "Users can view their related appointments" ON appointments 
    FOR SELECT USING (auth.uid() = counsellor_id OR auth.uid() = counsellee_id);
CREATE POLICY "Counsellees can book appointments" ON appointments 
    FOR INSERT WITH CHECK (auth.uid() = counsellee_id);
CREATE POLICY "Participants can update appointment status" ON appointments 
    FOR UPDATE USING (auth.uid() = counsellor_id OR auth.uid() = counsellee_id);

-- Messages policies
CREATE POLICY "Participants can view their messages" ON messages 
    FOR SELECT USING (auth.uid() = sender_id OR auth.uid() = receiver_id);
CREATE POLICY "Participants can send messages" ON messages 
    FOR INSERT WITH CHECK (auth.uid() = sender_id);

-- Resources policies
CREATE POLICY "Counsellors can manage their resources" ON resources 
    FOR ALL USING (auth.uid() = counsellor_id);
CREATE POLICY "Public resources are viewable" ON resources FOR SELECT USING (true);

-- 4. Functions & Triggers

-- Function to automatically create user profile after signup
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  -- Check user role from metadata
  IF NEW.raw_user_meta_data->>'role' = 'counsellor' THEN
    INSERT INTO public.counsellors (id, name, email, specialization, bio)
    VALUES (
      NEW.id,
      COALESCE(NEW.raw_user_meta_data->>'full_name', 'Unknown'),
      NEW.email,
      NEW.raw_user_meta_data->>'specialization',
      NEW.raw_user_meta_data->>'bio'
    );
  ELSE
    INSERT INTO public.counsellees (id, name, email)
    VALUES (
      NEW.id,
      COALESCE(NEW.raw_user_meta_data->>'full_name', 'Guest User'),
      NEW.email
    );
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger to create profile when user signs up
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- Function to update counsellor rating
CREATE OR REPLACE FUNCTION update_counsellor_rating()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE counsellors
    SET rating = (SELECT AVG(rating) FROM reviews WHERE counsellor_id = NEW.counsellor_id)
    WHERE id = NEW.counsellor_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger to update rating when review is added
CREATE TRIGGER on_review_added
AFTER INSERT OR UPDATE ON reviews
FOR EACH ROW EXECUTE FUNCTION update_counsellor_rating();
