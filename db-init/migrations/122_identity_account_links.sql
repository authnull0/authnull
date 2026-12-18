-- Identity account links: which AuthNull identity a directory account belongs to.
--
-- A person's AuthNull identity is their platform user (did.users), anchored on the email
-- they were onboarded with -- the one their phone is enrolled under. Their directory
-- accounts (did.ad_users: AD and Entra) can carry other names and emails
-- ("AUTHNULL\satyam", satyam@authnull.lab for sathyam@authnull.com). Before this table the
-- only connection was an equal email, so such a person got no push for their AD logons
-- unless every policy named them as its IAM user.
--
-- One row per directory account. user_id NULL records an administrator's explicit unlink,
-- so automatic linking never re-links an account an administrator detached.
-- Idempotent: applied to every database with a did schema.

CREATE TABLE IF NOT EXISTS did.identity_account_links (
    ad_user_id integer     PRIMARY KEY REFERENCES did.ad_users (id) ON DELETE CASCADE,
    user_id    integer     REFERENCES did.users (user_id) ON DELETE CASCADE,
    source     text        NOT NULL CHECK (source IN ('auto_email', 'auto_upn', 'admin')),
    created_by integer,
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS identity_account_links_user ON did.identity_account_links (user_id);

-- Existing accounts: link where the directory email, then the UPN, names exactly one
-- platform user of the same tenant. The same rules as identitylinks.AutoLinkDirectory.
INSERT INTO did.identity_account_links (ad_user_id, user_id, source)
SELECT a.id, min(u.user_id), 'auto_email'
  FROM did.ad_users a
  JOIN did.users u ON lower(btrim(u.email_address)) = lower(btrim(a.email_id))
                  AND u.domain_id = a.tenant_id::text
 WHERE btrim(coalesce(a.email_id, '')) <> ''
 GROUP BY a.id
HAVING count(*) = 1
ON CONFLICT (ad_user_id) DO NOTHING;

INSERT INTO did.identity_account_links (ad_user_id, user_id, source)
SELECT a.id, min(u.user_id), 'auto_upn'
  FROM did.ad_users a
  JOIN did.users u ON lower(btrim(u.email_address)) = lower(btrim(a.user_principal_name))
                  AND u.domain_id = a.tenant_id::text
 WHERE btrim(coalesce(a.user_principal_name, '')) <> ''
 GROUP BY a.id
HAVING count(*) = 1
ON CONFLICT (ad_user_id) DO NOTHING;
