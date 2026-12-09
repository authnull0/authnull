-- IdP-initiated SAML sign-in (internal/idp saml_start.go): AuthNull can start a sign-in to a SAML
-- application itself -- from a My apps tile, or the application's start URL
-- (/api/v1/idp/saml/start?app=<id>) -- and POST an unsolicited, signed Response to the
-- application's registered ACS URL, as Okta's dashboard does. The application's own login page is
-- skipped. Same checks as any sign-in: the app policy, its second factor, the assignment.
--
--   idp_initiated  AuthNull may start the sign-in itself. On by default; turn it off for an
--                  application that refuses unsolicited responses (its tile then opens its login
--                  URL, as before).
--   relay_state    the RelayState sent with an IdP-initiated Response: where the application
--                  takes the user after signing in (Salesforce: a path such as /lightning/page/home).
--                  Empty: none, the application's default landing page.
--
-- Numbered 123, following 122_db_service_account_team_email.sql. Safe to run repeatedly.

ALTER TABLE did.idp_saml_sps ADD COLUMN IF NOT EXISTS idp_initiated boolean NOT NULL DEFAULT true;
ALTER TABLE did.idp_saml_sps ADD COLUMN IF NOT EXISTS relay_state text NOT NULL DEFAULT '';
