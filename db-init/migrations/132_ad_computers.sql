-- AD computers, synced by the DC sensor (objectCategory=computer): the machines of a directory,
-- for policies, the resource registry and posture. One row per computer object, keyed by its
-- objectGUID within the directory, which survives a rename. A computer that disappears from AD is
-- marked Removed, never deleted. Idempotent: applied to every database with a did schema.

CREATE TABLE IF NOT EXISTS did.ad_computers (
    id            serial      PRIMARY KEY,
    domain_id     integer     NOT NULL,           -- did.active_directories.id
    tenant_id     integer,
    org_id        integer,
    object_guid   text        NOT NULL,
    name          text        NOT NULL DEFAULT '', -- sAMAccountName without the trailing $
    dns_host_name text        NOT NULL DEFAULT '',
    os            text        NOT NULL DEFAULT '',
    os_version    text        NOT NULL DEFAULT '',
    dn            text        NOT NULL DEFAULT '',
    ou            text        NOT NULL DEFAULT '',
    enabled       boolean     NOT NULL DEFAULT true,
    last_logon    timestamptz,
    status        text        NOT NULL DEFAULT 'Active' CHECK (status IN ('Active', 'Removed')),
    created_at    timestamptz NOT NULL DEFAULT now(),
    updated_at    timestamptz NOT NULL DEFAULT now()
);

CREATE UNIQUE INDEX IF NOT EXISTS ad_computers_domain_guid ON did.ad_computers (domain_id, lower(object_guid));
CREATE INDEX IF NOT EXISTS ad_computers_tenant ON did.ad_computers (tenant_id, status);
