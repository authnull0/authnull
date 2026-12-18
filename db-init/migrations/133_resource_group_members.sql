-- Groups across every kind of resource. A site, group or tag (did.epm_server_group, migration 098)
-- held only servers (did.epm_server_group_mapping, which the SSH policy engine and its grant sync
-- read). This holds the other kinds -- databases, network devices, applications, AD computers --
-- in the same groups, so "the Dubai site" or "tag: pci" can name a database or a firewall too.
-- Servers stay in epm_server_group_mapping. resource_id is the id in the resource's own table, as
-- text (internal/resources). Idempotent: applied to every database with a did schema.

CREATE TABLE IF NOT EXISTS did.resource_group_members (
    group_id      integer     NOT NULL REFERENCES did.epm_server_group (id) ON DELETE CASCADE,
    resource_type text        NOT NULL CHECK (resource_type IN ('database', 'network_device', 'app', 'computer')),
    resource_id   text        NOT NULL,
    created_by    integer,
    created_at    timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (group_id, resource_type, resource_id)
);

CREATE INDEX IF NOT EXISTS resource_group_members_resource ON did.resource_group_members (resource_type, resource_id);
