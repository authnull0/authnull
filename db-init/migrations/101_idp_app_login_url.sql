-- App sign-in: where a user's tile opens the application, and whether the tile is shown.
--
--   idp_apps.login_url        the page that starts the application's sign-in (OpenID Connect's
--                             initiate_login_uri, Okta's "Initiate login URI"): a My apps tile
--                             opens it, the application sends the user to AuthNull, and the
--                             AuthNull session signs them in. Empty: the tile has nowhere to go.
--   idp_apps.show_on_my_apps  false hides the application from users' My apps; it still signs in.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.idp_apps ADD COLUMN IF NOT EXISTS login_url text NOT NULL DEFAULT '';
ALTER TABLE did.idp_apps ADD COLUMN IF NOT EXISTS show_on_my_apps boolean NOT NULL DEFAULT true;
