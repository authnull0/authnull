-- One AuthNull user per email address in a tenant: a unique index on
-- did.users (domain_id, lower(email_address)).
--
-- Sign-in looks a user up by email. Two rows with one address in a tenant
-- make that lookup ambiguous, so the index keeps new duplicates out.
--
-- Existing duplicates are not resolved here: deciding which row to keep is a
-- person's job. When there are any, each is logged (tenant, address, user ids)
-- and the index is skipped, so a deploy never fails on old data. Once they are
-- cleaned up, the next start creates the index.
--
-- Rows with no address (NULL or '') are left out of the check and the index.
--
-- Migrations replay on every start: everything below is idempotent.

DO $$
DECLARE
    r record;
    found boolean := false;
BEGIN
    IF to_regclass('did.users') IS NULL THEN
        RETURN;
    END IF;
    IF to_regclass('did.users_tenant_email_uniq') IS NOT NULL THEN
        RETURN;
    END IF;

    FOR r IN
        SELECT domain_id,
               lower(email_address) AS email,
               count(*) AS n,
               string_agg(user_id::text, ', ' ORDER BY user_id) AS ids
          FROM did.users
         WHERE coalesce(email_address, '') <> ''
         GROUP BY domain_id, lower(email_address)
        HAVING count(*) > 1
    LOOP
        found := true;
        RAISE WARNING 'did.users: % rows share the address % in tenant %: user ids %',
            r.n, r.email, r.domain_id, r.ids;
    END LOOP;

    IF found THEN
        RAISE WARNING 'did.users_tenant_email_uniq not created: remove the duplicate addresses listed above, then restart';
        RETURN;
    END IF;

    CREATE UNIQUE INDEX users_tenant_email_uniq
        ON did.users (domain_id, lower(email_address))
     WHERE coalesce(email_address, '') <> '';
EXCEPTION WHEN others THEN
    RAISE WARNING 'did.users_tenant_email_uniq skipped: %', SQLERRM;
END $$;
