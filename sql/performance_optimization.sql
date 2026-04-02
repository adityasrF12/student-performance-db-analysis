-- Add a new column to store pre-calculated average scores
ALTER TABLE public.subjectscores
    ADD COLUMN average_score DECIMAL(5, 2);

-- Calculate and update average scores
UPDATE public.subjectscores
SET average_score = ROUND(
        (COALESCE(english, 0) + COALESCE(math, 0) + COALESCE(science, 0) +
         COALESCE(social_science, 0) + COALESCE(art_culture, 0)) / 5.0,
        2);

-- Add a new column to store pre-calculated score categories
ALTER TABLE public.subjectscores
    ADD COLUMN score_category VARCHAR(10);

-- Update score categories based on average scores
UPDATE public.subjectscores
SET score_category = CASE
     WHEN average_score >= 90 THEN '90-100'
     WHEN average_score >= 75 THEN '75-89'
     WHEN average_score >= 50 THEN '50-74'
     ELSE '50 Below'
END;

-- Drop index if exists
DROP INDEX IF EXISTS idx_students_id;
DROP INDEX IF EXISTS idx_schoolacademicdetails_attendance;
DROP INDEX IF EXISTS idx_schoolacademicdetails_internet_access;
DROP INDEX IF EXISTS  idx_parentaldetails_parental_involvement;
DROP INDEX IF EXISTS idx_studytime_score_category;
DROP INDEX IF EXISTS idx_extracurricular_score_category;
DROP INDEX IF EXISTS idx_subjectscores_score_category;

-- Index for faster student lookups
CREATE INDEX idx_students_id ON Students(id);

-- Index for attendance analysis queries
CREATE INDEX idx_schoolacademicdetails_attendance ON schoolacademicdetails(attendance, student_id);

-- Index for internet access analysis
CREATE INDEX idx_schoolacademicdetails_internet_access ON schoolacademicdetails(internet_access, student_id);

-- Index for parental involvement analysis
CREATE INDEX idx_parentaldetails_parental_involvement ON parentaldetails(parental_involvement,student_id);

-- Index for study time analysis
CREATE INDEX idx_studytime_score_category ON schoolacademicdetails(studytime, student_id);

-- Index for extracurricular activities analysis
CREATE INDEX idx_extracurricular_score_category ON schoolacademicdetails(extra_curricular_activities, student_id);

-- Index for score category analysis
CREATE INDEX idx_subjectscores_score_category ON subjectscores(score_category, student_id);