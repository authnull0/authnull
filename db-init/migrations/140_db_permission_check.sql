-- "Check database permissions" (internal/database/dbvault/permcheck.go): an agent job of kind
-- check_permissions (added to the kinds in 092) whose answer is a report of what the agent's login
-- may and may not do on the database server, kept on the job.
ALTER TABLE did.db_agent_jobs ADD COLUMN IF NOT EXISTS report jsonb;
CREATE INDEX IF NOT EXISTS db_agent_jobs_checks ON did.db_agent_jobs (org_id, db_host_id, created_at DESC)
    WHERE kind = 'check_permissions';
