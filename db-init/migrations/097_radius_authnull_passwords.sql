-- AuthNull AAA: RADIUS without AD, AuthNull checks the password.
--
-- The AuthNull AAA server (authnull-aaa) asks authnull-service to check a login's password
-- (POST /api/v1/aaa/password, the user's console password) or MS-CHAPv2 response
-- (POST /api/v1/aaa/mschapv2, the user's device password), or whether a push-only device's login
-- names an active user (POST /api/v1/aaa/user).
--
--   aaa_device_settings.push_only  the device's PAP / TACACS+ logins skip the password: the person
--                                  must be an active AuthNull user and approve the push.
--   aaa_password_failures          failed checks per user, for the lockout both routes share: 10
--                                  failures within 15 minutes of the first answer "wrong" until the
--                                  window ends. A right password deletes the row.
--   aaa_device_password_meta       who set each live device password ('admin' in the console, 'user' in
--                                  the self-service console) and when; deleted with it.
--   aaa_tenant_settings            users_set_device_password: users may set their own device password in
--                                  the self-service console. No row: on.
--
-- A device password is a vault secret (kind network_device_password, organisation level, account
-- network-device-password:<tenant id>:<lower-case email>) whose plaintext is the NT hash (16 bytes), never the
-- password. vault_secrets_kind_check is owned by 042_admin_account.sql; the new kind is added there.
--
-- Numbered 097, following 096_ssh_decisions_ca_decision_id.sql. Safe to replay: IF NOT EXISTS.

ALTER TABLE did.aaa_device_settings ADD COLUMN IF NOT EXISTS push_only boolean NOT NULL DEFAULT false;

CREATE TABLE IF NOT EXISTS did.aaa_password_failures (
    org_id       integer     NOT NULL,
    tenant_id    integer     NOT NULL,
    email        text        NOT NULL, -- lower-case
    failures     integer     NOT NULL,
    window_start timestamptz NOT NULL,
    PRIMARY KEY (org_id, tenant_id, email)
);

CREATE TABLE IF NOT EXISTS did.aaa_device_password_meta (
    org_id    integer     NOT NULL,
    tenant_id integer     NOT NULL,
    email     text        NOT NULL, -- lower-case
    set_by    text        NOT NULL CHECK (set_by IN ('admin', 'user')),
    set_at    timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (org_id, tenant_id, email)
);

CREATE TABLE IF NOT EXISTS did.aaa_tenant_settings (
    org_id                    integer NOT NULL,
    tenant_id                 integer NOT NULL,
    users_set_device_password boolean NOT NULL DEFAULT true,
    PRIMARY KEY (org_id, tenant_id)
);
