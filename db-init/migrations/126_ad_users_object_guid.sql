-- AD accounts keyed by their objectGUID.
--
-- A directory account used to be found again by its email alone, so an account without a
-- mail attribute -- most admin and service accounts, the ones "MFA for Domain Admins" is
-- for -- could not be synced at all, and a renamed account or a changed email became a new
-- account (its links and memberships left behind on the old row). The DC sensor now sends
-- each account's objectGUID, which survives both; AD sync matches on it first, then email,
-- then logon name, always within the directory.
--
-- Not unique: rows synced before this column existed have none, and a unique index over
-- data nobody has checked could fail the migration. Idempotent: applied to every database
-- with a did schema.

ALTER TABLE did.ad_users ADD COLUMN IF NOT EXISTS object_guid text;

CREATE INDEX IF NOT EXISTS ad_users_domain_object_guid
    ON did.ad_users (domain_id, lower(object_guid))
    WHERE object_guid IS NOT NULL AND object_guid <> '';
