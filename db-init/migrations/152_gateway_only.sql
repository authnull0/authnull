-- 152: "Gateway only" server groups (spec "P4 -- Gateway only", G2).
--
-- A server group set to report or enforce gets one managed AD sign-in policy
-- (policy_template_type 'gateway_only', policy_scope 'server_group:<id>') that blocks Kerberos
-- service tickets for its servers' Remote Desktop, WinRM, file sharing, WMI and SSH unless they
-- are asked for from a gateway's source address. Exempt accounts (break-glass) are left out of it.
--
-- A gateway's source addresses are what servers and DCs see it connect from: its private,
-- public and last-seen addresses, plus source_addresses an admin sets for NAT.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.epm_server_group ADD COLUMN IF NOT EXISTS gateway_only text NOT NULL DEFAULT 'off';
ALTER TABLE did.epm_server_group DROP CONSTRAINT IF EXISTS epm_server_group_gateway_only;
ALTER TABLE did.epm_server_group ADD CONSTRAINT epm_server_group_gateway_only
    CHECK (gateway_only IN ('off', 'report', 'enforce'));
ALTER TABLE did.epm_server_group ADD COLUMN IF NOT EXISTS gateway_only_exempt text[] NOT NULL DEFAULT '{}';

ALTER TABLE did.jump_server ADD COLUMN IF NOT EXISTS source_addresses text[] NOT NULL DEFAULT '{}';
