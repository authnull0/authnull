-- 096: link each SSH decision to its conditional access decision.
--
-- authn-service stores the engine's decisionId (did.ca_decision_log.id, the answer before any
-- push) on the did.ssh_decisions row it writes, as 093 does for the database and auth logs. The
-- SSH access log (/pam/ssh/accessLog) returns it as caDecisionId and filters by policy through
-- it (policyId); decisionLog/list {"decisionId"} gives that sign-in's decisions.
--
-- Lives in each org's database. Replayed on every start: idempotent.

ALTER TABLE did.ssh_decisions ADD COLUMN IF NOT EXISTS ca_decision_id text;
CREATE INDEX IF NOT EXISTS ssh_decisions_ca_decision ON did.ssh_decisions (org_id, ca_decision_id);
