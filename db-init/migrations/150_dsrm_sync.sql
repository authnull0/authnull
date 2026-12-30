-- 150: each DC's DSRM password, synced from one domain account AuthNull rotates (design "Windows
-- PAM -- System Design" P2; spec "P2 -- Servers and domain controllers", P2-4).
--
-- An administrator creates one disabled domain account per directory and enrols it, marked as the
-- directory's DSRM source. After every rotation of it, each DC of the directory gets a sync_dsrm
-- job: its own DC sensor runs `ntdsutil "set dsrm password" "sync from domain account <name>"`,
-- verified on the lab DC (Windows Server 2022, as SYSTEM, from a disabled account, 29 Dec 2026).
-- Checking the DSRM password out is checking that account out (P1), approval required by default.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.ad_managed_accounts ADD COLUMN IF NOT EXISTS dsrm_source boolean NOT NULL DEFAULT false;
CREATE UNIQUE INDEX IF NOT EXISTS ad_managed_accounts_one_dsrm_source
    ON did.ad_managed_accounts (org_id, ad_domain_id) WHERE dsrm_source;

-- A sync job names the DC (its computer name, upper case) whose sensor runs it.
ALTER TABLE did.ad_sensor_jobs ADD COLUMN IF NOT EXISTS target_host text;
ALTER TABLE did.ad_sensor_jobs DROP CONSTRAINT IF EXISTS ad_sensor_jobs_kind;
ALTER TABLE did.ad_sensor_jobs ADD CONSTRAINT ad_sensor_jobs_kind CHECK (kind IN ('rotate_password', 'sync_dsrm'));
-- One open job per account, kind and DC: a rotation still joins an open rotation; a DC's sync
-- joins its own open sync; neither holds the other back.
DROP INDEX IF EXISTS did.ad_sensor_jobs_one_open;
CREATE UNIQUE INDEX IF NOT EXISTS ad_sensor_jobs_one_open_kind
    ON did.ad_sensor_jobs (org_id, ad_domain_id, object_guid, kind, coalesce(target_host, '')) WHERE status IN ('queued', 'claimed');

-- Each DC's last sync, or why it failed.
CREATE TABLE IF NOT EXISTS did.ad_dsrm_sync (
    org_id       integer     NOT NULL,
    ad_domain_id integer     NOT NULL,
    dc_host      text        NOT NULL, -- the DC's computer name, upper case
    object_guid  text        NOT NULL, -- the DSRM source it was synced from
    synced_at    timestamptz,
    error        text,
    error_at     timestamptz,
    PRIMARY KEY (org_id, ad_domain_id, dc_host)
);
