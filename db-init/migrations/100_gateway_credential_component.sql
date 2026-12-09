-- A component on gateway credentials: sshproxy and rdpgw on one gateway each
-- hold their own credential (design doc, B1, decision D1).
--
-- WHY
--
-- A credential is bound to one did.jump_server row. Two processes sharing one
-- would overwrite each other's heartbeat, claim each other's jobs, and both
-- break when either is rotated. So the gateway row stays one (the console
-- shows one gateway per VM) and each process on it gets a credential of its
-- own component; routes accept only their component's tokens
-- (gatewayauth.RequireComponent).
--
-- Existing credentials are sshproxy's: component 'ssh'.
--
-- Numbered 100, following 099_rdp_sessions.sql. Safe to run repeatedly.

DO $$
BEGIN
  IF to_regclass('did.gateway_credentials') IS NOT NULL THEN
    ALTER TABLE did.gateway_credentials ADD COLUMN IF NOT EXISTS component text NOT NULL DEFAULT 'ssh';
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'gateway_credentials_component_check') THEN
      ALTER TABLE did.gateway_credentials
        ADD CONSTRAINT gateway_credentials_component_check CHECK (component IN ('ssh', 'rdp'));
    END IF;
    DROP INDEX IF EXISTS did.gateway_credentials_one_active;
    CREATE UNIQUE INDEX IF NOT EXISTS gateway_credentials_one_active_per_component
      ON did.gateway_credentials (org_id, jump_server_id, component) WHERE revoked_at IS NULL;
  END IF;
END $$;
