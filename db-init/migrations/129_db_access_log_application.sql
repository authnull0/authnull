-- The database access log (074) gets two columns for service-account logins:
--
--   application  the application (OAuth client id) the login or token request came from
--   detail       why, for administrators only: a service-account login refused for any reason is
--                answered "invalid service account credentials" -- telling a guesser which check
--                failed helps them -- so the reason the console shows was the same; the detail
--                is the real one ("signed token issued to 10.0.0.5 used from 10.0.0.9").
--
-- Written by authn-service (database logins) and authnull-service's token endpoint
-- (internal/database/dbsecurity/oauth_audit.go); read by internal/database/accesslog.
--
-- Numbered 129, following 128_db_token_signing_keys.sql. Safe to run repeatedly.

ALTER TABLE did.db_access_log
    ADD COLUMN IF NOT EXISTS application text,
    ADD COLUMN IF NOT EXISTS detail      text;
CREATE INDEX IF NOT EXISTS db_access_log_application
    ON did.db_access_log (org_id, application, at DESC) WHERE application IS NOT NULL;
