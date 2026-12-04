-- Server groups as a policy target: a KIND on each group, so one table carries
-- groups, sites and tags.
--
-- WHY
--
-- An SSH policy scoped people (users, directory groups) but named its servers
-- one host at a time. Estates are permissioned by where a server is (a site)
-- and what it is (a tag -- "firewalls", "prod-db") as much as by a hand-made
-- list, and all three are the same thing to the policy engine: a named set of
-- endpoints. did.epm_server_group already is that set (members in
-- did.epm_server_group_mapping), so a policy's ssh.serverGroups names rows here
-- and the kind is only how the console groups and labels them.
--
-- kind is 'group', 'site' or 'tag'; existing rows are plain groups.
-- A member appears once per group: the unique index below is what lets the
-- membership API replace a group's members without counting duplicates.
--
-- Numbered 098, following 097_radius_authnull_passwords.sql. Safe to run repeatedly, and
-- a no-op on a database without the tables.

DO $$
BEGIN
  IF to_regclass('did.epm_server_group') IS NOT NULL THEN
    ALTER TABLE did.epm_server_group
      ADD COLUMN IF NOT EXISTS kind character varying(16) NOT NULL DEFAULT 'group';
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'epm_server_group_kind_check') THEN
      ALTER TABLE did.epm_server_group
        ADD CONSTRAINT epm_server_group_kind_check CHECK (kind IN ('group', 'site', 'tag'));
    END IF;
  END IF;

  IF to_regclass('did.epm_server_group_mapping') IS NOT NULL THEN
    -- Duplicates from the old endpoint-group pages would block the index.
    DELETE FROM did.epm_server_group_mapping a
     USING did.epm_server_group_mapping b
     WHERE a.epm_server_group_id = b.epm_server_group_id
       AND a.machine_id = b.machine_id
       AND a.id > b.id;
    CREATE UNIQUE INDEX IF NOT EXISTS epm_server_group_mapping_member_uniq
      ON did.epm_server_group_mapping (epm_server_group_id, machine_id);
  END IF;
END $$;
