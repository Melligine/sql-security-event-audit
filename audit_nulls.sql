-- audit_nulls.sql
-- NULL audit on security_events: one row summarising NULL counts per column.

SELECT
  COUNT(*)                                             AS total_rows,
  SUM(CASE WHEN source_ip   IS NULL THEN 1 ELSE 0 END) AS null_source_ip,
  SUM(CASE WHEN bytes_out   IS NULL THEN 1 ELSE 0 END) AS null_bytes_out,
  SUM(CASE WHEN user_id     IS NULL THEN 1 ELSE 0 END) AS null_user_id,
  SUM(CASE WHEN event_type  IS NULL THEN 1 ELSE 0 END) AS null_event_type,
  SUM(CASE WHEN severity    IS NULL THEN 1 ELSE 0 END) AS null_severity,
  SUM(CASE WHEN detected_at IS NULL THEN 1 ELSE 0 END) AS null_detected_at,
  SUM(CASE WHEN status      IS NULL THEN 1 ELSE 0 END) AS null_status
FROM security_events;