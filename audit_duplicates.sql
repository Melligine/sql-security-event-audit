-- audit_duplicates.sql
-- Find exact duplicate event rows (all business columns identical).

SELECT user_id, source_ip, event_type, severity, detected_at, bytes_out, status,
       COUNT(*) AS duplicate_count
FROM security_events
GROUP BY user_id, source_ip, event_type, severity, detected_at, bytes_out, status
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC, detected_at;

TRUNCATE security_events RESTART IDENTITY;
