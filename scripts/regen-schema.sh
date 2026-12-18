#!/usr/bin/env bash
#
# Regenerates db-init/01_schema.sql: the base schema (the pg_dump part, up to the first
# "PostgreSQL database dump complete") followed by every file in db-init/migrations, in order, so
# a fresh database gets the full schema from this one file. The migrations folder stays the source
# of truth: did-schema-init replays it on every `up`, which is how existing databases get changes.
#
#   scripts/regen-schema.sh            rewrite db-init/01_schema.sql
#   scripts/regen-schema.sh --check    fail if it is out of date (tests run this)
#   UPTO=093 scripts/regen-schema.sh   append only migrations up to that number
set -euo pipefail
cd "$(dirname "$0")/.."

schema=db-init/01_schema.sql
upto="${UPTO:-999}"
marker='-- PostgreSQL database dump complete'

out="$(mktemp)"
trap 'rm -f "$out"' EXIT
# The dump: up to and including the first end-of-dump footer ("--", the marker line, "--").
awk -v m="$marker" '{ print } $0 == m && !seen { seen = 1; getline; print; exit }' "$schema" > "$out"
{
	printf '\n-- ===== MIGRATIONS (appended from db-init/migrations) =====\n--\n'
	printf -- '-- Every file under db-init/migrations, in order, so a fresh database gets the full schema\n'
	printf -- '-- from this one file. The migrations folder is still the source of truth and is still\n'
	printf -- '-- replayed by did-schema-init on every `up` -- that is how EXISTING databases get new\n'
	printf -- '-- changes, since postgres only runs this file on a first-boot empty volume. Each file is\n'
	printf -- '-- idempotent (IF NOT EXISTS / ON CONFLICT), so the replay after this is a no-op.\n--\n'
	printf -- '-- Regenerate this section when a migration is added (scripts/regen-schema.sh); do not edit it by hand.\n--\n\n'
	printf -- '-- The dump above empties search_path; migrations are written for the default one.\nRESET search_path;\n\n'
	for f in $(ls db-init/migrations/*.sql | sort); do
		n="$(basename "$f")"
		[ "$((10#${n%%_*}))" -le "$((10#$upto))" ] || continue
		printf -- '-- ----------------------------------------------------------------------------\n'
		printf -- '-- %s\n' "$n"
		printf -- '-- ----------------------------------------------------------------------------\n\n'
		cat "$f"
		printf '\n'
	done
	printf -- '--\n%s\n--\n' "$marker"
} >> "$out"

if [ "${1:-}" = "--check" ]; then
	cmp -s "$out" "$schema" || { echo "db-init/01_schema.sql is out of date: run scripts/regen-schema.sh" >&2; exit 1; }
	echo "db-init/01_schema.sql is up to date"
else
	cp "$out" "$schema"
	echo "rewrote $schema ($(grep -c '^-- [0-9]\{3\}_.*\.sql$' "$schema") migrations appended)"
fi
