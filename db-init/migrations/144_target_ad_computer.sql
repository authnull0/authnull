-- 144: which synced AD computer (did.ad_computers.object_guid) an RDP target is. A target added by
-- hand under another name ("rdp-lab" for WIN-BE31O3LFJB4) cannot be matched by name; the Group
-- Policy access map (internal/ad/grouppolicy) needs to know which computer it is. Set by
-- /instances/fromADComputer and /instances/linkComputer. Lives in each org's database. Replayed on
-- every start: IF NOT EXISTS.

ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS ad_computer_guid text;
