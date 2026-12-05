-- 106: database security alerts, and the failed-login lockout settings.
--
-- did.db_security_alerts holds what an administrator should look at:
--   login_lockout        a person, service account or client address failed too many database
--                        logins in a short window and is locked out for a while (authn-service)
--   refused_statements   many statements refused in one session                 (dbsecurity)
--   unusual_hour         a login at an hour the person has never logged in at    (dbsecurity)
--   statement_spike      a session ran far more statements a minute than usual  (dbsecurity)
-- The console lists them and acknowledges them (POST /api/v1/database/security/alerts/*).
--
-- The lockout thresholds are per tenant in did.database_access_settings; NULL is the default
-- (5 failures in 5 minutes lock for 15 minutes), lockout_failures 0 turns lockout off.
--
-- Lives in each org's database. Numbered 106. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.db_security_alerts (
    id                bigserial   PRIMARY KEY,
    org_id            integer     NOT NULL,
    tenant_id         integer     NOT NULL,
    at                timestamptz NOT NULL DEFAULT now(),
    kind              text        NOT NULL,
    severity          text        NOT NULL DEFAULT 'warning'
                      CONSTRAINT db_security_alerts_severity CHECK (severity IN ('info', 'warning', 'critical')),
    subject_type      text        NOT NULL,   -- user | service_account | ip
    subject           text        NOT NULL,   -- email, account name or address
    client_ip         text,
    database_name     text,
    db_user           text,
    proxy_session_id  bigint,
    message           text        NOT NULL,
    details           jsonb       NOT NULL DEFAULT '{}',
    -- One alert per thing: a rule that fires again for the same session or hour adds nothing.
    dedup_key         text        UNIQUE,
    acknowledged_at   timestamptz,
    acknowledged_by   integer
);

CREATE INDEX IF NOT EXISTS db_security_alerts_recent ON did.db_security_alerts (org_id, tenant_id, at DESC);

DO $$
BEGIN
    IF to_regclass('did.database_access_settings') IS NULL THEN
        RETURN;
    END IF;
    ALTER TABLE did.database_access_settings
        ADD COLUMN IF NOT EXISTS lockout_failures       integer CHECK (lockout_failures BETWEEN 0 AND 100),
        ADD COLUMN IF NOT EXISTS lockout_window_minutes integer CHECK (lockout_window_minutes BETWEEN 1 AND 1440),
        ADD COLUMN IF NOT EXISTS lockout_minutes        integer CHECK (lockout_minutes BETWEEN 1 AND 1440);
END $$;
