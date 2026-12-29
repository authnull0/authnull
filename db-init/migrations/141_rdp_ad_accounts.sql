-- 141: RDP sessions as a vaulted AD account (design: "AD privileged accounts through the PAM gateway",
-- 22 Dec 2026, phase 1).
--
-- A session names either a local account vaulted for its server (account_password, as before) or an
-- AD account enrolled in Privileged accounts (ad_password, migration 137), by directory and objectGUID.
-- The gateway logs on with the AD password, which AuthNull releases only for a server in the
-- account's own directory, and rotates after the last session using it ends.
--
-- Idempotent: applied to every database with a did schema.

-- The AD directory a server belongs to (did.active_directories.id); null for a workgroup server.
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS ad_domain_id integer;

ALTER TABLE did.rdp_sessions ADD COLUMN IF NOT EXISTS account_kind text NOT NULL DEFAULT 'local';
ALTER TABLE did.rdp_sessions DROP CONSTRAINT IF EXISTS rdp_sessions_account_kind;
ALTER TABLE did.rdp_sessions ADD CONSTRAINT rdp_sessions_account_kind CHECK (account_kind IN ('local', 'ad'));
ALTER TABLE did.rdp_sessions ADD COLUMN IF NOT EXISTS ad_domain_id integer;
ALTER TABLE did.rdp_sessions ADD COLUMN IF NOT EXISTS object_guid text;
-- What rdpgw reported after logging on: confirmed, or the reason it failed.
ALTER TABLE did.rdp_sessions ADD COLUMN IF NOT EXISTS logon_confirmed_at timestamptz;
ALTER TABLE did.rdp_sessions ADD COLUMN IF NOT EXISTS logon_error text;

CREATE INDEX IF NOT EXISTS rdp_sessions_ad_account
    ON did.rdp_sessions (org_id, ad_domain_id, object_guid) WHERE account_kind = 'ad';

-- AD rejected the vaulted password: the account was changed outside AuthNull. Sessions are refused
-- until an administrator rotates it (the DC sensor then sets a password the vault holds).
ALTER TABLE did.ad_managed_accounts DROP CONSTRAINT IF EXISTS ad_managed_accounts_status;
ALTER TABLE did.ad_managed_accounts ADD CONSTRAINT ad_managed_accounts_status
    CHECK (status IN ('pending', 'active', 'rotating', 'failed', 'out_of_sync'));

-- The directory's NetBIOS name (AUTHNULL), for showing AUTHNULL\Administrator.
ALTER TABLE did.active_directories ADD COLUMN IF NOT EXISTS netbios_name text;
