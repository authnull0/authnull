-- OAuth client credentials for database service accounts (docs: "Passwordless application access
-- to databases (OAuth)" design spec; internal/database/dbsecurity/oauth.go).
--
-- An application proves itself to AuthNull with an OAuth client of its service account and gets a
-- short-lived access token, which it uses as the database password through the proxy
-- ("<role>,svc:<account>" / "dat.<org>.<random>"). authn-service checks the token at login by its
-- SHA-256 hash: found, not expired, not revoked, its client not revoked, belonging to the account
-- the username names, the account enabled.
--
--   client id      dsc-<org>-<16 random bytes hex>
--   client secret  dcs_<32 random bytes, base64url>     stored as SHA-256 hex
--   access token   dat.<org>.<32 random bytes, base64url> stored as SHA-256 hex

-- How long an account's access tokens live, and whether its static secret (the account's own,
-- from serviceAccounts/create or rotate) still logs in. An account moved to OAuth turns it off.
ALTER TABLE did.db_service_accounts
    ADD COLUMN IF NOT EXISTS token_ttl_minutes   integer NOT NULL DEFAULT 15,
    ADD COLUMN IF NOT EXISTS allow_static_secret boolean NOT NULL DEFAULT true;

DO $$ BEGIN
    ALTER TABLE did.db_service_accounts ADD CONSTRAINT db_service_accounts_token_ttl
        CHECK (token_ttl_minutes BETWEEN 5 AND 60);
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;

CREATE TABLE IF NOT EXISTS did.db_service_account_clients (
    id            serial      PRIMARY KEY,
    org_id        integer     NOT NULL,
    tenant_id     integer     NOT NULL,
    account_id    integer     NOT NULL REFERENCES did.db_service_accounts (id) ON DELETE CASCADE,
    client_id     text        NOT NULL UNIQUE,
    kind          text        NOT NULL DEFAULT 'secret' CHECK (kind IN ('secret', 'key')),
    secret_hash   text,                      -- kind 'secret'
    public_key    text,                      -- kind 'key' (PEM), a later change
    label         text        NOT NULL DEFAULT '',
    created_at    timestamptz NOT NULL DEFAULT now(),
    created_by    integer,
    last_used_at  timestamptz,
    revoked_at    timestamptz
);

CREATE INDEX IF NOT EXISTS db_service_account_clients_account
    ON did.db_service_account_clients (account_id) WHERE revoked_at IS NULL;

CREATE TABLE IF NOT EXISTS did.db_service_account_tokens (
    token_hash   text        PRIMARY KEY,
    client_id    integer     NOT NULL REFERENCES did.db_service_account_clients (id) ON DELETE CASCADE,
    account_id   integer     NOT NULL REFERENCES did.db_service_accounts (id) ON DELETE CASCADE,
    org_id       integer     NOT NULL,
    tenant_id    integer     NOT NULL,
    issued_at    timestamptz NOT NULL DEFAULT now(),
    expires_at   timestamptz NOT NULL,
    revoked_at   timestamptz
);

CREATE INDEX IF NOT EXISTS db_service_account_tokens_expiry ON did.db_service_account_tokens (expires_at);
CREATE INDEX IF NOT EXISTS db_service_account_tokens_account ON did.db_service_account_tokens (account_id);
