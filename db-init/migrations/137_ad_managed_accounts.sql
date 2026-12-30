-- 137: AD privileged-account passwords managed in the vault (design: "AD privileged-account vaulting
-- and rotation", 15 Dec 2026).
--
-- An administrator enrols an AD account (Administrator, break-glass, shared admin accounts). AuthNull
-- then owns its password: it generates one, keeps it in the vault (did.vault_secrets, kinds
-- ad_password and ad_password_staged -- the kind list is owned by 042), and the DC sensor of the
-- account's domain resets it in AD. Staged first, promoted once the sensor reports the reset, so AD
-- never holds a password the vault does not.
--
-- An account is (org, directory, objectGUID): ad_domain_id is did.active_directories.id, the
-- directory the sensor credential names (did.ad_sensor_credentials.ad_domain_id). The objectGUID
-- survives a rename; sam_account_name is what the sensor resets, refreshed from did.ad_users.
--
-- Lives in each org's database. Replayed on every start: IF NOT EXISTS.

CREATE TABLE IF NOT EXISTS did.ad_managed_accounts (
    org_id                  integer     NOT NULL,
    tenant_id               integer     NOT NULL,
    ad_domain_id            integer     NOT NULL,
    object_guid             text        NOT NULL,
    sam_account_name        text        NOT NULL,
    enabled                 boolean     NOT NULL DEFAULT true,
    status                  text        NOT NULL DEFAULT 'pending'
                            CONSTRAINT ad_managed_accounts_status CHECK (status IN ('pending', 'active', 'rotating', 'failed')),
    interval_days           integer     NOT NULL DEFAULT 30 CONSTRAINT ad_managed_accounts_interval CHECK (interval_days BETWEEN 1 AND 365),
    rerotate_after_minutes  integer     NOT NULL DEFAULT 60 CONSTRAINT ad_managed_accounts_rerotate CHECK (rerotate_after_minutes BETWEEN 5 AND 1440),
    rotated_at              timestamptz,
    next_due_at             timestamptz NOT NULL DEFAULT now(),
    rerotate_at             timestamptz,
    last_job_id             uuid,
    failures                integer     NOT NULL DEFAULT 0,
    detail                  text,
    created_by              integer,
    created_at              timestamptz NOT NULL DEFAULT now(),
    updated_by              integer,
    updated_at              timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (org_id, ad_domain_id, object_guid)
);

CREATE INDEX IF NOT EXISTS ad_managed_accounts_due
    ON did.ad_managed_accounts (org_id, ad_domain_id, next_due_at) WHERE enabled;

-- The DC sensor's queue, modelled on did.db_agent_jobs (076). claimed_by is the sensor credential
-- (did.ad_sensor_credentials.id) holding the claim; the staged password is released only to it,
-- while lease_until is in the future.
CREATE TABLE IF NOT EXISTS did.ad_sensor_jobs (
    id               uuid        PRIMARY KEY,
    org_id           integer     NOT NULL,
    tenant_id        integer     NOT NULL,
    ad_domain_id     integer     NOT NULL,
    object_guid      text        NOT NULL,
    kind             text        NOT NULL CONSTRAINT ad_sensor_jobs_kind CHECK (kind IN ('rotate_password')),
    status           text        NOT NULL DEFAULT 'queued'
                     CONSTRAINT ad_sensor_jobs_status CHECK (status IN ('queued', 'claimed', 'done', 'failed', 'cancelled')),
    claimed_by       integer,
    lease_until      timestamptz,
    staged_secret_id uuid,
    attempts         integer     NOT NULL DEFAULT 0,
    error            text,
    created_by       integer,
    created_at       timestamptz NOT NULL DEFAULT now(),
    finished_at      timestamptz
);

-- At most one open job per account: the index is owned by 150_dsrm_sync.sql (one per account, kind
-- and DC), which drops the one this file used to create. Every migration is replayed on each boot,
-- so this file must not create it again.
CREATE INDEX IF NOT EXISTS ad_sensor_jobs_queue
    ON did.ad_sensor_jobs (org_id, ad_domain_id, created_at) WHERE status = 'queued';

-- Checkouts: an administrator asks, approves a push on their own phone, is shown the password once,
-- and the account is rotated again rerotate_after_minutes later -- or at once on check-in.
CREATE TABLE IF NOT EXISTS did.ad_password_checkouts (
    id            uuid        PRIMARY KEY,
    org_id        integer     NOT NULL,
    tenant_id     integer     NOT NULL,
    ad_domain_id  integer     NOT NULL,
    object_guid   text        NOT NULL,
    user_id       integer     NOT NULL,
    email         text        NOT NULL,
    challenge_id  integer     NOT NULL,
    client_ip     text,
    status        text        NOT NULL DEFAULT 'pending'
                  CONSTRAINT ad_password_checkouts_status CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'shown', 'checked_in')),
    created_at    timestamptz NOT NULL DEFAULT now(),
    resolved_at   timestamptz,
    checked_in_at timestamptz
);

CREATE INDEX IF NOT EXISTS ad_password_checkouts_account
    ON did.ad_password_checkouts (org_id, ad_domain_id, object_guid, created_at DESC);
