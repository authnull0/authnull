-- Direct access, per database server (internal/database/repo/direct_access.go).
--
-- An agent can serve several database servers (data-source.yaml: PostgreSQL and MySQL, or several
-- of either). Its direct-access report -- can anything but ProxySQL log in as a managed account? --
-- is per server, but was stored on the agent's did.epm_machines row (migration 069), so each
-- server's report overwrote the last. It is kept here per agent and server; the epm_machines
-- columns now hold the worst status across the agent's servers, for consoles that read only them.
-- server is "host:port" ("" for an agent that predates it).

CREATE TABLE IF NOT EXISTS did.db_direct_access (
    machine_id  integer     NOT NULL,
    tenant_id   integer     NOT NULL,
    server      text        NOT NULL DEFAULT '',
    engine      text        NOT NULL DEFAULT '',
    status      text        NOT NULL CONSTRAINT db_direct_access_status CHECK (status IN ('protected', 'exposed', 'unknown')),
    detail      text        NOT NULL DEFAULT '',
    checked_at  timestamptz NOT NULL,
    PRIMARY KEY (machine_id, server)
);
