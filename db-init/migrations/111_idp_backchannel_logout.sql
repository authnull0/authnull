-- OpenID Connect Back-Channel Logout: where an application is told that a user signed out of
-- AuthNull, so it can end its own session. Empty: the application is not told.
ALTER TABLE did.app_clients ADD COLUMN IF NOT EXISTS backchannel_logout_uri text NOT NULL DEFAULT '';
