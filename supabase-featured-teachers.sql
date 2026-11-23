-- Table: featured_teachers
-- Description: Stores featured/star teachers displayed on the Doubt Fixer homepage and managed via the Admin Panel.

CREATE TABLE IF NOT EXISTS public.featured_teachers (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  name text NOT NULL,
  subject text NOT NULL,
  qualification text DEFAULT '',
  experience text DEFAULT '',
  bio text DEFAULT '',
  photo_url text NOT NULL,
  display_order integer DEFAULT 0,
  is_active boolean DEFAULT true,
  created_at timestamp with time zone DEFAULT now()
);

-- Enable Row Level Security (RLS)
ALTER TABLE public.featured_teachers ENABLE ROW LEVEL SECURITY;

-- 1. Public Read Policy: Allow anyone (visitors on homepage) to view active featured teachers
DROP POLICY IF EXISTS "Allow public read featured_teachers" ON public.featured_teachers;
CREATE POLICY "Allow public read featured_teachers" 
  ON public.featured_teachers 
  FOR SELECT 
  USING (true);

-- 2. Insert Policy: Allow adding featured teachers
DROP POLICY IF EXISTS "Allow insert featured_teachers" ON public.featured_teachers;
CREATE POLICY "Allow insert featured_teachers" 
  ON public.featured_teachers 
  FOR INSERT 
  WITH CHECK (true);

-- 3. Update Policy: Allow updating featured teachers
DROP POLICY IF EXISTS "Allow update featured_teachers" ON public.featured_teachers;
CREATE POLICY "Allow update featured_teachers" 
  ON public.featured_teachers 
  FOR UPDATE 
  USING (true);

-- 4. Delete Policy: Allow deleting featured teachers
DROP POLICY IF EXISTS "Allow delete featured_teachers" ON public.featured_teachers;
CREATE POLICY "Allow delete featured_teachers" 
  ON public.featured_teachers 
  FOR DELETE 
  USING (true);

-- Optional initial seed sample teachers (will only insert if table is empty)
INSERT INTO public.featured_teachers (name, subject, qualification, experience, bio, photo_url, display_order, is_active)
SELECT 
  'Er. Rohit Verma', 
  'Mathematics & Physics', 
  'B.Tech, IIT Roorkee', 
  '7+ Years Experience', 
  'Specialist in making complex mathematical concepts and physics formulas intuitive and easy to master for board & competitive exams.',
  'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&auto=format&fit=crop&q=80',
  1,
  true
WHERE NOT EXISTS (SELECT 1 FROM public.featured_teachers LIMIT 1);

INSERT INTO public.featured_teachers (name, subject, qualification, experience, bio, photo_url, display_order, is_active)
SELECT 
  'Dr. Ananya Mishra', 
  'Biology & Chemistry', 
  'Ph.D. in Life Sciences', 
  '6+ Years Experience', 
  'Passionate about simplifying medical & science fundamentals with real-world examples and interactive diagram analysis.',
  'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=500&auto=format&fit=crop&q=80',
  2,
  true
WHERE (SELECT COUNT(*) FROM public.featured_teachers) = 1;

INSERT INTO public.featured_teachers (name, subject, qualification, experience, bio, photo_url, display_order, is_active)
SELECT 
  'Prof. Rajesh Sharma', 
  'English & Social Studies', 
  'M.A. English, B.Ed', 
  '10+ Years Experience', 
  'Dedicated educator focusing on communication skills, literature appreciation, and structured answer writing for high exam scores.',
  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&auto=format&fit=crop&q=80',
  3,
  true
WHERE (SELECT COUNT(*) FROM public.featured_teachers) = 2;
