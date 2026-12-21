-- AuthNull groups: groups of people from any source, managed in AuthNull (design: "User lifecycle
-- and groups"). A customer with no directory has no other groups; one with AD uses them beside
-- the directory's (what AD does not model: "PAM approvers", "NOC on-call", contractors).
--
-- Policies name an AuthNull group by id (policy_json <channel>.authnullGroups), never by name, so
-- an AuthNull group and a directory group with the same name never match each other. Only an
-- active person gets access through a group (did.users.lifecycle_state, migration 134).
--
-- Idempotent: applied to every database with a did schema.

CREATE TABLE IF NOT EXISTS did.authnull_groups (
    id          serial      PRIMARY KEY,
    tenant_id   integer     NOT NULL,
    name        text        NOT NULL CHECK (btrim(name) <> ''),
    description text        NOT NULL DEFAULT '',
    created_by  integer,
    created_at  timestamptz NOT NULL DEFAULT now(),
    updated_at  timestamptz NOT NULL DEFAULT now()
);

CREATE UNIQUE INDEX IF NOT EXISTS authnull_groups_tenant_name ON did.authnull_groups (tenant_id, lower(btrim(name)));

CREATE TABLE IF NOT EXISTS did.authnull_group_members (
    group_id integer     NOT NULL REFERENCES did.authnull_groups (id) ON DELETE CASCADE,
    user_id  integer     NOT NULL REFERENCES did.users (user_id) ON DELETE CASCADE,
    added_by integer,
    added_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (group_id, user_id)
);

CREATE INDEX IF NOT EXISTS authnull_group_members_user ON did.authnull_group_members (user_id);
