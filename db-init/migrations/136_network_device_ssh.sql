-- SSH to network devices through the PAM gateway (sshproxy). A switch or router cannot be enrolled
-- like an endpoint (no setup script, no sudo), so it gets no did.epm_machines row: the console's
-- network device names the gateway that reaches it, the address users type, and the admin account the
-- gateway logs in as. That account's password is a vault secret (kind network_device_login, added to
-- vault_secrets_kind_check in 042_admin_account.sql), released to that gateway once per approved
-- session. Users still type  account@host@gateway  and an SSH policy naming the host decides.
--
-- Idempotent: applied to every database with a did schema.

CREATE TABLE IF NOT EXISTS did.network_device_ssh (
    device_id       uuid PRIMARY KEY REFERENCES did.network_devices(id) ON DELETE CASCADE,
    org_id          integer NOT NULL,
    tenant_id       integer NOT NULL,
    jump_server_id  integer NOT NULL,
    host            text    NOT NULL,  -- management address users connect to (IP or DNS name)
    account         text    NOT NULL,  -- the admin login the gateway uses on the device
    vault_secret_id uuid,
    updated_by      integer,
    updated_at      timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS network_device_ssh_gateway ON did.network_device_ssh (jump_server_id);
