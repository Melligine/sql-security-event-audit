-- audit_orphans.sql
-- Events referencing a user_id that does not exist in users.

SELECT e.user_id
FROM security_events e
LEFT JOIN users u ON e.user_id = u.user_id
WHERE u.user_id IS NULL
ORDER BY e.user_id