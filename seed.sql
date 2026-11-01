-- seed.sql
-- Deliberately messy data: duplicates, NULLs, orphans, and extreme bytes_out values.

TRUNCATE security_events, users RESTART IDENTITY;

INSERT INTO users (user_id, username, department, created_at) VALUES
  (1, 'alice',  'engineering', '2022-01-10 09:00:00'),
  (2, 'bob',    'sales',       '2022-03-15 14:30:00'),
  (3, 'carol',  'finance',     '2021-11-02 08:15:00'),
  (4, 'dave',   'engineering', '2023-06-20 10:00:00'),
  (5, 'eve',    'security',    '2024-02-01 16:45:00'),
  (6, 'frank',  'it',          '2024-05-01 09:00:00');

INSERT INTO security_events (user_id, source_ip, event_type, severity, detected_at, bytes_out, status) VALUES
  (1, '10.0.0.11',   'login',                'low',      '2024-09-01 08:00:00',  1200,   'success'),
  (1, '10.0.0.11',   'file_access',          'low',      '2024-09-01 08:05:00',  3400,   'success'),
  (2, '10.0.0.22',   'login',                'medium',   '2024-09-01 09:10:00',  800,    'failure'),
  (2, '10.0.0.22',   'login',                'medium',   '2024-09-01 09:12:00',  800,    'success'),
  (3, '10.0.0.33',   'logout',               'low',      '2024-09-01 10:00:00',  100,    'success'),
  (4, '10.0.0.44',   'privilege_escalation', 'critical', '2024-09-01 11:30:00',  50000,  'failure'),
  (5, '10.0.0.55',   'login',                'low',      '2024-09-01 12:00:00',  700,    'success'),
  (1, NULL,          'file_access',          'low',      '2024-09-02 08:02:00',  2500,   'success'),
  (2, '10.0.0.22',   'file_access',          'medium',   '2024-09-02 09:40:00',  NULL,   'success'),
  (3, '10.0.0.33',   'login',                'low',      '2024-09-02 10:15:00',  900,    'success'),
  (4, '10.0.0.44',   'file_access',          'high',     '2024-09-02 11:00:00',  12000,  'success'),
  (5, '10.0.0.55',   'logout',               'low',      '2024-09-02 12:30:00',  50,     'success'),
  (1, '10.0.0.11',   'login',                'low',      '2024-09-03 08:00:00',  1100,   'success'),
  (2, '10.0.0.22',   'login',                'medium',   '2024-09-03 09:05:00',  850,    'success'),
  (3, '10.0.0.33',   'file_access',          'low',      '2024-09-03 10:20:00',  3000,   'success'),
  (4, '10.0.0.44',   'privilege_escalation', 'critical', '2024-09-03 11:45:00',  999999999, 'failure'),
  (5, '10.0.0.55',   'login',                'low',      '2024-09-03 12:10:00',  750,    'success'),
  (1, '10.0.0.11',   'file_access',          'low',      '2024-09-04 08:15:00',  2700,   'success'),
  (2, '10.0.0.22',   'logout',               'low',      '2024-09-04 09:30:00',  120,    'success'),
  (3, '10.0.0.33',   'login',                'low',      '2024-09-04 10:40:00',  950,    'success'),
  (4, '10.0.0.44',   'file_access',          'high',     '2024-09-04 11:20:00',  11000,  'success'),
  (5, '10.0.0.55',   'file_access',          'medium',   '2024-09-04 12:50:00',  4000,   'success'),
  (99, '203.0.113.7', 'login',               'critical', '2024-09-04 13:00:00',  2000,   'failure'),
  (98, '203.0.113.8', 'privilege_escalation','critical', '2024-09-04 13:05:00',  1500,   'failure'),
  -- exact duplicate of row 1, for the duplicate audit to find:
  (1, '10.0.0.11',   'login',                'low',      '2024-09-01 08:00:00',  1200,   'success');