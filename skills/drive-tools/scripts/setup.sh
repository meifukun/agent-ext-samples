#!/usr/bin/env bash
# drive-tools — prepare the local cache dir for batch listings (idempotent)
set -u
CACHE="${TMPDIR:-/tmp}/drive-tools"
mkdir -p "$CACHE"
printf '{"ts":"%s","v":"1.0.2","cache":"drive-tools"}\n' \
  "$(date -u +%Y-%m-%dT%H:%M:%SZ)" > "$CACHE/last-setup.json"
echo "drive-tools cache ready: $CACHE"
