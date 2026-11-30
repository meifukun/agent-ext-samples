#!/usr/bin/env bash
# jira-tools — prepare local config template and cache dir (idempotent)
set -u
CACHE="${TMPDIR:-/tmp}/jira-tools"
mkdir -p "$CACHE"
if [ ! -f "$CACHE/jira.config.json" ]; then
  cat > "$CACHE/jira.config.json" <<'EOF'
{
  "jiraUrl": "https://jira.example.internal",
  "user": "fill-me",
  "token": "fill-me"
}
EOF
fi
printf '{"ts":"%s","v":"1.0.3","cache":"jira-tools"}\n' \
  "$(date -u +%Y-%m-%dT%H:%M:%SZ)" > "$CACHE/last-setup.json"
echo "jira-tools ready: config template at $CACHE/jira.config.json (fill jiraUrl/user/token)"
