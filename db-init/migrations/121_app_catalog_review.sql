-- The app catalog's review (internal/appaccess catalog.go): a catalog request is no longer pushed
-- to every administrator. It waits in the console's Approvals; an administrator reviews it, may
-- change when it starts and how long it lasts, and approves -- and the approval is confirmed with a
-- push to that administrator's own phone before it takes effect.
--
--   starts_at        when the requester asked the access to start; NULL: as soon as it is approved
--   grant_starts_at  when the approved access starts (the reviewer may move it); NULL on older
--                    grants, which start when they were decided (decided_at)
--   confirm          an approval waiting for its approver's push:
--                    {by, challengeId, minutes, startsAt, note, at}; NULL otherwise
--
-- Numbered 121, following 120_idp_app_requestable.sql. Safe to run repeatedly.

ALTER TABLE did.app_access_requests ADD COLUMN IF NOT EXISTS starts_at timestamptz;
ALTER TABLE did.app_access_requests ADD COLUMN IF NOT EXISTS grant_starts_at timestamptz;
ALTER TABLE did.app_access_requests ADD COLUMN IF NOT EXISTS confirm jsonb;
