-- The private-key method for service-account OAuth clients (internal/database/dbsecurity/oauth_key.go):
-- an application proves itself with a JWT signed by its private key (OAuth private_key_jwt, RFC 7523),
-- verified against the client's public key (db_service_account_clients.public_key, kind 'key').
--
-- Each assertion's jti is accepted once: it is kept here until the assertion expires (at most five
-- minutes), so a captured assertion cannot be replayed. Expired rows are pruned when one is added.

CREATE TABLE IF NOT EXISTS did.db_service_account_assertions (
    client_id   integer     NOT NULL REFERENCES did.db_service_account_clients (id) ON DELETE CASCADE,
    jti         text        NOT NULL,
    expires_at  timestamptz NOT NULL,
    PRIMARY KEY (client_id, jti)
);

CREATE INDEX IF NOT EXISTS db_service_account_assertions_expiry ON did.db_service_account_assertions (expires_at);
