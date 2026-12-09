-- 101: a recording's tool statements (B5; internal/database/dbvault/statement_kind.go).
--
-- pgAdmin, DBeaver and the like run their own statements on every connection -- session settings,
-- version checks, catalog reads. Each recorded statement is classified "tool" or "user" when it is
-- shown; a recording counts its tool statements as they are stored, so the session lists can say
-- how many of its statements were the person's. NULL: a recording stored before this migration,
-- counted the first time the console lists it.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.db_session_recordings ADD COLUMN IF NOT EXISTS tool_statements integer;
ALTER TABLE did.db_session_recordings ALTER COLUMN tool_statements SET DEFAULT 0;
CREATE INDEX IF NOT EXISTS db_session_recordings_uncounted ON did.db_session_recordings (org_id, tenant_id)
    WHERE tool_statements IS NULL;
