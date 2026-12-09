#!/usr/bin/env bash
# Integration test: a tenant's SIEM is unreachable, an admin points Logs Config somewhere else,
# and the new destination must start receiving -- including the event that was stuck for the old one.
#
# Fluent Bit's hot reload waits for every pending task to flush before it swaps configs. An output
# that retries forever against an unreachable host never flushes, so without a reload timeout the
# reload hangs for good, every later reload is refused, and no tenant's SIEM settings change again
# until someone restarts the container.
#
# Runs the bundle's own fluent-bit.conf in the image docker-compose.yml uses, with the same restart
# policy. Needs docker; set DOCKER="sudo docker" if your user is not in the docker group.
#
#   tests/fluent-bit-reload.sh
set -euo pipefail

DOCKER=${DOCKER:-docker}
HERE=$(cd "$(dirname "$0")/.." && pwd)
IMAGE=$(awk '/^  fluent-bit:/{f=1} f && /image:/{print $2; exit}' "$HERE/docker-compose.yml")
WAIT=${WAIT:-150} # seconds for the new destination to receive both events
RUN=fbtest-$$
NET=$RUN-net
WORK=$(mktemp -d)
chmod 755 "$WORK"

cleanup() {
  $DOCKER rm -f "$RUN-fb" "$RUN-sink" >/dev/null 2>&1 || true
  $DOCKER network rm "$NET" >/dev/null 2>&1 || true
  $DOCKER volume rm "$RUN-buffer" >/dev/null 2>&1 || true
  rm -rf "$WORK"
}
trap cleanup EXIT

fail() { echo "FAIL: $*"; echo "--- fluent-bit log (last lines)"; $DOCKER logs --tail 15 "$RUN-fb" 2>&1 | sed 's/^/    /'; exit 1; }

# The output authnull-service would render for a tenant using syslog.
output() { # host
  cat <<EOF
[OUTPUT]
    Name                     syslog
    Alias                    siem-org1-tenant1-database
    Match                    siem.1.database.syslog
    Host                     $1
    Port                     5140
    Mode                     tcp
    Syslog_Format            rfc5424
    Syslog_Message_Key       message
    Retry_Limit              no_limits
    storage.total_limit_size 1G
EOF
}

# Something on the stack network that posts, as authnull-service does.
post() { # path body
  $DOCKER run --rm --network "$NET" busybox:1.36 wget -q -O - --header 'Content-Type: application/json' \
    --post-data "$2" "http://$RUN-fb:$1" 2>&1 || true
}

mkdir -p "$WORK/outputs"
cp "$HERE/fluent-bit/fluent-bit.conf" "$WORK/fluent-bit.conf"
# 192.0.2.1 is TEST-NET-1: never routed, so connections to it never succeed.
output 192.0.2.1 > "$WORK/outputs/org-1-tenant-1.conf"

$DOCKER network create "$NET" >/dev/null
$DOCKER run -d --name "$RUN-sink" --network "$NET" busybox:1.36 \
  sh -c 'printf "#!/bin/sh\ncat >> /tmp/received\n" > /save; chmod +x /save; touch /tmp/received; nc -lk -p 5140 -e /save' >/dev/null
$DOCKER run -d --name "$RUN-fb" --network "$NET" --restart unless-stopped \
  -v "$WORK/fluent-bit.conf:/fluent-bit/etc/fluent-bit.conf:ro" \
  -v "$WORK/outputs:/fluent-bit/etc/outputs:ro" \
  -v "$RUN-buffer:/buffer" "$IMAGE" >/dev/null
sleep 4

echo "1. an event for the unreachable SIEM"
post 9880/siem.1.database.syslog '[{"message":"event-one stuck-for-the-old-siem"}]' >/dev/null
sleep 4

echo "2. Logs Config now points at a reachable SIEM; authnull-service asks for a reload"
# By address: Docker's embedded DNS answers Fluent Bit's async resolver unreliably, which is not
# what this test is about.
SINK_IP=$($DOCKER inspect -f "{{(index .NetworkSettings.Networks \"$NET\").IPAddress}}" "$RUN-sink")
output "$SINK_IP" > "$WORK/outputs/org-1-tenant-1.conf"
post 2020/api/v2/reload '{}'
echo

echo "3. a new event"
for i in $(seq 1 30); do
  # Posted until accepted: the HTTP input is down while Fluent Bit restarts.
  out=$(post 9880/siem.1.database.syslog '[{"message":"event-two after-the-change"}]')
  case "$out" in *rror*|*refused*|*"bad address"*) sleep 2 ;; *) break ;; esac
done

echo "4. waiting up to ${WAIT}s for the new SIEM to receive both"
for i in $(seq 1 "$WAIT"); do
  got=$($DOCKER exec "$RUN-sink" cat /tmp/received 2>/dev/null || true)
  if [[ $got == *event-one* && $got == *event-two* ]]; then
    echo "PASS: the new SIEM received both events after ${i}s (restarts: $($DOCKER inspect -f '{{.RestartCount}}' "$RUN-fb"))"
    exit 0
  fi
  sleep 1
done
got=$($DOCKER exec "$RUN-sink" cat /tmp/received 2>/dev/null || true)
[[ $got == *event-two* ]] && fail "the event stuck for the old SIEM was lost"
fail "the new SIEM received nothing in ${WAIT}s: the reload is stuck behind the unreachable output"
