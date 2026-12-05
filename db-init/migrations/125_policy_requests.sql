-- Policy requests (internal/policyrequests): people ask for access by requesting a policy
-- themselves, from the end-user console -- "our workflow starts from policy". Administrators set
-- the defaults (policies by directory group); anything beyond them a person requests: which
-- resource, from when until when, and why. An administrator (never the requester) reviews it,
-- talks it over in its comments, may change it, and approves or rejects it. Approval turns it
-- into an ordinary policy (did.auth_policy_json) whose validity window (policy_json.validity) is
-- the request's: in force from its start, as if it did not exist after its end.
--
-- Kinds: 'app' first (an application, replacing the app catalog's access requests); database,
-- endpoint, Active Directory and RADIUS follow, each with its own spec.
--
--   policy_requests.status   pending -> approved | rejected | cancelled
--   policy_requests.spec     what was asked for, by kind ({"appId": …} for an application)
--   policy_requests.policy_id the policy an approval created
--
-- Numbered 125, following 124 (web gateway sessions, on its own branch) and
-- 123_idp_saml_idp_initiated.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.policy_requests (
    id              uuid        PRIMARY KEY,
    org_id          integer     NOT NULL,
    tenant_id       integer     NOT NULL,
    kind            text        NOT NULL CHECK (kind IN ('app')),
    spec            jsonb       NOT NULL,
    title           text        NOT NULL,
    requester_id    integer     NOT NULL,
    requester_email text        NOT NULL,
    justification   text        NOT NULL,
    valid_from      timestamptz NOT NULL,
    valid_until     timestamptz NOT NULL,
    status          text        NOT NULL DEFAULT 'pending'
                    CHECK (status IN ('pending', 'approved', 'rejected', 'cancelled')),
    decided_by      text,
    decided_at      timestamptz,
    decision_note   text,
    require_mfa     boolean,
    policy_id       uuid,
    created_at      timestamptz NOT NULL DEFAULT now(),
    updated_at      timestamptz NOT NULL DEFAULT now(),
    CHECK (valid_until > valid_from)
);
CREATE INDEX IF NOT EXISTS policy_requests_requester ON did.policy_requests (org_id, requester_id, created_at DESC);
CREATE INDEX IF NOT EXISTS policy_requests_pending ON did.policy_requests (org_id, created_at) WHERE status = 'pending';

CREATE TABLE IF NOT EXISTS did.policy_request_comments (
    id          bigserial   PRIMARY KEY,
    org_id      integer     NOT NULL,
    request_id  uuid        NOT NULL REFERENCES did.policy_requests (id) ON DELETE CASCADE,
    author_id   integer     NOT NULL,
    author_email text       NOT NULL,
    -- requester or approver (an administrator), as they were when they wrote it
    author_role text        NOT NULL CHECK (author_role IN ('requester', 'approver')),
    body        text        NOT NULL,
    -- what the comment records besides its text: 'updated' (the requester changed the request),
    -- 'approved', 'rejected', 'cancelled'; NULL for a plain comment
    event       text,
    created_at  timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS policy_request_comments_request ON did.policy_request_comments (request_id, id);
