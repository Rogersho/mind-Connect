-- Storage Buckets and Policies for MindConnect

-- 1. Create Buckets
-- Note: Insert into storage.buckets will work if the storage extension is enabled.
INSERT INTO storage.buckets (id, name, public)
VALUES ('profile-photos', 'profile-photos', true)
ON CONFLICT (id) DO NOTHING;

INSERT INTO storage.buckets (id, name, public)
VALUES ('resources', 'resources', false)
ON CONFLICT (id) DO NOTHING;

-- 2. Profile Photos Policies
-- Allow anyone to view profile photos since the bucket is public
CREATE POLICY "Public Access" ON storage.objects
    FOR SELECT USING (bucket_id = 'profile-photos');

-- Allow authenticated users to upload their own profile photo
-- Path format: profile-photos/user_id/filename.ext
CREATE POLICY "Users can upload their own profile photo" ON storage.objects
    FOR INSERT WITH CHECK (
        bucket_id = 'profile-photos' AND 
        (storage.foldername(name))[1] = auth.uid()::text
    );

-- Allow users to update their own profile photo
CREATE POLICY "Users can update their own profile photo" ON storage.objects
    FOR UPDATE USING (
        bucket_id = 'profile-photos' AND 
        (storage.foldername(name))[1] = auth.uid()::text
    );

-- Allow users to delete their own profile photo
CREATE POLICY "Users can delete their own profile photo" ON storage.objects
    FOR DELETE USING (
        bucket_id = 'profile-photos' AND 
        (storage.foldername(name))[1] = auth.uid()::text
    );

-- 3. Resources Policies
-- Allow all authenticated users to read shared resources
CREATE POLICY "Authenticated users can read resources" ON storage.objects
    FOR SELECT USING (
        bucket_id = 'resources' AND 
        auth.role() = 'authenticated'
    );

-- Only counsellors can upload to the resources bucket
-- Logic: Checks if the user exists in the counsellors table
CREATE POLICY "Counsellors can upload resources" ON storage.objects
    FOR INSERT WITH CHECK (
        bucket_id = 'resources' AND 
        EXISTS (SELECT 1 FROM public.counsellors WHERE id = auth.uid())
    );

-- Counsellors can manage (delete/update) their own uploaded resources
-- Path format: resources/counsellor_id/filename.ext
CREATE POLICY "Counsellors can manage their own resources" ON storage.objects
    FOR ALL USING (
        bucket_id = 'resources' AND 
        (storage.foldername(name))[1] = auth.uid()::text
    );
