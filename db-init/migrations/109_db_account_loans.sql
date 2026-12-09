-- 109: lending an owned database account (dbvault/loans.go).
--
-- The owner of an account (092, db_account_owners) lends it to a teammate for a while: from now
-- until ends_at. One holder at a time: an account has at most one loan in force (ended_at IS
-- NULL), which the partial unique index guarantees under concurrent lends. While lent, only the
-- holder may log in as the account -- not the owner. A loan ends at ends_at (the sweep marks it
-- 'expired'), when the owner, an administrator or the server's database admin takes it back
-- ('taken_back'), or when the account changes or loses its owner ('owner_changed'). Rows are
-- never deleted: they are the loan history.
--
-- database_access_settings.loan_end_kills_sessions: whether the holder's open sessions on the
-- account are ended with the loan (default on).
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.db_account_loans (
    id           uuid        PRIMARY KEY,
    org_id       integer     NOT NULL,
    tenant_id    integer     NOT NULL,
    db_host_id   integer     NOT NULL,
    role         text        NOT NULL,
    owner_email  text        NOT NULL,
    holder_email text        NOT NULL,
    note         text,
    starts_at    timestamptz NOT NULL DEFAULT now(),
    ends_at      timestamptz NOT NULL,
    ended_at     timestamptz,
    ended_how    text
                 CONSTRAINT db_account_loans_ended_how CHECK (ended_how IN ('expired', 'taken_back', 'owner_changed')),
    ended_by     text,
    CONSTRAINT db_account_loans_window CHECK (ends_at > starts_at),
    CONSTRAINT db_account_loans_ended CHECK ((ended_at IS NULL) = (ended_how IS NULL))
);

CREATE UNIQUE INDEX IF NOT EXISTS db_account_loans_one_holder ON did.db_account_loans (org_id, db_host_id, role)
    WHERE ended_at IS NULL;
CREATE INDEX IF NOT EXISTS db_account_loans_role ON did.db_account_loans (org_id, role) WHERE ended_at IS NULL;
CREATE INDEX IF NOT EXISTS db_account_loans_history ON did.db_account_loans (org_id, tenant_id, starts_at DESC);

ALTER TABLE did.database_access_settings ADD COLUMN IF NOT EXISTS loan_end_kills_sessions boolean NOT NULL DEFAULT true;
