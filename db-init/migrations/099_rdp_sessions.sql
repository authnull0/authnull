-- Shared RDP sessions (design doc "PAM Permissions & Shared RDP", B1 design),
-- in each ORGANISATION database.
--
-- WHY
--
-- A shared RDP session is one Windows logon, opened by the gateway (rdpgw +
-- guacd) with a vaulted local-account password, watched by up to five people
-- and typed into by one. The broker (internal/pam/rdpsessions) keeps who is in
-- it and who controls it; rdpgw enforces that.
--
--   rdp_sessions        one row per session; state pending -> waiting_for_watcher
--                       -> active -> ended (final); controller = one participant
--   rdp_participants    the people; a joiner holds a seat from the invite on and
--                       is attached once their decision allowed them (MFA)
--   rdp_tickets         one-time admission to rdpgw, 60 s, hash only
--   rdp_invites         one-time join links, 15 min, hash only
--   rdp_session_events  the timeline: start, allow, invite, join, attach, control,
--                       leave, end -- who and when (B9)
--   rdp_decisions       written by authn-service per RDP decision (start / join);
--                       the credential is released once per allowed start
--
-- Numbered 099, following 098_server_group_kind.sql. Safe to run repeatedly.

CREATE TABLE IF NOT EXISTS did.rdp_sessions (
    id                       uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
    org_id                   integer     NOT NULL,
    endpoint_id              bigint      NOT NULL,
    account                  text        NOT NULL,
    jump_server_id           integer     NOT NULL,
    owner_email              text        NOT NULL,
    state                    text        NOT NULL DEFAULT 'pending'
        CHECK (state IN ('pending', 'waiting_for_watcher', 'active', 'ended')),
    controller_participant_id uuid,
    max_participants         integer     NOT NULL DEFAULT 5 CHECK (max_participants BETWEEN 1 AND 5),
    require_watcher          boolean     NOT NULL DEFAULT false,
    created_at               timestamptz NOT NULL DEFAULT now(),
    started_at               timestamptz,
    ended_at                 timestamptz,
    end_reason               text
);
CREATE INDEX IF NOT EXISTS rdp_sessions_live ON did.rdp_sessions (org_id, jump_server_id) WHERE state <> 'ended';

CREATE TABLE IF NOT EXISTS did.rdp_participants (
    id          uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
    org_id      integer     NOT NULL,
    session_id  uuid        NOT NULL REFERENCES did.rdp_sessions (id),
    email       text        NOT NULL,
    role        text        NOT NULL CHECK (role IN ('owner', 'viewer')),
    joined_at   timestamptz NOT NULL DEFAULT now(),
    attached_at timestamptz,
    left_at     timestamptz
);
-- One seat per person per session while they are in it.
CREATE UNIQUE INDEX IF NOT EXISTS rdp_participants_one_seat
    ON did.rdp_participants (session_id, lower(email)) WHERE left_at IS NULL;

CREATE TABLE IF NOT EXISTS did.rdp_tickets (
    token_hash     text        PRIMARY KEY,
    org_id         integer     NOT NULL,
    session_id     uuid        NOT NULL REFERENCES did.rdp_sessions (id),
    participant_id uuid        NOT NULL REFERENCES did.rdp_participants (id),
    expires_at     timestamptz NOT NULL,
    used_at        timestamptz
);

CREATE TABLE IF NOT EXISTS did.rdp_invites (
    token_hash text        PRIMARY KEY,
    org_id     integer     NOT NULL,
    session_id uuid        NOT NULL REFERENCES did.rdp_sessions (id),
    created_by text        NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    expires_at timestamptz NOT NULL,
    used_at    timestamptz,
    used_by    text
);

CREATE TABLE IF NOT EXISTS did.rdp_session_events (
    id         bigserial   PRIMARY KEY,
    org_id     integer     NOT NULL,
    session_id uuid        NOT NULL REFERENCES did.rdp_sessions (id),
    at         timestamptz NOT NULL DEFAULT clock_timestamp(),
    kind       text        NOT NULL,
    actor      text,
    detail     text
);
CREATE INDEX IF NOT EXISTS rdp_session_events_session ON did.rdp_session_events (session_id, id);

CREATE TABLE IF NOT EXISTS did.rdp_decisions (
    id                     uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
    org_id                 integer     NOT NULL,
    session_id             uuid        NOT NULL REFERENCES did.rdp_sessions (id),
    participant_id         uuid        NOT NULL REFERENCES did.rdp_participants (id),
    action                 text        NOT NULL CHECK (action IN ('start', 'join')),
    email                  text        NOT NULL,
    outcome                text        NOT NULL CHECK (outcome IN ('allow', 'deny')),
    reason                 text,
    policy_id              uuid,
    mfa_challenge_ref      text,
    decided_at             timestamptz NOT NULL DEFAULT now(),
    credential_released_at timestamptz
);
CREATE INDEX IF NOT EXISTS rdp_decisions_session ON did.rdp_decisions (session_id);
