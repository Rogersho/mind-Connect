-- Seed Data for MindConnect (Fixed)

-- 1. Create a dummy Auth User (if possible in your environment)
-- Note: Some Supabase environments might restrict direct inserts into auth.users.
-- If this fails, skip to step 2 and use the "Bypass" method.

INSERT INTO auth.users (id, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, role, confirmation_token, recovery_token, email_change_token_new, email_change_confirm_status)
VALUES 
    ('00000000-0000-0000-0000-000000000000', 'system@mindconnect.com', '', now(), '{"provider":"email","providers":["email"]}', '{"full_name":"System Counsel","role":"counsellor"}', now(), now(), 'authenticated', '', '', '', 0)
ON CONFLICT (id) DO NOTHING;

-- 2. Insert the dummy Counsellor
INSERT INTO public.counsellors (id, name, email, specialization, qualifications, bio, rating)
VALUES 
    ('00000000-0000-0000-0000-000000000000', 'Dr. Anna Stone', 'anna@example.com', 'Clinical Psychologist', 'PhD in Psychology', 'Specializing in CBT and mindfulness meditation.', 4.8),
    (gen_random_uuid(), 'Mark Wilson', 'mark@example.com', 'Marriage Counsellor', 'M.A. in Therapy', 'Helping couples build stronger bonds and communication.', 4.5)
ON CONFLICT (id) DO NOTHING;

-- 3. Insert Resources (Linked to Dr. Anna Stone)
INSERT INTO resources (id, counsellor_id, title, description, file_url, file_type)
VALUES 
    (gen_random_uuid(), '00000000-0000-0000-0000-000000000000', 'Anxiety Management Guide', 'A comprehensive guide to managing daily stress and panic attacks.', 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf', 'pdf'),
    (gen_random_uuid(), '00000000-0000-0000-0000-000000000000', 'Mindfulness Exercises', 'Simple 5-minute exercises to stay present and focused.', 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf', 'pdf');