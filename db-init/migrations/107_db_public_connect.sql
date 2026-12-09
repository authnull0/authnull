-- 107: whether every role may connect to a synced database -- CONNECT granted to PUBLIC, as
-- PostgreSQL grants it on a new database by default. The database agent reports it with each
-- database (dbSync publicConnect); the risk warnings (dbvault/risks.go) flag it. NULL until an agent
-- that reports it has synced, and for MySQL, which has no PUBLIC.
--
-- Replayed on every start: idempotent, and a no-op on a database without the table.

DO $$
BEGIN
  IF to_regclass('did.db_synchronization') IS NOT NULL THEN
    ALTER TABLE did.db_synchronization ADD COLUMN IF NOT EXISTS public_connect boolean;
  END IF;
END $$;
