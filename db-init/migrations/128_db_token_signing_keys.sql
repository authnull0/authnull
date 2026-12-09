-- Signed access tokens for database service accounts (internal/database/dbsecurity/tokenjwt.go):
-- the token endpoint can issue an ES256 JWT carrying the account, the application (client id) and
-- the address it was issued to, which authn-service verifies at the database login.
--
--   db_token_signing_keys  one active key per org; the private key is a vault secret
--                          (kind db_token_signing_key, 042), the public key is here with its kid --
--                          what authn-service reads to verify. A rotated key stays, retired, and is
--                          still used to verify until the tokens it signed have expired.
--
-- vault_secrets_kind_check is owned by 042_admin_account.sql; the new kind is added there.
--
-- Numbered 128, following 127_db_service_account_applications.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.db_token_signing_keys (
    kid             text        PRIMARY KEY,   -- RFC 7638 thumbprint of the public key
    org_id          integer     NOT NULL,
    public_key_pem  text        NOT NULL,
    status          text        NOT NULL CHECK (status IN ('active', 'retired')),
    vault_secret_id uuid        NOT NULL,
    created_at      timestamptz NOT NULL DEFAULT now(),
    retired_at      timestamptz
);
CREATE UNIQUE INDEX IF NOT EXISTS db_token_signing_keys_one_active
    ON did.db_token_signing_keys (org_id) WHERE status = 'active';
