-- 149: the gateway's admin account on a Windows endpoint is rotated too (design "Windows PAM --
-- System Design" P2; spec "P2 -- Servers and domain controllers", P2-1).
--
-- The local admin account an administrator gives AuthNull for WinRM (042, vault kind
-- admin_credential) used never to change: whoever typed it still knew it. A rotate_admin_password
-- job now changes it: the gateway stages the new password (vault kind admin_credential_staged),
-- sets it with the old one, logs on with the new one in a fresh connection, and only then is the
-- staged credential promoted and the old one retired. A change not yet proven leaves the endpoint
-- 'unconfirmed' with both kept; the next job tries the staged one first, then the old.
--
-- The vault and job kinds are listed in 042, which owns those constraints.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS admin_rotation_days integer;  -- null: off
ALTER TABLE did.epm_machines DROP CONSTRAINT IF EXISTS epm_machines_admin_rotation_days;
ALTER TABLE did.epm_machines ADD CONSTRAINT epm_machines_admin_rotation_days
    CHECK (admin_rotation_days IS NULL OR admin_rotation_days BETWEEN 1 AND 365);
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS admin_rotated_at timestamptz;
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS admin_next_due_at timestamptz;
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS admin_rotation_state text;
ALTER TABLE did.epm_machines DROP CONSTRAINT IF EXISTS epm_machines_admin_rotation_state;
ALTER TABLE did.epm_machines ADD CONSTRAINT epm_machines_admin_rotation_state
    CHECK (admin_rotation_state IS NULL OR admin_rotation_state IN ('ok', 'unconfirmed', 'failed'));
ALTER TABLE did.epm_machines ADD COLUMN IF NOT EXISTS admin_rotation_detail text;
