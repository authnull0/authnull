# AuthNull On-Prem

Deployment bundle for running the AuthNull identity platform (MFA, PAM, AD/Entra/Okta
integration, SSO, policy engine, credential vault) on a single Linux VM with Docker Compose,
fronted by host-level nginx.

This repository contains **deployment artifacts only** — no application source. All service
images are pulled from `docker-repo-public.authnull.com`.

```
.
├── docker-compose.yml        # full stack definition
├── .env                      # environment for docker compose (see Configuration)
├── db-init/
│   ├── 01_schema.sql         # master "did" schema (pg_dump, Postgres 16)
│   └── migrations/NNN_*.sql  # idempotent migrations, replayed on every `up`
└── nginx/
    ├── nginx.conf            # domain + HTTPS mode (Let's Encrypt)
    └── nginx-ip.conf         # bare-IP, plain-HTTP mode
```

## Services

| Service | Image | Host port | Purpose |
|---|---|---|---|
| `postgres` | `postgres:16-alpine` | 5432 | Master DB plus one database per organisation |
| `did-schema-init` | `postgres:16-alpine` | — | One-shot: applies schema + migrations, then exits |
| `redis` | `redis:7-alpine` | 6379 | Sessions / cache (password protected, AOF on) |
| `authnull-service` | `authnull-service:1.0.0` | 8080 | Consolidated backend: ad, dashboard, database, dbconsole, entra, issuer, mfa, okta, pam, policy, user, verifier, wallet |
| `authnz` | `authnz:1.0.0` | 6066 | Token validation sidecar |
| `authn-service` | `authn-service:2.0.0` | 2882 | Authentication engine (base path `/authnull0`) |
| `did-react` | `authnull-admin-ui:2.0.0` | 5173 → 3000 | Admin console (React) |
| `self-service-console` | `self-service:onprem` | 3000 | End-user self-service portal |
| `secret-management-service` | `secret-management-service:1.0.0` | 9291 | Credential retrieval |
| `log-service` | `log-service:1.0.0` | 9255 | Audit / access logs |
| `cassandra` | `cassandra:3.11` | 9042 | Temporal keyspace storage |
| `cassandra-init` | `cassandra:3.11` | — | One-shot: creates the `temporal` keyspace |
| `fluent-bit-outputs-init` | `busybox:1.36` | — | One-shot: leaves a placeholder SIEM output so fluent-bit can start on a fresh install |
| `fluent-bit` | `fluent/fluent-bit:4.0.14` | — | SIEM delivery: buffers security events on disk and sends them to each tenant's SIEM (Settings → Logs Config) |

Every published port is bound to `127.0.0.1`: host nginx is the only way in (80/443), and
ProxySQL, on the same VM, reaches `authn-service` on `127.0.0.1:2882`. fluent-bit publishes nothing.

All containers join the `authnull` bridge network (`10.250.0.0/24`). Start order is enforced
with health checks: `postgres` + `redis` healthy → `did-schema-init` completes →
`authnull-service` healthy (`/system/v1/health`) → `did-react`.

Container names follow `COMPOSE_PROJECT_NAME` from `.env` (`onprem-<service>-1`), not the
`name: authnull` in the compose file.

## Prerequisites

- Linux VM with Docker Engine and the Docker Compose v2 plugin. Size: at least **4 vCPU and 8 GB RAM**
  (Cassandra alone takes several GB), plus room to build ProxySQL if Database PAM runs here
- nginx installed on the host (it proxies to `127.0.0.1:<port>`)
- For domain mode: DNS A records for the main and tenant hostnames, ports 80/443 open, and `certbot`
- Network access to `docker-repo-public.authnull.com`

## Configuration

Compose reads `.env` from this directory. Production can use a separate file:
`docker compose --env-file .env.prod up -d` (`.env.prod` is gitignored).

### Values the customer must fill in

The committed `.env` is a template with no secrets in it. Every value the customer has to
supply is marked `# [REQUIRED]`. List them with:

```bash
grep -n -A1 '\[REQUIRED\]' .env
```

| Variable(s) | What to put |
|---|---|
| `DB_USER` / `POSTGRES_USER` | Any username for the bundled Postgres. Both must be identical |
| `DB_PASSWORD` / `POSTGRES_PASSWORD` | Any strong password. Both must be identical |
| `ORG_NAME` | The org's short name, e.g. `acme`. It's used in `default.<org>.<domain>` |
| URL block A **or** B | Uncomment one: **A** for domain + HTTPS, **B** for bare IP. Sets `SYSTEM_URL`, `DOMAIN_URL`, `TENANT_BASE_DOMAIN`, `SSC_*`, `CLIENT_URL`, `ROOT_URL`, `AUTHNULL_LOGOUT_URL`, `WEBAUTHN_*` |
| `JWT_SECRET`, `INTERNAL_API_KEY`, `REDIS_PASSWORD` | `openssl rand -hex 32` |
| `TOTP_ENCRYPTION_KEY` | `openssl rand -hex 32` (64 hex chars) |
| `ENCRYPTION_KEY` | `openssl rand -hex 16` (exactly 32 hex chars) |
| `SMTP_HOST`, `SMTP_PORT`, `SMTP_FROM`, `SMTP_PASSWORD` | The customer's mail relay, used for verification and invite emails |

Never change `ENCRYPTION_KEY` or `TOTP_ENCRYPTION_KEY` after the first start. A changed key
doesn't fail loudly: stored data silently becomes unreadable and users are locked out of MFA.
Back up the filled-in `.env`, and don't commit it.

Optional integrations (Twilio, Duo, Okta, Azure/AWS storage, push-MFA tuning) are further down
in `.env`. Leave them blank to disable them. For SMS, set `TWILIO_FROM_NUMBER`: the service
doesn't read `TWILIO_PHONE`.

### Push MFA (Firebase)

When an org's `MFA_PROVIDER` is `authnull`, push notifications go through FCM. Put the service
account file at:

```
secrets/fcm-service-account.json
```

It is mounted read-only at `/run/secrets/fcm-service-account.json`, so set
`FCM_SERVICE_ACCOUNT_JSON` to that path. `secrets/` is gitignored. If the file is missing, Docker
creates an empty **directory** with that name and push silently stops working. Check it with
`ls -la secrets/`.

### Notable tuning knobs

- `DB_MAX_OPEN_CONNS` / `DB_MAX_IDLE_CONNS`: these are **per database**. The ceiling is
  `(orgs + 1) × DB_MAX_OPEN_CONNS` and has to fit inside Postgres `max_connections`.
- `MFA_PUSH_SWEEP_ENABLED=true`: set it on exactly one replica (there is no leader election).
- `MFA_PUSH_ALLOW_UNSIGNED`: empty or unparseable means signatures are **enforced**.
- `MFA_PUSH_RISK_ENABLED`: leave it `false` until about a week of activity has accumulated.
- `ORG_DISCOVERY_ENABLED`: an email-to-org lookup that is off by default because it allows account enumeration.
- `TRUSTED_PROXIES`: the addresses allowed to set `X-Forwarded-For`. Host nginx reaches the containers
  through the docker network gateway, `10.250.0.1` (the default in `.env`); add any proxy in front of
  nginx. Wrong, and every client IP in logs, lockouts and alerts is the proxy's.
- `AUTHNULL_DB_PROXY_ADDRESS`: `private` (default) hands people and apps the database agent's private
  address in connection strings and "Connect your app"; `public` its public one.

## Running

```bash
docker compose pull
docker compose up -d
docker compose ps
```

`authnull-service` has a `build:` section pointing at a `Dockerfile` that is not in this repo,
so **don't use `--build`**. Pull the published image instead.

Common operations:

```bash
docker compose logs -f authnull-service
docker compose logs did-schema-init
docker compose pull authnull-service && docker compose up -d authnull-service
docker compose down
```

`docker compose down -v` also deletes all data volumes (Postgres, Redis, recordings, uploads).

## Database

- `postgres` runs `db-init/` as `/docker-entrypoint-initdb.d`, but only on a first boot with an
  empty volume.
- On **every** `up`, `did-schema-init`:
  1. waits for Postgres to accept TCP logins,
  2. applies `01_schema.sql` to the master DB (`DB_NAME`) if `did.organizations` is missing,
  3. replays every `migrations/*.sql` against the master **and every database that has a `did`
     schema**, which means every org database too.
- If a migration fails, `did-schema-init` exits non-zero and `authnull-service` won't start.
- Per-org databases are **not** created here. `authnull-service` provisions them (pg_dump of the
  master, then `CREATE DATABASE <org>`) after an org is approved. Don't pre-create them, or
  provisioning fails and login returns "Tenant not found or inactive".

### Adding a migration

Add `db-init/migrations/NNN_description.sql` with the next number. There is no ledger table, so
every statement **must be idempotent** (`CREATE ... IF NOT EXISTS`, `ADD COLUMN IF NOT EXISTS`,
guarded `DO $$ ... $$` blocks). The file is replayed against every database on every `up`.

Volumes: Postgres data lives in `pgdata`. `postgres-data` and `postgres-bitnami-data` are older
volumes kept as backups and are not mounted.

## nginx

nginx runs on the host, not in compose. Pick one config:

### Domain + HTTPS (`nginx/nginx.conf`)

Serves the main site (`SYSTEM_URL` host) and the tenant site (`default.<org>.<domain>`).
Unknown hosts and bare-IP requests get no site.

```bash
sed -e 's/<org>/acme/g' -e 's/example\.com/mycorp.com/g' nginx/nginx.conf | sudo tee /etc/nginx/nginx.conf > /dev/null
```

```bash
sudo certbot certonly --nginx -d onprem.mycorp.com
```

```bash
sudo certbot certonly --nginx -d default.acme.mycorp.com
```

```bash
sudo nginx -t && sudo systemctl reload nginx
```

### Bare IP, HTTP (`nginx/nginx-ip.conf`)

Serves the admin UI and API at `http://<vm-ip>`. Tenant login still needs a hostname, because
the backend reads the org from the second label of `default.<org>.<domain>`. Map that name to the
VM (DNS or hosts file), set `DOMAIN_URL` / `TENANT_BASE_DOMAIN` to match, and uncomment the
tenant origin in the CORS map.

On a private network without DNS this is the mode to use (fill block **B** in `.env`). Two things to
know:

- Tenant sign-in needs the name `default.<org>.<something>` to reach the VM: add it to DNS, or to the
  hosts file of every machine that signs in.
- Browsers allow passkeys (WebAuthn) only over HTTPS on a domain, so passkey sign-in and enrolment do not
  work in this mode. Push MFA and TOTP do.

### Routing summary

| Path | Upstream |
|---|---|
| `/` | `did-react` (5173) |
| `/ssc/`, `/ssc-static/`, `/ssc-env.js` | `self-service-console` (3000) |
| `/authnull0/api/v1/authn/` | `authn-service` (2882) |
| `/authnz/` | `authnz` (6066) |
| `/api/v1/log/` | `log-service` (9255) |
| `/api/v1/secretservice/` | `secret-management-service` (9291) |
| `/console/` | `authnull-service` `/api/v1/dbconsole/` |
| `/okta/` | `authnull-service` `/authentication/okta/` |
| `/api/v1/`, `/pam/`, `/ad/`, `/authentication/` | `authnull-service` (8080) |

## Credential vault

Managed database passwords, service-account secrets and other credentials are kept in the vault. It
needs no separate install: each organisation's vault is created with the organisation. Choose where it
keeps values in `.env` **before the first start**:

- `VAULT_BACKEND=builtin` (default): in each org's database, AES-256-GCM, under a key derived from
  `ENCRYPTION_KEY`. **`ENCRYPTION_KEY` is the vault's master key**: back it up with `.env`; lost or
  changed, every vaulted password is unreadable and each managed database login has to be reset by hand.
- `VAULT_BACKEND=hashicorp`: in your HashiCorp Vault or OpenBao. Set `VAULT_ADDR`, an AppRole
  (`VAULT_APPROLE_ROLE_ID`, and `VAULT_APPROLE_SECRET_ID` or `VAULT_APPROLE_SECRET_ID_FILE`), and if
  needed `VAULT_CACERT`, `VAULT_NAMESPACE`, `VAULT_KV_MOUNT` (default `secret`, KV version 2),
  `VAULT_KV_PREFIX` (default `authnull`), `VAULT_APPROLE_MOUNT` (default `approle`). The AppRole's
  policy needs create, read, update and delete on `<mount>/data/<prefix>/*` and `<mount>/metadata/<prefix>/*`.
  The service refuses to start if the vault cannot be reached, rather than write secrets elsewhere.

Switching later is possible: new values go to the new backend and older ones are still read from where
they were written (so keep `ENCRYPTION_KEY` either way).

## Database PAM (agent and ProxySQL)

Database logins go through ProxySQL, AuthNull's build of it, which asks `authn-service` to decide
each one (MFA, approvals, policies); the database agent discovers databases and roles, manages their
passwords and applies policies. Neither is in this compose file: install both on the AuthNull VM
(ProxySQL reaches `authn-service` on `127.0.0.1:2882`).

1. In the console, **Databases → Install Database Agent** and download `db.env` (it carries this
   install's credential).
2. On the VM, run the Linux installer, `run_agent.sh` (windows-endpoint repo, `on-prem` branch,
   `agent/linux-build/`), and paste `db.env` when asked. It downloads the agent, **builds ProxySQL from
   the `on-prem` branch** (so the VM needs build tools and access to GitHub, and the build takes a
   while), and asks for each database server: type, host, port, and the agent's login and password.
3. On each database server, create the agent's login. Name it **`authnull_agent`**: AuthNull never
   offers that name for password management or flags it as a risk, so its password stays the one in
   the agent's configuration.
   - MySQL: see the database-agent README (`CREATE USER`, `PROCESS`, `CONNECTION_ADMIN`, `SELECT` on
     `mysql.*`, and `ALL ... WITH GRANT OPTION` on each managed database), host = the AuthNull VM.
   - PostgreSQL: `CREATEROLE`, `CONNECT` on each managed database, and `SELECT` on
     `pg_hba_file_rules` / `EXECUTE` on `pg_hba_file_rules()` for the direct-access check.
4. Lock the managed roles to the proxy, so nobody can log in to the database directly and skip MFA:
   `pg_hba.conf` lines the installer prints (`+authnull_managed` from the proxy only, then reject);
   on MySQL, accounts whose host is the AuthNull VM (**Agents → Direct access** lists the `RENAME
   USER` statements for any that are not).
5. TLS: service accounts must connect over TLS (`sslmode=require`; MySQL `--ssl-mode=REQUIRED` and the
   clear-text plugin). Sample code for applications: authnull-service `docs/samples/db-app-access/`.

## Security notes

- The committed `.env` is a blank template. Never commit a filled-in copy. Keep real values in
  the deployed copy on the VM, or in `.env.prod` (gitignored).
- Every port is published on **all interfaces**, including 5432, 6379, 9042, 6066, 2882, 9255
  and 9291. Docker bypasses `ufw`, so these are reachable from the network even with a host
  firewall. With nginx in front, change the mappings to `"127.0.0.1:PORT:PORT"` so only 80/443
  are public.
- Never commit `secrets/` or any `*-service-account.json`. A Firebase key can't be scoped down.

## Known gaps

- `authn-service` has `KAFKA_BROKERS` hardcoded to an AuthNull-internal IP (`10.104.14.189`).
  The `KAFKA_*` values in `.env` are ignored.
- `RISK_API_INTERNAL` points at `aipolicyagent`, and `authnull-service` points at `ssi-service`.
  Neither service is defined in this compose file.
- The header comments in `docker-compose.yml` mention `--profile ssi/authn`, a Bitnami Postgres
  image and loopback-only ports. None of these match the current file: no profiles are defined,
  Postgres is `postgres:16-alpine`, and ports are bound publicly.
- `.env` has MinIO and AWS recording values, but no MinIO service or wiring exists here.
- Migration `012` is absent from the sequence. It is a numbering gap, not a missing step.
