-- 110: database admins per database server (dbvault/admins.go).
--
-- An administrator names, per server (db_hosts), one primary admin and any number of alternates:
-- AuthNull users, by email. The primary admin is an approver of every access request for a
-- database on the server, may revoke its grants, may set and remove its account owners and may
-- take back its loans. Alternates have no rights but one: taking the primary role over when the
-- primary is away (db_admin_takeovers) -- at once, with a reason, the primary told by email. The
-- previous primary becomes an alternate; an administrator can revert the takeover.
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.db_host_admins (
    org_id      integer     NOT NULL,
    tenant_id   integer     NOT NULL,
    db_host_id  integer     NOT NULL,
    admin_email text        NOT NULL,
    role        text        NOT NULL
                CONSTRAINT db_host_admins_role CHECK (role IN ('primary', 'alternate')),
    set_by      text,
    set_at      timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (org_id, db_host_id, admin_email)
);

CREATE UNIQUE INDEX IF NOT EXISTS db_host_admins_one_primary ON did.db_host_admins (org_id, db_host_id) WHERE role = 'primary';
CREATE INDEX IF NOT EXISTS db_host_admins_email ON did.db_host_admins (org_id, admin_email);

CREATE TABLE IF NOT EXISTS did.db_admin_takeovers (
    id               uuid        PRIMARY KEY,
    org_id           integer     NOT NULL,
    tenant_id        integer     NOT NULL,
    db_host_id       integer     NOT NULL,
    taken_by         text        NOT NULL,
    previous_primary text,
    reason           text        NOT NULL,
    taken_at         timestamptz NOT NULL DEFAULT now(),
    reverted_at      timestamptz,
    reverted_by      text
);

CREATE INDEX IF NOT EXISTS db_admin_takeovers_host ON did.db_admin_takeovers (org_id, db_host_id, taken_at DESC);
