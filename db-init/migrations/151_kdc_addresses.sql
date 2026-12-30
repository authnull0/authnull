-- 151: the KDCs a gateway reaches for each directory (spec "P3 -- Gateway Kerberos logon", K3).
--
-- rdpgw logs on to a domain-joined server with Kerberos when it knows the directory's realm and a
-- KDC it can reach. KDC addresses come from this per-directory setting first, then from the
-- addresses of targets linked to the directory's domain controllers. A directory with neither is
-- left out of the gateway's Kerberos config, so its servers keep using NTLM.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.active_directories ADD COLUMN IF NOT EXISTS kdc_addresses text[] NOT NULL DEFAULT '{}';
ALTER TABLE did.active_directories ADD COLUMN IF NOT EXISTS kdc_addresses_updated_by integer;
ALTER TABLE did.active_directories ADD COLUMN IF NOT EXISTS kdc_addresses_updated_at timestamptz;
