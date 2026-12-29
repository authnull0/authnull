-- 142: approvals another application asks for (internal/appapproval, docs/APPROVALS-API.md).
--
-- An application registered in AuthNull asks a named person a question of its own -- "Build Kimi K3
-- for about $42?" -- and the person answers in AuthNull Authenticator, any time until it expires.
-- idp_app_approvers is who an administrator lets each application ask; nobody until they say so.
-- app_approvals is every request and its answer, kept as the record of who approved what. The
-- question on each approver's phone is a did.ad_mfa_challenges row with gateway_id
-- 'approval:<app_approvals.id>', answered with the phone's signature like any other.
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.idp_app_approvers (
    app_id     uuid        NOT NULL REFERENCES did.idp_apps(id) ON DELETE CASCADE,
    email      text        NOT NULL,             -- lower case
    created_by integer,
    created_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (app_id, email)
);

-- No foreign key on app_id: the record outlives the application.
CREATE TABLE IF NOT EXISTS did.app_approvals (
    id          uuid        PRIMARY KEY,
    org_id      integer     NOT NULL,
    tenant_id   integer     NOT NULL,
    app_id      uuid        NOT NULL,
    app_name    text        NOT NULL,
    request_id  text        NOT NULL,            -- the application's own id for it
    approvers   jsonb       NOT NULL,            -- ["person@company.com"], as asked, sorted
    push_emails jsonb       NOT NULL,            -- {"address the phone is linked under": "approver as asked"}
    title       text        NOT NULL,
    message     text        NOT NULL,
    status      text        NOT NULL DEFAULT 'pending'
                CONSTRAINT app_approvals_status
                CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'cancelled')),
    decided_by  text,
    decided_at  timestamptz,
    client_ip   text,
    created_at  timestamptz NOT NULL DEFAULT now(),
    sent_at     timestamptz,                     -- null until the phones have been asked
    expires_at  timestamptz NOT NULL,
    -- The same request id never makes a second approval.
    CONSTRAINT app_approvals_request UNIQUE (app_id, request_id)
);

CREATE INDEX IF NOT EXISTS app_approvals_recent ON did.app_approvals (org_id, created_at DESC);
CREATE INDEX IF NOT EXISTS app_approvals_by_app ON did.app_approvals (app_id, created_at DESC);

CREATE INDEX IF NOT EXISTS ad_mfa_challenges_approval ON did.ad_mfa_challenges (gateway_id)
    WHERE gateway_id LIKE 'approval:%';
