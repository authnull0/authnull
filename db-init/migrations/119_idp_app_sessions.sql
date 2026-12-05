-- Live app sessions (Web PAM gap 3): one row per application a browser's AuthNull session
-- signed in to (OpenID Connect or SAML), so an administrator can see who is signed in to which
-- application and end one (internal/idp/app_sessions.go). A later sign-in to the same
-- application in the same AuthNull session updates its row.
--
--   sid           the AuthNull session's public id (idpSession.SID, the ID token's sid): not a
--                 secret and finds nothing by itself
--   client_id     the OpenID Connect client ID, or the SAML service provider's entity ID
--   subject       the user's sub (user:<id> AuthNull user, ad:<id> directory user)
--   auth_time     when the user authenticated (unix seconds), for a sign-out everywhere
--   issued_at_ms  the latest sign-in to this application in the session (unix ms), for the
--                 application's own logout
--   ended_at      null while live; end_reason says why it ended: admin_ended, signed_out,
--                 signed_out_everywhere, app_logout, expired, idle
--
-- Numbered 119, following 118_idp_saml_single_logout.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.idp_app_sessions (
    id            bigserial PRIMARY KEY,
    org_id        int         NOT NULL,
    tenant_id     int         NOT NULL,
    app_id        text        NOT NULL,
    app_name      text        NOT NULL DEFAULT '',
    protocol      text        NOT NULL CHECK (protocol IN ('oidc', 'saml')),
    client_id     text        NOT NULL,
    sid           text        NOT NULL,
    subject       text        NOT NULL,
    user_kind     text        NOT NULL CHECK (user_kind IN ('ad', 'authnull')),
    user_id       int         NOT NULL,
    user_label    text        NOT NULL DEFAULT '',
    user_email    text        NOT NULL DEFAULT '',
    auth_time     bigint      NOT NULL DEFAULT 0,
    issued_at_ms  bigint      NOT NULL DEFAULT 0,
    signed_in_at  timestamptz NOT NULL DEFAULT now(),
    last_seen_at  timestamptz NOT NULL DEFAULT now(),
    ip            text        NOT NULL DEFAULT '',
    user_agent    text        NOT NULL DEFAULT '',
    mfa_at        timestamptz,
    ended_at      timestamptz,
    end_reason    text        NOT NULL DEFAULT '',
    ended_by      text        NOT NULL DEFAULT '',
    end_note      text        NOT NULL DEFAULT ''
);

-- One live row per (session, application).
CREATE UNIQUE INDEX IF NOT EXISTS idp_app_sessions_live_uniq
    ON did.idp_app_sessions (org_id, sid, protocol, client_id) WHERE ended_at IS NULL;
CREATE INDEX IF NOT EXISTS idp_app_sessions_org_live
    ON did.idp_app_sessions (org_id, signed_in_at DESC) WHERE ended_at IS NULL;
CREATE INDEX IF NOT EXISTS idp_app_sessions_org_ended
    ON did.idp_app_sessions (org_id, ended_at DESC) WHERE ended_at IS NOT NULL;
