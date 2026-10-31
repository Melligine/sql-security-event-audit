-- schema.sql
-- Synthetic security-event dataset for SQL audit + analytics practice.

DROP TABLE IF EXISTS security_events;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  user_id    INT PRIMARY KEY,
  username   TEXT,
  department TEXT,
  created_at TIMESTAMP
);

CREATE TABLE security_events (
  event_id    SERIAL PRIMARY KEY,
  user_id     INT,
  source_ip   TEXT,
  event_type  TEXT,
  severity    TEXT,
  detected_at TIMESTAMP,
  bytes_out   BIGINT,
  status      TEXT
);