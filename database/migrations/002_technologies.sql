-- Migration 002: Technologies & project_technologies join table
CREATE TABLE IF NOT EXISTS technologies (
  id        UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name      TEXT NOT NULL,
  logo_url  TEXT,
  category  TEXT NOT NULL CHECK (category IN ('Programming', 'Backend', 'Tools', 'Soft Skills'))
);

CREATE TABLE IF NOT EXISTS project_technologies (
  project_id    UUID NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
  technology_id UUID NOT NULL REFERENCES technologies(id) ON DELETE CASCADE,
  PRIMARY KEY (project_id, technology_id)
);

ALTER TABLE technologies ENABLE ROW LEVEL SECURITY;
ALTER TABLE project_technologies ENABLE ROW LEVEL SECURITY;

CREATE POLICY "technologies_public_read"
  ON technologies FOR SELECT USING (true);

CREATE POLICY "project_technologies_public_read"
  ON project_technologies FOR SELECT USING (true);
