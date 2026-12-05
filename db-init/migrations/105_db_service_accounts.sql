-- 105: database service accounts -- non-human database logins (cron jobs, backups, PgBouncer,
-- in-house apps) that cannot fetch a short-lived connection string or answer a push.
--
-- An administrator creates one in the console (internal/database/dbsecurity) and gets its secret
-- once. The job logs in through ProxySQL as "<db_role>,svc:<name>" with the secret as the password;
-- authn-service checks the secret against secret_hash and asks the policy engine, which lets the
-- login in only through a policy listed in policy_ids whose action is allow and whose conditions
-- hold (internal/policy/dbpolicy). No push is ever sent.
--
-- secret_hash is the SHA-256 (hex) of a 256-bit random secret, as for proxy and gateway
-- credentials (migration 021): a slow hash buys nothing for a value that cannot be guessed.
-- Rotating replaces it, so the old secret stops at once.
--
-- Lives in each org's database. Numbered 105. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.db_service_accounts (
    id            serial      PRIMARY KEY,
    org_id        integer     NOT NULL,
    tenant_id     integer     NOT NULL,
    name          text        NOT NULL CONSTRAINT db_service_accounts_name CHECK (name ~ '^[a-z0-9][a-z0-9_.-]{0,62}$'),
    description   text        NOT NULL DEFAULT '',
    policy_ids    uuid[]      NOT NULL DEFAULT '{}',
    enabled       boolean     NOT NULL DEFAULT true,
    secret_hash   text        NOT NULL,
    created_at    timestamptz NOT NULL DEFAULT now(),
    created_by    integer,
    updated_at    timestamptz NOT NULL DEFAULT now(),
    rotated_at    timestamptz NOT NULL DEFAULT now(),
    last_used_at  timestamptz,
    UNIQUE (org_id, tenant_id, name)
);
