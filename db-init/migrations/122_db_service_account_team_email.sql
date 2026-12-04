-- Service accounts: a team address for alerts, beside the owner (internal/database/dbsecurity).
--
--   team_email   a mailbox (e.g. the app team's) that also gets the account's alerts. A note: it
--                grants nothing and need not be an AuthNull user. The owner (owner_email) must be
--                an active AuthNull user of the tenant, picked in the console.
--
-- Lives in each org's database. Numbered 122. Safe to run repeatedly.

ALTER TABLE did.db_service_accounts
    ADD COLUMN IF NOT EXISTS team_email text NOT NULL DEFAULT '';
