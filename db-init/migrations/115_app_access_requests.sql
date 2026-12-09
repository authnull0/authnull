-- 115: just-in-time application access: requests, approvals, grants (internal/appaccess).
--
-- An app policy can require approval (actions.approval). Approval of each sign-in is asked during
-- the sign-in itself (authn-service app_approval.go). This is the other way in, as for databases
-- (migration 080): a person asks ahead -- for how long, why, under which ticket -- the approvers
-- are pushed and can decide in the console at any time, and an approval is a grant: sign-ins to
-- the application under the policy until ends_at (or, for a policy whose validMinutes is 0, one
-- sign-in). The policy engine's answer to authn-service carries the person's active grant, and the
-- application's session ends no later than ends_at.
--
-- The requester is an AuthNull user (did.users.user_id), as the console knows them and as an app
-- sign-in names them.
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.app_access_requests (
    id              uuid        PRIMARY KEY,
    org_id          integer     NOT NULL,
    tenant_id       integer     NOT NULL,
    policy_id       uuid        NOT NULL,
    app_id          uuid        NOT NULL,
    app_name        text        NOT NULL DEFAULT '',
    requester_id    integer     NOT NULL,
    requester_email text        NOT NULL,
    minutes         integer     NOT NULL DEFAULT 0,  -- 0: one sign-in (validMinutes 0)
    justification   text,
    ticket          text,
    approvers       jsonb       NOT NULL,            -- the emails pushed, as resolved at the request
    challenges      jsonb       NOT NULL DEFAULT '[]', -- [{email, challengeId}]
    status          text        NOT NULL DEFAULT 'pending'
                    CONSTRAINT app_access_requests_status
                    CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'cancelled', 'revoked', 'used')),
    decided_by      text,
    decided_at      timestamptz,
    decision_note   text,
    ends_at         timestamptz,
    used_at         timestamptz,
    client_ip       text,
    created_at      timestamptz NOT NULL DEFAULT now(),
    updated_at      timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS app_access_requests_requester ON did.app_access_requests (org_id, requester_id, app_id, status);
CREATE INDEX IF NOT EXISTS app_access_requests_pending ON did.app_access_requests (org_id, status) WHERE status = 'pending';
