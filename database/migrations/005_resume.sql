-- Migration 005: Resume metadata table
CREATE TABLE IF NOT EXISTS resume (
  id         UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
  file_url   TEXT        NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

ALTER TABLE resume ENABLE ROW LEVEL SECURITY;

CREATE POLICY "resume_public_read"
  ON resume FOR SELECT USING (true);
