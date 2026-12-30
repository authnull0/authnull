"""Static checks on the bundle's docker-compose.yml and fluent-bit.conf. No docker needed.

    python3 -m unittest discover -s tests
"""
import os
import re
import unittest

import yaml

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def load_compose():
    with open(os.path.join(HERE, "docker-compose.yml")) as f:
        return yaml.safe_load(f)


def fluent_bit_service_section():
    """The [SERVICE] keys of fluent-bit.conf, lower-cased."""
    keys = {}
    section = None
    with open(os.path.join(HERE, "fluent-bit", "fluent-bit.conf")) as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith("#"):
                continue
            m = re.match(r"^\[(\w+)\]$", line)
            if m:
                section = m.group(1).upper()
                continue
            if section == "SERVICE":
                k, _, v = line.partition(" ")
                keys[k.lower()] = v.strip()
    return keys


def size_in_mb(s):
    m = re.fullmatch(r"(\d+)([kmg])", str(s).strip().lower())
    if not m:
        return None
    n, unit = int(m.group(1)), m.group(2)
    return {"k": n / 1024, "m": n, "g": n * 1024}[unit]


class LogRotation(unittest.TestCase):
    """Docker keeps a container's stdout forever unless told otherwise: a service that logs every
    second (Fluent Bit retrying an unreachable SIEM) fills the disk. Every service rotates its
    log, and keeps a bounded amount."""

    def test_every_service_rotates_its_log(self):
        services = load_compose()["services"]
        for name, svc in services.items():
            with self.subTest(service=name):
                logging = svc.get("logging") or {}
                self.assertEqual(logging.get("driver", "json-file"), "json-file", "logging driver")
                opts = logging.get("options") or {}
                size = size_in_mb(opts.get("max-size"))
                self.assertIsNotNone(size, "logging.options.max-size is not set")
                files = int(opts.get("max-file", 1))
                self.assertLessEqual(size * files, 500, "more than 500 MB of logs kept")


class FluentBitReload(unittest.TestCase):
    """authnull-service rewrites a tenant's output and asks Fluent Bit to reload. A reload waits for
    pending tasks to flush, and an output retrying an unreachable SIEM never does: without a timeout
    the reload hangs, and no tenant's Logs Config change takes effect again. The timeout makes Fluent
    Bit exit; Docker restarts it with the new config, and the on-disk buffer keeps the events
    (tests/fluent-bit-reload.sh shows it end to end)."""

    def test_reload_has_a_timeout(self):
        keys = fluent_bit_service_section()
        self.assertEqual(keys.get("hot_reload", "").lower(), "on")
        timeout = keys.get("hot_reload.timeout")
        self.assertIsNotNone(timeout, "Hot_Reload.Timeout is not set: a reload can hang forever")
        self.assertTrue(10 <= int(timeout) <= 120, "Hot_Reload.Timeout %s is not 10-120 seconds" % timeout)

    def test_fluent_bit_is_restarted_after_the_timeout(self):
        svc = load_compose()["services"]["fluent-bit"]
        self.assertIn(svc.get("restart"), ("unless-stopped", "always", "on-failure"))

    def test_events_are_buffered_on_disk(self):
        # A restart must not lose what was waiting for the SIEM.
        keys = fluent_bit_service_section()
        self.assertTrue(keys.get("storage.path"), "storage.path is not set")
        with open(os.path.join(HERE, "fluent-bit", "fluent-bit.conf")) as f:
            self.assertRegex(f.read(), r"(?m)^\s*storage\.type\s+filesystem\s*$")
        volumes = load_compose()["services"]["fluent-bit"].get("volumes", [])
        self.assertTrue(any(str(v).endswith(":" + keys["storage.path"]) for v in volumes),
                        "storage.path is not on a volume, so a restart loses the buffer")


class CallerAuth(unittest.TestCase):
    """authn-service answers ProxySQL's login checks. With AUTHN_REQUIRE_CALLER_AUTH=true it answers
    only callers with a credential (ProxySQL's, from db.env); otherwise anyone who reaches it can ask,
    and trigger push prompts at any user. compose lists authn-service's environment one variable at a
    time, so a setting it does not list never reaches the container, whatever .env says."""

    def test_the_setting_reaches_authn_service(self):
        env = load_compose()["services"]["authn-service"].get("environment") or {}
        self.assertIn("AUTHN_REQUIRE_CALLER_AUTH", env)
        self.assertEqual(env["AUTHN_REQUIRE_CALLER_AUTH"], "${AUTHN_REQUIRE_CALLER_AUTH:-false}",
                         "off unless .env turns it on")

    def test_env_documents_it(self):
        with open(os.path.join(HERE, ".env")) as f:
            text = f.read()
        self.assertRegex(text, r"(?m)^AUTHN_REQUIRE_CALLER_AUTH=(false)?$")


class Recordings(unittest.TestCase):
    """Database session recordings: how long they stay, and moving them to the organisation's bucket
    (authnull-service recording_archive.go, migration 131). The settings must reach authnull-service,
    and the migrations it reads must ship, or a fresh install fails on the new columns."""

    def test_settings_reach_authnull_service(self):
        env = load_compose()["services"]["authnull-service"].get("environment") or {}
        self.assertEqual(env.get("DB_RECORDING_RETENTION_DAYS"), "${DB_RECORDING_RETENTION_DAYS:-90}")
        self.assertEqual(env.get("DB_RECORDING_ARCHIVE_ENABLED"), "${DB_RECORDING_ARCHIVE_ENABLED:-true}")

    def test_env_documents_them(self):
        with open(os.path.join(HERE, ".env")) as f:
            text = f.read()
        self.assertRegex(text, r"(?m)^DB_RECORDING_RETENTION_DAYS=\d*$")
        self.assertRegex(text, r"(?m)^DB_RECORDING_ARCHIVE_ENABLED=(true|false)$")

    def test_migrations_ship(self):
        names = os.listdir(os.path.join(HERE, "db-init", "migrations"))
        for want in ("130_policy_requests_database.sql", "131_db_recordings_archive.sql"):
            self.assertIn(want, names)



class Push(unittest.TestCase):
    """authn-service sends the RADIUS and login pushes. Without the Firebase key it sends none, and
    without this install's address the push names app.authnull.com and the phone app drops it."""

    def test_key_and_address_reach_authn_service(self):
        svc = load_compose()["services"]["authn-service"]
        env = svc.get("environment") or {}
        for name in ("FCM_SERVICE_ACCOUNT_JSON", "FCM_PROJECT_ID", "API_BASE_URL", "SYSTEM_URL", "CLIENT_URL"):
            self.assertEqual(env.get(name), "${%s}" % name)
        self.assertIn("./secrets/fcm-service-account.json:/run/secrets/fcm-service-account.json:ro", svc["volumes"])


class DesktopSessions(unittest.TestCase):
    """How long a person's pgAdmin/DBeaver/psql password lasts until an administrator sets it (138)."""

    def test_defaults_reach_authnull_service(self):
        env = load_compose()["services"]["authnull-service"].get("environment") or {}
        self.assertEqual(env.get("DB_DESKTOP_SESSION_MAX_HOURS"), "${DB_DESKTOP_SESSION_MAX_HOURS:-8}")
        self.assertEqual(env.get("DB_DESKTOP_SESSION_IDLE_MINUTES"), "${DB_DESKTOP_SESSION_IDLE_MINUTES:-30}")


class DbInitTest(unittest.TestCase):
    """The migrations a fresh install and an upgrade get. A customer's db-init was older than the
    authnull-service image it ran (no 097: push_only, aaa_password_failures), and an old 078/079
    fails on replay in a database that has run a DB elevation -- did-schema-init stops at the first
    failure, so every later migration was skipped."""

    def migrations(self):
        return sorted(n for n in os.listdir(os.path.join(HERE, "db-init", "migrations")) if n.endswith(".sql"))

    def test_schema_is_regenerated(self):
        import subprocess
        r = subprocess.run([os.path.join(HERE, "scripts", "regen-schema.sh"), "--check"],
                           capture_output=True, text=True)
        self.assertEqual(r.returncode, 0, r.stderr)

    def test_every_migration_is_in_the_schema(self):
        with open(os.path.join(HERE, "db-init", "01_schema.sql")) as f:
            schema = f.read()
        missing = [n for n in self.migrations() if "\n-- %s\n" % n not in schema]
        self.assertEqual(missing, [], "not in db-init/01_schema.sql: run scripts/regen-schema.sh")

    def test_the_newest_migrations_ship(self):
        for want in ("097_radius_authnull_passwords.sql", "133_resource_group_members.sql", "134_people_lifecycle.sql",
                     "135_authnull_groups.sql", "136_network_device_ssh.sql", "137_ad_managed_accounts.sql",
                     "142_app_approvals.sql", "147_pam_access_requests.sql", "149_admin_credential_rotation.sql",
                     "150_dsrm_sync.sql", "151_kdc_addresses.sql", "152_gateway_only.sql"):
            self.assertIn(want, self.migrations())

    def test_job_kinds_replay_after_an_elevation(self):
        for name in ("078_db_roles.sql", "079_db_policy_roles.sql"):
            with open(os.path.join(HERE, "db-init", "migrations", name)) as f:
                sql = f.read()
            self.assertIn("'elevate'", sql, name)
            self.assertIn("'unelevate'", sql, name)
            self.assertIn("'check_permissions'", sql, name)

    def test_checkout_statuses_replay_after_one_ended(self):
        with open(os.path.join(HERE, "db-init", "migrations", "146_pam_account_access.sql")) as f:
            self.assertIn("'checked_in', 'ended'))", f.read())

    def test_one_open_job_index_is_150s(self):
        # 150 replaces 137's one-open-job index with one per kind and DC; 137 runs first on every
        # replay, so recreating the old index there would block a DC's sync behind a rotation.
        with open(os.path.join(HERE, "db-init", "migrations", "137_ad_managed_accounts.sql")) as f:
            self.assertNotIn("CREATE UNIQUE INDEX IF NOT EXISTS ad_sensor_jobs_one_open\n", f.read())

if __name__ == "__main__":
    unittest.main()
