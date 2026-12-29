-- 146: who may use a privileged account (design "Windows PAM -- System Design" P1, and its spec
-- "AD privileged accounts -- check-out permissions v2", 28 Dec 2026).
--
-- A vaulted account -- a server's local account (did.password_accounts / vault account_password)
-- or an enrolled AD account (did.ad_managed_accounts / vault ad_password) -- is named by its
-- account key: 'local:<endpoint id>:<account>' (the name as vaulted) or 'ad:<directory id>:<objectGUID>'
-- (the GUID in lower case).
-- AuthNull administrators may always use every account (W6); pam_account_members adds other
-- people, by user id or AuthNull group id. No row = the defaults: administrators only, no approval,
-- 60 minutes -- exactly v1, so nothing changes until an administrator sets an account's access.
--
-- Lives in each org's database. Replayed on every start: idempotent.

CREATE TABLE IF NOT EXISTS did.pam_account_access (
    org_id                integer     NOT NULL,
    tenant_id             integer     NOT NULL,
    account_key           text        NOT NULL,
    approval_required     boolean     NOT NULL DEFAULT false,
    require_justification boolean     NOT NULL DEFAULT false,
    require_ticket        boolean     NOT NULL DEFAULT false,
    max_minutes           integer     NOT NULL DEFAULT 60
                          CONSTRAINT pam_account_access_minutes CHECK (max_minutes BETWEEN 5 AND 1440),
    updated_by            integer,
    updated_at            timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (org_id, account_key)
);

CREATE TABLE IF NOT EXISTS did.pam_account_members (
    org_id      integer     NOT NULL,
    account_key text        NOT NULL,
    role        text        NOT NULL CONSTRAINT pam_account_members_role CHECK (role IN ('user', 'approver')),
    subject     text        NOT NULL CONSTRAINT pam_account_members_subject CHECK (subject IN ('person', 'group')),
    subject_id  integer     NOT NULL,
    created_by  integer,
    created_at  timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (org_id, account_key, role, subject, subject_id)
);

-- "Which accounts may this person (or their groups) use": the self-service list.
CREATE INDEX IF NOT EXISTS pam_account_members_subject
    ON did.pam_account_members (org_id, role, subject, subject_id);

-- A local check-out can now be checked back in (the AD one already could).
ALTER TABLE did.password_reveals ADD COLUMN IF NOT EXISTS checked_in_at timestamptz;
ALTER TABLE did.password_reveals DROP CONSTRAINT IF EXISTS password_reveals_status_check;
ALTER TABLE did.password_reveals DROP CONSTRAINT IF EXISTS password_reveals_status;
ALTER TABLE did.password_reveals ADD CONSTRAINT password_reveals_status
    CHECK (status IN ('pending', 'approved', 'denied', 'expired', 'shown', 'checked_in', 'ended'));
-- ('ended' is 147's: migrations replay on every start, and a narrower list here would fail against
-- rows that already have it.)
