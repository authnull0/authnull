-- SAML Single Logout: where a SAML application receives logout messages, and by which binding.
-- When a user signs out of AuthNull, each SAML application the session signed in to that has
-- one is sent a signed LogoutRequest there, in turn, through the browser; an application that
-- starts the logout itself is answered there with a LogoutResponse. Empty: the application is
-- not told (its own session stays until it ends). See internal/idp/saml_slo.go.
--
--   slo_url      the service provider's SingleLogoutService location (https)
--   slo_binding  redirect (HTTP-Redirect) | post (HTTP-POST)
--
-- Numbered 118, following 117_db_service_account_owner_expiry.sql. Safe to run repeatedly.

ALTER TABLE did.idp_saml_sps ADD COLUMN IF NOT EXISTS slo_url text NOT NULL DEFAULT '';
ALTER TABLE did.idp_saml_sps ADD COLUMN IF NOT EXISTS slo_binding text NOT NULL DEFAULT ''
    CHECK (slo_binding IN ('', 'redirect', 'post'));
