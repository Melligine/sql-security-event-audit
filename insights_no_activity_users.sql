-- insights_no_activity_users.sql
-- Users who have no events in security_events.

SELECT u.user_id, u.username, u.department
FROM users u
LEFT JOIN security_events e ON u.user_id = e.user_id
WHERE e.user_id IS NULL
ORDER BY u.user_id;