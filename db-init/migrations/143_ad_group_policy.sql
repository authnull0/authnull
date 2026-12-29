-- 143: AD Group Policy read by the DC sensor (design "AD Group Policy in AuthNull", phase 1).
--
-- Each full read the sensor ships (POST /ad/sensor/gpo/snapshot) is kept as it came, one JSON
-- document (adgpo.Report): the GPOs with their settings, the links, the containers, sites, the
-- principals and their groups, the domain's password policy and the findings. The access map is
-- worked out from the latest read when the console asks; nothing derived is stored, so a fix to the
-- precedence rules needs no re-read. The last 10 reads per directory are kept.
--
-- A report never holds a password: the sensor strips cpassword before shipping and reports its
-- presence as a finding (G8), and the route refuses a report that still has one.
--
-- Lives in each org's database. Replayed on every start: IF NOT EXISTS.

CREATE TABLE IF NOT EXISTS did.ad_gpo_snapshots (
    id                  bigserial   PRIMARY KEY,
    org_id              integer     NOT NULL,
    ad_domain_id        integer     NOT NULL,     -- did.active_directories.id: the sensor token's
    credential_id       integer,                  -- did.ad_sensor_credentials.id that shipped it
    read_at             timestamptz NOT NULL,     -- when the sensor read it
    received_at         timestamptz NOT NULL DEFAULT now(),
    gpo_count           integer     NOT NULL,
    principal_count     integer     NOT NULL,
    findings            jsonb       NOT NULL DEFAULT '[]'::jsonb,
    report              jsonb       NOT NULL
);

CREATE INDEX IF NOT EXISTS ad_gpo_snapshots_latest ON did.ad_gpo_snapshots (org_id, ad_domain_id, received_at DESC);
