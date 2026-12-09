-- Policy requests for databases (internal/policyrequests, following 125_policy_requests.sql).
--
-- A person asks for a database policy of their own: which database (host, engine, name), how they
-- get in (their own temporary account, a shared role, or more on their own linked account), what
-- they may do (privileges, tables) and from when until when. An administrator reviews it in the
-- full database policy form and approves it into an ordinary, time-boxed database policy.
--
-- Only databases an administrator marked requestable can be asked for, and only by the directory
-- groups and people the setting names (did.policy_requestable_databases).
--
--   policy_requests.kind          'app' | 'database'
--   policy_requests.changes       what the administrator changed against what was asked, on approval:
--                                 [{"field": "privileges", "from": "SELECT,UPDATE", "to": "SELECT"}, ...]
--   policy_requests.valid_until   NULL: approved "until revoked" (the administrator said so explicitly)
--   policy_requests.grant_id      the approved access grant (did.db_access_requests) the approval wrote,
--                                 so the requester's own account / elevation needs no second approval
--
-- Numbered 130, following 129_db_access_log_application.sql. Safe to run repeatedly.

ALTER TABLE did.policy_requests DROP CONSTRAINT IF EXISTS policy_requests_kind_check;
ALTER TABLE did.policy_requests ADD CONSTRAINT policy_requests_kind_check CHECK (kind IN ('app', 'database'));

ALTER TABLE did.policy_requests ADD COLUMN IF NOT EXISTS changes jsonb;
ALTER TABLE did.policy_requests ADD COLUMN IF NOT EXISTS grant_id uuid;
-- The CHECK (valid_until > valid_from) holds for NULL.
ALTER TABLE did.policy_requests ALTER COLUMN valid_until DROP NOT NULL;

-- One pending database request per person per database (Create checks it; this is the index it reads).
CREATE INDEX IF NOT EXISTS policy_requests_pending_database
    ON did.policy_requests (org_id, requester_id, lower(spec->>'host'), lower(spec->>'engine'), lower(spec->>'database'))
    WHERE status = 'pending' AND kind = 'database';

CREATE TABLE IF NOT EXISTS did.policy_requestable_databases (
    id            uuid        PRIMARY KEY,
    org_id        integer     NOT NULL,
    tenant_id     integer     NOT NULL,
    host          text        NOT NULL,
    engine        text        NOT NULL CHECK (engine IN ('postgres', 'mysql')),
    database      text        NOT NULL,
    enabled       boolean     NOT NULL DEFAULT true,
    -- who may ask: directory group names (nested membership, as database policies' iam_groups)
    -- and people by email; neither names nobody
    groups        jsonb       NOT NULL DEFAULT '[]',
    people        jsonb       NOT NULL DEFAULT '[]',
    max_days      integer     NOT NULL DEFAULT 7 CHECK (max_days BETWEEN 1 AND 90),
    -- what a person may ask for themselves; an administrator may approve more
    privileges    jsonb       NOT NULL DEFAULT '["SELECT"]',
    allow_shared  boolean     NOT NULL DEFAULT false,
    roles         jsonb       NOT NULL DEFAULT '[]',
    allow_elevate boolean     NOT NULL DEFAULT false,
    updated_by    text,
    created_at    timestamptz NOT NULL DEFAULT now(),
    updated_at    timestamptz NOT NULL DEFAULT now()
);
CREATE UNIQUE INDEX IF NOT EXISTS policy_requestable_databases_target
    ON did.policy_requestable_databases (org_id, lower(host), engine, lower(database));

-- An approved policy request's grant (dbvault.RecordRequestGrant) starts at the request's window,
-- which may be later than the approval: nothing is provisioned for it, and it lets nobody in, before
-- starts_at. NULL (every other grant): from its approval.
ALTER TABLE did.db_access_requests ADD COLUMN IF NOT EXISTS starts_at timestamptz;
