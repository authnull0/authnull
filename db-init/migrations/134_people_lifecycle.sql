-- Lifecycle state for every person (did.users), whatever their source: the Okta model agreed on
-- 2026-12-18 (docs: "User lifecycle and groups -- design").
--
--   staged       known (a directory brought them in), no invite sent
--   pending      invited, not yet accepted
--   active       can sign in; access decided by policy
--   suspended    an admin's block: refused on every channel before any policy; reversible
--   deactivated  offboarded (a directory leaver, or an admin): refused, access taken away
--   deleted      gone from the console; the row stays for audit
--
-- did.users.status (free text) is still read and written by older code: sign-in accepts only
-- active/approved (pkg/userstatus), directory sync writes Active/Inactive, org approval writes
-- approved, the platform-users filter counts pending. A trigger keeps the two in step, so that code
-- needs no change:
--   - writing lifecycle_state sets status only when it disagrees (a value's casing is kept):
--     staged/pending -> pending (cannot sign in), active -> Active (active/approved kept),
--     suspended/deactivated/deleted -> Inactive;
--   - writing status active/approved activates a staged, pending or deactivated person, never a
--     suspended one (a directory re-enabling an account must not undo an AuthNull admin's block);
--   - writing status inactive deactivates, unless the person is suspended or deleted;
--   - a new row without a state takes it from its status (inactive -> deactivated, pending ->
--     pending, anything else -> active).
--
-- Idempotent: applied to every database with a did schema.

ALTER TABLE did.users ADD COLUMN IF NOT EXISTS lifecycle_state  text;
ALTER TABLE did.users ADD COLUMN IF NOT EXISTS suspended_at     timestamptz;
ALTER TABLE did.users ADD COLUMN IF NOT EXISTS suspended_by     integer;
ALTER TABLE did.users ADD COLUMN IF NOT EXISTS suspended_reason text;
ALTER TABLE did.users ADD COLUMN IF NOT EXISTS deactivated_at   timestamptz;
ALTER TABLE did.users ADD COLUMN IF NOT EXISTS deleted_at       timestamptz;

UPDATE did.users
   SET lifecycle_state = CASE lower(trim(coalesce(status, ''))) WHEN 'inactive' THEN 'deactivated' WHEN 'pending' THEN 'pending' ELSE 'active' END
 WHERE lifecycle_state IS NULL;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'users_lifecycle_state_check') THEN
        ALTER TABLE did.users ADD CONSTRAINT users_lifecycle_state_check
            CHECK (lifecycle_state IN ('staged', 'pending', 'active', 'suspended', 'deactivated', 'deleted'));
    END IF;
END $$;

CREATE OR REPLACE FUNCTION did.users_lifecycle_sync() RETURNS trigger AS $$
DECLARE
    st text := lower(trim(coalesce(NEW.status, '')));
BEGIN
    IF TG_OP = 'INSERT' THEN
        IF NEW.lifecycle_state IS NULL THEN
            NEW.lifecycle_state := CASE st WHEN 'inactive' THEN 'deactivated' WHEN 'pending' THEN 'pending' ELSE 'active' END;
        END IF;
    ELSIF NEW.lifecycle_state IS DISTINCT FROM OLD.lifecycle_state THEN
        NULL; -- the state was written: status follows below
    ELSIF st IS DISTINCT FROM lower(trim(coalesce(OLD.status, ''))) THEN
        IF st = 'inactive' THEN
            IF OLD.lifecycle_state NOT IN ('suspended', 'deleted') THEN
                NEW.lifecycle_state := 'deactivated';
            END IF;
        ELSIF st IN ('active', 'approved') AND OLD.lifecycle_state IN ('staged', 'pending', 'deactivated') THEN
            NEW.lifecycle_state := 'active';
        END IF;
    END IF;
    -- status is only rewritten when it disagrees, so a value's casing (Active / active) is kept.
    st := lower(trim(coalesce(NEW.status, '')));
    IF NEW.lifecycle_state IN ('staged', 'pending') THEN
        IF st <> 'pending' THEN NEW.status := 'pending'; END IF;
    ELSIF NEW.lifecycle_state = 'active' THEN
        IF st NOT IN ('active', 'approved') THEN NEW.status := 'Active'; END IF;
    ELSIF st <> 'inactive' THEN
        NEW.status := 'Inactive';
    END IF;
    IF NEW.lifecycle_state = 'deactivated' AND NEW.deactivated_at IS NULL THEN
        NEW.deactivated_at := now();
    ELSIF NEW.lifecycle_state IN ('staged', 'pending', 'active') THEN
        NEW.deactivated_at := NULL;
    END IF;
    IF NEW.lifecycle_state <> 'suspended' THEN
        NEW.suspended_at := NULL; NEW.suspended_by := NULL; NEW.suspended_reason := NULL;
    END IF;
    RETURN NEW;
END $$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS users_lifecycle_sync ON did.users;
CREATE TRIGGER users_lifecycle_sync BEFORE INSERT OR UPDATE ON did.users
    FOR EACH ROW EXECUTE FUNCTION did.users_lifecycle_sync();

CREATE INDEX IF NOT EXISTS users_lifecycle_state ON did.users (lifecycle_state);
