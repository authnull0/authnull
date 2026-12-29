-- 147: asking to use a privileged account, and every use's end (design "Windows PAM -- System
-- Design" P1, PR B; spec "check-out permissions v2", rules C4-C11).
--
-- A person asks to use an account (local or AD, by account key as in 146) for some minutes, with a
-- reason and a ticket when the account wants them. An account that requires approval pushes its
-- approvers -- never the requester; the first approval approves, and the approved window runs from
-- then for the minutes asked. Pending requests expire after 60 minutes.
--
-- Every use now has an end: a check-out (password_reveals for local accounts, ad_password_checkouts
-- for AD accounts) gets ends_at when its password is shown -- its minutes, cut at its request's
-- window. The account is rotated when the last open use ends (C8): checked in, time up, revoked by
-- an administrator, or the person lost access. A gateway session gets the same (PR C).
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.pam_access_requests (
    id              uuid        PRIMARY KEY,
    org_id          integer     NOT NULL,
    tenant_id       integer     NOT NULL,
    account_key     text        NOT NULL,
    requester_id    integer     NOT NULL,
    requester_email text        NOT NULL,
    minutes         integer     NOT NULL CONSTRAINT pam_access_requests_minutes CHECK (minutes BETWEEN 5 AND 1440),
    justification   text,
    ticket          text,
    approvers       jsonb       NOT NULL DEFAULT '[]', -- the approvers' emails, as resolved at the request
    challenges      jsonb       NOT NULL DEFAULT '[]', -- [{email, challengeId}]
    status          text        NOT NULL DEFAULT 'pending'
                    CONSTRAINT pam_access_requests_status CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'cancelled')),
    decided_by      text,
    decided_at      timestamptz,
    decision_note   text,
    window_ends_at  timestamptz,
    client_ip       text,
    created_at      timestamptz NOT NULL DEFAULT now(),
    updated_at      timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS pam_access_requests_pending ON did.pam_access_requests (org_id, status) WHERE status = 'pending';
CREATE INDEX IF NOT EXISTS pam_access_requests_requester ON did.pam_access_requests (org_id, requester_id, account_key, created_at DESC);

-- A check-out's request, length and end. status 'ended' is a use AuthNull ended (ended_how says why);
-- 'checked_in' is one its holder ended.
ALTER TABLE did.password_reveals ADD COLUMN IF NOT EXISTS request_id uuid;
ALTER TABLE did.password_reveals ADD COLUMN IF NOT EXISTS minutes integer;
ALTER TABLE did.password_reveals ADD COLUMN IF NOT EXISTS ends_at timestamptz;
ALTER TABLE did.password_reveals ADD COLUMN IF NOT EXISTS ended_how text;
ALTER TABLE did.password_reveals DROP CONSTRAINT IF EXISTS password_reveals_status;
ALTER TABLE did.password_reveals ADD CONSTRAINT password_reveals_status
    CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'shown', 'checked_in', 'ended'));
ALTER TABLE did.password_reveals DROP CONSTRAINT IF EXISTS password_reveals_ended_how;
ALTER TABLE did.password_reveals ADD CONSTRAINT password_reveals_ended_how
    CHECK (ended_how IS NULL OR ended_how IN ('checked_in', 'expired', 'revoked', 'lost_access'));
CREATE INDEX IF NOT EXISTS password_reveals_open ON did.password_reveals (org_id, endpoint_id, account) WHERE status = 'shown';

ALTER TABLE did.ad_password_checkouts ADD COLUMN IF NOT EXISTS request_id uuid;
ALTER TABLE did.ad_password_checkouts ADD COLUMN IF NOT EXISTS minutes integer;
ALTER TABLE did.ad_password_checkouts ADD COLUMN IF NOT EXISTS ends_at timestamptz;
ALTER TABLE did.ad_password_checkouts ADD COLUMN IF NOT EXISTS ended_how text;
ALTER TABLE did.ad_password_checkouts DROP CONSTRAINT IF EXISTS ad_password_checkouts_status;
ALTER TABLE did.ad_password_checkouts ADD CONSTRAINT ad_password_checkouts_status
    CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'shown', 'checked_in', 'ended'));
ALTER TABLE did.ad_password_checkouts DROP CONSTRAINT IF EXISTS ad_password_checkouts_ended_how;
ALTER TABLE did.ad_password_checkouts ADD CONSTRAINT ad_password_checkouts_ended_how
    CHECK (ended_how IS NULL OR ended_how IN ('checked_in', 'expired', 'revoked', 'lost_access'));
CREATE INDEX IF NOT EXISTS ad_password_checkouts_open ON did.ad_password_checkouts (org_id, ad_domain_id, object_guid) WHERE status = 'shown';

-- A gateway session's request and end (PR C fills them).
ALTER TABLE did.rdp_sessions ADD COLUMN IF NOT EXISTS access_request_id uuid;
ALTER TABLE did.rdp_sessions ADD COLUMN IF NOT EXISTS ends_at timestamptz;
