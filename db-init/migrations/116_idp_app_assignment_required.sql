-- App sign-in: whether an application needs an assignment, for SAML and OpenID Connect alike.
--
--   idp_apps.assignment_required  true: only users assigned to the application (directly, or
--                                 through a directory group) may sign in to it, and its app
--                                 policies then decide how. false: the app policies alone decide.
--                                 Assignments are also what My apps shows for such an application.
--
-- SAML applications always needed an assignment and OpenID Connect ones never did, so existing
-- applications keep that. New ones are saved with an explicit value. MFA API applications keep
-- their own login and never use it.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.idp_apps ADD COLUMN IF NOT EXISTS assignment_required boolean;
UPDATE did.idp_apps SET assignment_required = (protocol = 'saml') WHERE assignment_required IS NULL;
ALTER TABLE did.idp_apps ALTER COLUMN assignment_required SET DEFAULT false;
ALTER TABLE did.idp_apps ALTER COLUMN assignment_required SET NOT NULL;
