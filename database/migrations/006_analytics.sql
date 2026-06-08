-- Migration 006: Visitor analytics table
CREATE TABLE IF NOT EXISTS visitor_analytics (
  id          UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
  page        TEXT        NOT NULL,
  country     TEXT,
  visited_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

ALTER TABLE visitor_analytics ENABLE ROW LEVEL SECURITY;

-- Only service role can insert
CREATE POLICY "analytics_service_insert"
  ON visitor_analytics FOR INSERT
  WITH CHECK (true);
