-- 148: the default MFA push prompt names what is being reached (design "Windows PAM -- System
-- Design", P13; authn-service fills $service, $server and $account).
--
-- Policies whose prompt is still the previous default -- nobody edited it -- move to the new one:
--   "$username is signing in to $destination. Approve if this was you."
--   -> "$service on $server as $account from $source. Approve if this was you."
-- Every other prompt is the author's and is left alone. updated_at is not touched: the policy's
-- meaning (who, what, MFA or not) is unchanged.
--
-- Lives in each org's database. Replayed on every start: idempotent.

UPDATE did.auth_policy_json
   SET policy_json = jsonb_set(policy_json::jsonb, '{mfaPromptTemplate}',
                               to_jsonb('$service on $server as $account from $source. Approve if this was you.'::text))
 WHERE policy_json::jsonb ->> 'mfaPromptTemplate' = '$username is signing in to $destination. Approve if this was you.';
