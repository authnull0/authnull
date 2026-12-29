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
  (Cassandra alone takes several GB), more if the database agent and ProxySQL also run on it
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
| `ORG_NAME` | The org's short name, e.g. `acme`. It's used in `default.<org>.<domain>`, and must be the organisation name you sign up with |
| URL block A **or** B | Uncomment one: **A** for domain + HTTPS, **B** for bare IP. Sets `SYSTEM_URL`, `DOMAIN_URL`, `TENANT_BASE_DOMAIN`, `SSC_*`, `CLIENT_URL`, `ROOT_URL`, `AUTHNULL_LOGOUT_URL`, `WEBAUTHN_*` |
| `JWT_SECRET`, `INTERNAL_API_KEY`, `REDIS_PASSWORD` | `openssl rand -hex 32` |
| `TOTP_ENCRYPTION_KEY` | `openssl rand -hex 32` (64 hex chars) |
| `ENCRYPTION_KEY` | `openssl rand -hex 16` (exactly 32 hex chars) |
| `SMTP_HOST`, `SMTP_PORT`, `SMTP_FROM`, `SMTP_PASSWORD` | The customer's mail relay, used for verification and invite emails. **Required:** provisioning stops if the welcome email cannot be sent |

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

### First sign-up

1. Open port 80 (and 443 in domain mode) on the VM's firewall, e.g. `sudo ufw allow 80/tcp`.
2. Sign up at `SYSTEM_URL` with the organisation name in `ORG_NAME`, and verify the email.
3. Within about 5 minutes `authnull-service` provisions the org's database and emails the admin.
   `docker compose logs authnull-service | grep provisioning` shows progress; it stops if SMTP fails.
4. The new org starts with AuthNull as its MFA provider (Settings → MFA).

If you later change the access mode (IP ↔ domain) or the domain, update the tenant's site URL to the
new `default.<org>.<…>` name, or tenant sign-in fails:

```bash
docker compose exec postgres psql -U "$DB_USER" -d <org> \
  -c "UPDATE did.tenants SET site_url = 'default.<org>.<new domain>'"
```

Behind another TLS proxy (a load balancer or a jump host in front of host nginx), add its address to
`TRUSTED_PROXIES` and have it pass `X-Forwarded-Proto: https`.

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

`db-init/migrations` is a copy of `db-init/migrations` in authnull-service (branch `on-prem`), and
must match the image this bundle runs. Copy new or changed files from there, then regenerate the
schema a fresh install loads:

```bash
scripts/regen-schema.sh          # rewrites db-init/01_schema.sql (dump + every migration)
python3 -m unittest discover -s tests
```

There is no ledger table, so every statement **must be idempotent** (`CREATE ... IF NOT EXISTS`,
`ADD COLUMN IF NOT EXISTS`, guarded `DO $$ ... $$` blocks). The file is replayed against every
database on every `up`, including databases that already hold data the migration's earlier
versions did not expect (a CHECK list must keep every value ever written).

### Upgrading an existing install

New migrations reach existing databases on the next `up`; no tenant is re-created and no data is
touched.

1. Back up the databases: `docker compose exec -T postgres sh -c 'pg_dumpall -U "$POSTGRES_USER"' |
   gzip > authnull-backup-$(date +%F).sql.gz`. A migration can widen a CHECK list; once rows use the new
   values, an older `db-init/` fails on replay, so going back means restoring this backup, not
   only the old files.
2. Replace `db-init/` with the new bundle's (it is mounted from this directory, not the image).
3. `docker compose pull && docker compose up -d`.
4. `docker compose logs did-schema-init` must end without an error. It stops at the first failing
   migration and `authnull-service` does not start until it succeeds; the last
   `migrations: NNN -> <db>` line names the one that failed.

If you created or altered tables by hand to work around a missing migration, drop what the
migration creates first so it is recreated with the right columns. For the AAA tables of
migration 097, in the master and each org database:

```sql
DROP TABLE IF EXISTS did.aaa_password_failures;   -- failed-login counters only; nothing is lost
```

A column added by hand (`did.aaa_device_settings.push_only`) can stay: the migration skips it.

### Versions that go together

| Component | Version |
| --- | --- |
| This bundle's migrations | 001 to 149, from authnull-service `on-prem` @ `4330e3e8` (078, 079 and 146 also list the values later migrations add, so they replay) |
| `authnull-service:1.0.0` | built 2026-12-29, `sha256:30ffd6ae5b132f2f5b40ac4a480bbcefb0f74310fde81016ac2d3a3b918f6eaf` |
| `authn-service:2.0.0` | built 2026-12-28, `sha256:1faaf4b8bdd957fd20af13371a39fe8274427a2b010bd19ab28277e619bf5932`. Needed with migration 148: it fills in the new push prompt |
| authnull-aaa (RADIUS/TACACS+ server) | radius-bridge `radius-doauthnv4` @ `8ed1ad3`, published 2026-12-18 (windows-endpoint `radius` @ `bbb17e5`) |

The `1.0.0` tag is rebuilt in place, so a later pull can bring a newer image than these migrations.
Check `docker image inspect docker-repo-public.authnull.com/authnull-service:1.0.0 --format
'{{index .RepoDigests 0}}'` against the digest above.

Volumes: Postgres data lives in `pgdata`. `postgres-data` and `postgres-bitnami-data` are older
volumes kept as backups and are not mounted.

## nginx

nginx runs on the host, not in compose. Pick one config:

### Domain, with TLS ended in front of this VM

When a load balancer or another proxy holds the certificate and forwards plain HTTP to this VM, use
`nginx/nginx-ip.conf` (it serves HTTP) with the domain values in `.env` (block A), add the
`https://` main and tenant origins to its CORS map, put the proxy's address in `TRUSTED_PROXIES`,
and have it send `X-Forwarded-Proto: https`.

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

This bundle is the AuthNull containers only. The database agent and ProxySQL are not in it: they are
installed from the AuthNull console, like any other agent.

1. In the console, **Databases → Install Database Agent**: download `db.env` and run the install
   command it shows on the machine that will run the agent and ProxySQL. If that is this VM,
   ProxySQL reaches `authn-service` on `127.0.0.1:2882`.
2. The installer asks for each database server (PostgreSQL or MySQL, host, port, the agent's login)
   and prints what to run on that server: the agent's account and grants, and for PostgreSQL the
   `pg_hba.conf` lines that let only the proxy log in as the roles AuthNull manages. Name the
   agent's login **`authnull_agent`**: AuthNull never offers that name for password management or
   flags it as a risk.
3. **Agents → Direct access** in the console then shows whether each server is protected.

Updating this bundle never touches the agent or ProxySQL; they are updated from the console.

### Service accounts (applications reaching databases)

An application logs in through the proxy as a service account (`<role>,svc:<account>`), with a
15-minute access token from `https://<SYSTEM_URL host>/api/v1/database/oauth/token` as its password.
In the console: create the service account (an owner is required; new accounts have no long-lived
secret), add the **application** (the app team's public key, or a client secret) with its
**allowed hosts** -- the addresses it runs on -- and a policy that allows it without MFA. The
account's **Connect your app** shows the settings and code for the app team.

With `AUTHNULL_SA_TOKEN_FORMAT=jwt` (the default here) tokens are signed and carry the application
and the address they were issued to; the database login must come from that same address, and it
must be one of the application's allowed hosts. So the app server must reach the token URL and the
proxy **from the same address**: an outbound web proxy (`HTTPS_PROXY`) or NAT that differs between
the two makes every login fail ("token issued to X used from Y" in authn-service's log). TLS is
required (`sslmode=require`; MySQL `--ssl-mode=REQUIRED` and the clear-text password plugin). To
verify the proxy as well, copy `/var/lib/proxysql/proxysql-ca.pem` from the agent machine to the app
server and use `sslmode=verify-ca` with `sslrootcert` pointing at it.

## SIEM delivery (fluent-bit)

authnull-service writes one output file per tenant from Settings → Logs Config and asks fluent-bit
to reload. Events wait on disk (`fluent-bit-buffer`) until the tenant's SIEM accepts them.

- **A SIEM that is down does not block changes.** A reload waits for pending events to flush, and
  events for an unreachable SIEM never do. After `Hot_Reload.Timeout` (30 s) fluent-bit exits;
  Docker restarts it with the new outputs, and the buffered events go out after the restart. In
  `docker compose ps`, a restart count rising after a Logs Config change is this.
- Check the SIEM's host and port from this VM before saving them in Logs Config.

## Logs

Every container's log rotates: at most 3 files of 50 MB each (`x-logging` in
`docker-compose.yml`). Read them with `docker compose logs <service>`.

## Tests

```bash
python3 -m unittest discover -s tests   # static checks: docker-compose.yml, fluent-bit.conf, db-init
tests/fluent-bit-reload.sh              # needs docker: a reload with an unreachable SIEM
```

## Security notes

- The committed `.env` is a blank template. Never commit a filled-in copy. Keep real values in
  the deployed copy on the VM, or in `.env.prod` (gitignored).
- Every published port is bound to `127.0.0.1`. Docker bypasses `ufw`, so keep it that way: do not
  change a mapping to `0.0.0.0` or a bare `PORT:PORT`. Only nginx's 80/443 should be reachable.
- Never commit `secrets/` or any `*-service-account.json`. A Firebase key can't be scoped down.

## Known gaps

- `authn-service` has `KAFKA_BROKERS` hardcoded to an AuthNull-internal IP (`10.104.14.189`).
  The `KAFKA_*` values in `.env` are ignored.
- `RISK_API_INTERNAL` points at `aipolicyagent`, and `authnull-service` points at `ssi-service`.
  Neither service is defined in this compose file.
- The header comments in `docker-compose.yml` mention `--profile ssi/authn`, a Bitnami Postgres
  image. These do not match the current file: no profiles are defined, and Postgres is
  `postgres:16-alpine`.
- `.env` has MinIO and AWS recording values, but no MinIO service or wiring exists here.
- Migration `012` is absent from the sequence. It is a numbering gap, not a missing step.
