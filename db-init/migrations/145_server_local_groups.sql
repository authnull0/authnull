-- 145: who is in a Windows endpoint's local Administrators and Remote Desktop Users groups, as the
-- gateway last read them over WinRM with the endpoint's admin account (gateway job
-- read_local_groups; its kind is listed in 042). The Group Policy access map
-- (internal/ad/grouppolicy) uses a recent read as the members set on the server itself, outside
-- Group Policy, which the DC cannot see.
--
-- One row per endpoint: the last good read (groups: group SID -> [{sid, name}]) and, when the
-- latest attempt failed, why. Lives in each org's database. Replayed on every start: IF NOT EXISTS.

CREATE TABLE IF NOT EXISTS did.server_local_groups (
    org_id       integer     NOT NULL,
    endpoint_id  bigint      NOT NULL,
    read_at      timestamptz,
    groups       jsonb,
    error        text,
    error_at     timestamptz,
    PRIMARY KEY (org_id, endpoint_id)
);
