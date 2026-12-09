-- App sign-in for AuthNull users (did.users), beside Entra users (did.ad_users).
--
--   idp_login_sources.kind         gains 'authnull': the tenant's AuthNull users, on AuthNull's own
--                                  password page. identity_source_id is 0 (no directory row), and
--                                  a tenant has at most one.
--   idp_app_assignments            gains principal type 'authnull_user': principal is a
--                                  did.users.user_id, never an address.
--   mfa_methods.last_step          the last TOTP time step accepted, so a console code works once
--                                  (authn-service claims it after a code matches).
--
-- Lives in each org's database. Replayed on every start: idempotent. A check is replaced only when
-- it does not already allow the new value, since re-adding one locks and re-reads the table. New
-- checks are NOT VALID: they hold for every row written from now on, and a row an older build
-- left behind never fails the deploy.

-- Login sources. 057 declared the check inline, so it carries PostgreSQL's default name.
DO $$
BEGIN
    IF to_regclass('did.idp_login_sources') IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM pg_constraint WHERE conname = 'idp_login_sources_kind_check'
           AND conrelid = 'did.idp_login_sources'::regclass
           AND pg_get_constraintdef(oid) LIKE '%authnull%') THEN
        ALTER TABLE did.idp_login_sources DROP CONSTRAINT IF EXISTS idp_login_sources_kind_check;
        ALTER TABLE did.idp_login_sources
            ADD CONSTRAINT idp_login_sources_kind_check CHECK (kind IN ('entra', 'ad', 'authnull')) NOT VALID;
    END IF;
END $$;
CREATE UNIQUE INDEX IF NOT EXISTS idp_login_sources_one_authnull
    ON did.idp_login_sources (org_id, tenant_id) WHERE kind = 'authnull';

-- Assignments.
DO $$
BEGIN
    IF to_regclass('did.idp_app_assignments') IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM pg_constraint WHERE conname = 'idp_app_assignments_principal_type_check'
           AND conrelid = 'did.idp_app_assignments'::regclass
           AND pg_get_constraintdef(oid) LIKE '%authnull_user%') THEN
        ALTER TABLE did.idp_app_assignments DROP CONSTRAINT IF EXISTS idp_app_assignments_principal_type_check;
        ALTER TABLE did.idp_app_assignments
            ADD CONSTRAINT idp_app_assignments_principal_type_check
            CHECK (principal_type IN ('user', 'group', 'authnull_user')) NOT VALID;
    END IF;
END $$;

-- Console TOTP replay protection.
ALTER TABLE did.mfa_methods ADD COLUMN IF NOT EXISTS last_step bigint;
