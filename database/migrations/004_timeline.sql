-- Migration 004: Journey / timeline table
CREATE TABLE IF NOT EXISTS journey (
  id          UUID    PRIMARY KEY DEFAULT gen_random_uuid(),
  year        INTEGER NOT NULL,
  title       TEXT    NOT NULL,
  description TEXT    NOT NULL
);

ALTER TABLE journey ENABLE ROW LEVEL SECURITY;

CREATE POLICY "journey_public_read"
  ON journey FOR SELECT USING (true);
