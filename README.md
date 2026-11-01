# sql-security-event-audit

SQL Practice Project for auditing on a fake security-event dataset in which the data is deliberately messy. It contains things such as: duplicates, NULL values, orphan user references, and statistical outliers.

## Schema

- `users` — 5 users with the fields: `user_id` (PK), `username`, `department`, `created_at`
- `security_events` — 25 events with the fields: `event_id` (PK, serial), `user_id`, `source_ip`,
  `event_type`, `severity`, `detected_at`, `bytes_out`, `status`

`security_events.user_id` is not a foreign key. Two events use user_id 98 and 99, which do not exist in `users`. This is intentional, so the audit queries have a broken reference to detect.

## Setup

1. Create the database:
    ```
    CREATE DATABASE security_events_db;
    ```

2. Execute `schema.sql` (drops and recreates tables).
3. Execute `seed.sql` to load the dataset. (Expected counts: 5 users, 25 events.)

## Files

- `schema.sql` — table definitions. Safe to re-run (drops first).
- `seed.sql` — the messy data.

## Queries

Audit:

- `audit_duplicates.sql` — exact duplicate event rows (all business columns identical)
- `audit_nulls.sql` — NULL counts per column
- `audit_orphans.sql` — user_ids referenced by events but absent from users
- `audit_outliers.sql` — flags events with unusually large bytes_out (threshold-based)
- `insights_no_activity_users.sql` — users with no recorded events
