-- Service accounts: an owner, and credentials that age (internal/database/dbsecurity).
--
--   owner, owner_email    who answers for the account: a person or team, and where to reach them.
--                         A note for audits and for a leaked secret; it grants nothing.
--   secret_max_age_days   rotate the account's static secret at least this often. Overdue raises
--                         a security alert (secret_rotation_due); nothing is cut off. NULL: no
--                         reminder.
--   clients.expires_at    an OAuth client gets no token after this (refused as "client expired",
--                         audited); a security alert (client_expiring) comes 14 days before.
--                         NULL: never expires.
--
-- Lives in each org's database. Numbered 117. Safe to run repeatedly.

ALTER TABLE did.db_service_accounts
    ADD COLUMN IF NOT EXISTS owner               text    NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS owner_email         text    NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS secret_max_age_days integer;

DO $$ BEGIN
    ALTER TABLE did.db_service_accounts ADD CONSTRAINT db_service_accounts_secret_max_age
        CHECK (secret_max_age_days BETWEEN 1 AND 730);
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;

ALTER TABLE did.db_service_account_clients
    ADD COLUMN IF NOT EXISTS expires_at timestamptz;
