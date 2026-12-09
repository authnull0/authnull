-- Applications: a service account's OAuth clients, as the programs that use it (internal/database/
-- dbsecurity/applications.go). Each says what it is and where it may run from:
--
--   description    what the application is, e.g. "Nightly backup on server 1"
--   allowed_hosts  the addresses or CIDR ranges it may ask for a token from, in one spelling
--                  ("10.0.0.5", "10.0.1.0/24", "2001:db8::/32"); empty: any host, as every client
--                  before this. A token asked for from anywhere else is refused and audited.
--   last_used_ip   where it last got a token from
--
-- Numbered 127, following 126_ad_users_object_guid.sql (124 is on another branch). Safe to run
-- repeatedly.

ALTER TABLE did.db_service_account_clients
    ADD COLUMN IF NOT EXISTS description   text   NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS allowed_hosts text[] NOT NULL DEFAULT '{}',
    ADD COLUMN IF NOT EXISTS last_used_ip  text;
