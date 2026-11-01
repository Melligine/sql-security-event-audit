-- audit_outliers.sql
-- Flag events with unusually large bytes_out.

SELECT event_id, user_id, bytes_out
FROM security_events
WHERE bytes_out > (SELECT AVG(bytes_out) * 10 FROM security_events)
ORDER BY bytes_out DESC;