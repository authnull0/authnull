-- A team login (a service account with a static secret, handed to a team lead) can change its secret
-- by itself on its schedule (secret_max_age_days), and tell its owner and team before (internal/
-- database/dbsecurity/autorotate.go).
--   auto_rotate          change the static secret when it is due, rather than only remind
--   notify_days_before   email the owner and team address this many days before it is due; 0 = no notice
--   notice_sent_for      the rotated_at the notice was sent for (so it is sent once per secret)
--   pending_secret_id    the vault secret holding an automatically rotated secret until an
--                        administrator collects it, once (kind service_account_secret_pending)
ALTER TABLE did.db_service_accounts
    ADD COLUMN IF NOT EXISTS auto_rotate boolean NOT NULL DEFAULT false,
    ADD COLUMN IF NOT EXISTS notify_days_before integer NOT NULL DEFAULT 5
        CONSTRAINT db_service_accounts_notify_days CHECK (notify_days_before BETWEEN 0 AND 90),
    ADD COLUMN IF NOT EXISTS notice_sent_for timestamptz,
    ADD COLUMN IF NOT EXISTS pending_secret_id uuid;
