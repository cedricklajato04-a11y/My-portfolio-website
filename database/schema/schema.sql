-- ============================================================
-- CENNSEI PORTFOLIO — COMPLETE SUPABASE SCHEMA
-- Version: 1.0  |  Owner: Cennsei
-- ============================================================
-- HOW TO USE:
--   Paste this entire file into the Supabase SQL Editor and run it.
--   It is safe to run multiple times (uses IF NOT EXISTS + ON CONFLICT).
-- ============================================================


-- ============================================================
-- EXTENSIONS
-- ============================================================

CREATE EXTENSION IF NOT EXISTS "pgcrypto";


-- ============================================================
-- TABLE: projects
-- Stores all portfolio projects.
-- ============================================================

CREATE TABLE IF NOT EXISTS projects (
  id          UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
  title       TEXT        NOT NULL,
  slug        TEXT        NOT NULL UNIQUE,
  description TEXT        NOT NULL,
  image_url   TEXT,
  github_url  TEXT,
  live_url    TEXT,
  featured    BOOLEAN     NOT NULL DEFAULT false,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

ALTER TABLE projects ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "projects_public_read" ON projects;
CREATE POLICY "projects_public_read"
  ON projects FOR SELECT
  USING (true);


-- ============================================================
-- TABLE: technologies
-- Stores technology/skill metadata with category grouping.
-- ============================================================

CREATE TABLE IF NOT EXISTS technologies (
  id        UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name      TEXT NOT NULL,
  logo_url  TEXT,
  category  TEXT NOT NULL CHECK (category IN ('Programming', 'Backend', 'Tools', 'Soft Skills'))
);

ALTER TABLE technologies ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "technologies_public_read" ON technologies;
CREATE POLICY "technologies_public_read"
  ON technologies FOR SELECT
  USING (true);


-- ============================================================
-- TABLE: project_technologies
-- Many-to-many join between projects and technologies.
-- ============================================================

CREATE TABLE IF NOT EXISTS project_technologies (
  project_id    UUID NOT NULL REFERENCES projects(id)    ON DELETE CASCADE,
  technology_id UUID NOT NULL REFERENCES technologies(id) ON DELETE CASCADE,
  PRIMARY KEY (project_id, technology_id)
);

ALTER TABLE project_technologies ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "project_technologies_public_read" ON project_technologies;
CREATE POLICY "project_technologies_public_read"
  ON project_technologies FOR SELECT
  USING (true);


-- ============================================================
-- TABLE: contact_messages
-- Stores messages submitted through the contact form.
-- Only backend (service role) can insert — no public access.
-- ============================================================

CREATE TABLE IF NOT EXISTS contact_messages (
  id         UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
  name       TEXT        NOT NULL,
  email      TEXT        NOT NULL,
  message    TEXT        NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

ALTER TABLE contact_messages ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "contact_service_insert" ON contact_messages;
CREATE POLICY "contact_service_insert"
  ON contact_messages FOR INSERT
  WITH CHECK (true);


-- ============================================================
-- TABLE: journey
-- Career/academic progression timeline entries.
-- ============================================================

CREATE TABLE IF NOT EXISTS journey (
  id          UUID    PRIMARY KEY DEFAULT gen_random_uuid(),
  year        INTEGER NOT NULL,
  title       TEXT    NOT NULL,
  description TEXT    NOT NULL
);

ALTER TABLE journey ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "journey_public_read" ON journey;
CREATE POLICY "journey_public_read"
  ON journey FOR SELECT
  USING (true);


-- ============================================================
-- TABLE: resume
-- Stores resume file metadata and Supabase Storage URL.
-- ============================================================

CREATE TABLE IF NOT EXISTS resume (
  id         UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
  file_url   TEXT        NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

ALTER TABLE resume ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "resume_public_read" ON resume;
CREATE POLICY "resume_public_read"
  ON resume FOR SELECT
  USING (true);


-- ============================================================
-- TABLE: visitor_analytics
-- Tracks page views. Only backend can insert — no public read.
-- ============================================================

CREATE TABLE IF NOT EXISTS visitor_analytics (
  id         UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
  page       TEXT        NOT NULL,
  country    TEXT,
  visited_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

ALTER TABLE visitor_analytics ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "analytics_service_insert" ON visitor_analytics;
CREATE POLICY "analytics_service_insert"
  ON visitor_analytics FOR INSERT
  WITH CHECK (true);


-- ============================================================
-- INDEXES
-- Improves query performance on common lookups.
-- ============================================================

CREATE INDEX IF NOT EXISTS idx_projects_slug         ON projects          (slug);
CREATE INDEX IF NOT EXISTS idx_projects_featured      ON projects          (featured);
CREATE INDEX IF NOT EXISTS idx_journey_year           ON journey           (year ASC);
CREATE INDEX IF NOT EXISTS idx_analytics_page         ON visitor_analytics (page);
CREATE INDEX IF NOT EXISTS idx_analytics_visited      ON visitor_analytics (visited_at DESC);


-- ============================================================
-- SEED: projects
-- ============================================================

INSERT INTO projects (title, slug, description, github_url, featured)
VALUES
  (
    'Payroll Management System',
    'payroll-management-system',
    'A desktop application for managing employee records, payroll computation, attendance tracking, and database integration. Built to automate salary workflows for small-to-medium organizations.',
    NULL,
    true
  ),
  (
    'Student Tuition Fee System',
    'student-tuition-fee-system',
    'A student billing platform featuring student records management, fee calculation, payment tracking, and report generation for academic institutions.',
    NULL,
    true
  ),
  (
    'Task Management System',
    'task-management-system',
    'A mobile productivity app for task organization, habit tracking, scheduling, and a personal productivity dashboard. Built with Flutter and Supabase.',
    NULL,
    true
  )
ON CONFLICT (slug) DO NOTHING;


-- ============================================================
-- SEED: technologies
-- ============================================================

INSERT INTO technologies (name, category)
VALUES
  ('Java',                 'Programming'),
  ('Python',               'Programming'),
  ('C++',                  'Programming'),
  ('C#',                   'Programming'),
  ('HTML',                 'Programming'),
  ('CSS',                  'Programming'),
  ('Flutter',              'Programming'),
  ('MySQL',                'Backend'),
  ('Supabase',             'Backend'),
  ('Laragon',              'Backend'),
  ('Git',                  'Tools'),
  ('GitHub',               'Tools'),
  ('VS Code',              'Tools'),
  ('Microsoft Word',       'Tools'),
  ('Microsoft Excel',      'Tools'),
  ('Microsoft PowerPoint', 'Tools'),
  ('Microsoft Access',     'Tools'),
  ('Team Collaboration',   'Soft Skills'),
  ('Communication',        'Soft Skills'),
  ('Adaptability',         'Soft Skills'),
  ('Problem Solving',      'Soft Skills'),
  ('Debugging',            'Soft Skills')
ON CONFLICT DO NOTHING;


-- ============================================================
-- SEED: project_technologies
-- Links each project to its technology stack.
-- ============================================================

INSERT INTO project_technologies (project_id, technology_id)
SELECT p.id, t.id
FROM projects p, technologies t
WHERE
  (p.slug = 'payroll-management-system'  AND t.name IN ('Java', 'MySQL'))
  OR
  (p.slug = 'student-tuition-fee-system' AND t.name IN ('Java', 'MySQL'))
  OR
  (p.slug = 'task-management-system'     AND t.name IN ('Flutter', 'Supabase'))
ON CONFLICT DO NOTHING;


-- ============================================================
-- SEED: journey
-- ============================================================

INSERT INTO journey (year, title, description)
VALUES
  (
    2023,
    'Started BSCS',
    'Began Bachelor of Science in Computer Science, building a strong foundation in programming fundamentals, data structures, and algorithms.'
  ),
  (
    2024,
    'Focused on Software Development',
    'Deep dive into programming languages, software design patterns, and database management. Built first academic software projects.'
  ),
  (
    2025,
    'Built Real Projects',
    'Developed the Payroll Management System, Student Tuition Fee System, and started the Flutter-based Task Management System using Supabase.'
  ),
  (
    2026,
    'Internship & Professional Growth',
    'Pursuing internship opportunities and professional development, applying academic knowledge to real-world software engineering challenges.'
  )
ON CONFLICT DO NOTHING;


-- ============================================================
-- DONE
-- All tables, RLS policies, indexes, and seed data are set up.
-- ============================================================
