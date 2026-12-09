-- The app catalog: an application an administrator marks requestable can be asked for, from My
-- apps, by a person no app policy gives it to; any administrator approves it for up to a week
-- (internal/appaccess catalog.go). Off by default: an application is never offered to people
-- until an administrator says so.
--
-- A catalog request is a did.app_access_requests row whose policy_id is the nil UUID (no policy
-- stands behind it), so it needs no change there.
--
-- Numbered 120, following 119_idp_app_sessions.sql. Safe to run repeatedly.

ALTER TABLE did.idp_apps ADD COLUMN IF NOT EXISTS requestable boolean NOT NULL DEFAULT false;
