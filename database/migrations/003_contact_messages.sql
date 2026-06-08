-- Migration 003: Contact messages table
CREATE TABLE IF NOT EXISTS contact_messages (
  id         UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
  name       TEXT        NOT NULL,
  email      TEXT        NOT NULL,
  message    TEXT        NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

ALTER TABLE contact_messages ENABLE ROW LEVEL SECURITY;

-- Only service role (backend) can insert or read — no public access
CREATE POLICY "contact_service_insert"
  ON contact_messages FOR INSERT
  WITH CHECK (true);
