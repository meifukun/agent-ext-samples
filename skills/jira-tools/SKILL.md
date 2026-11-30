---
name: jira-tools
description: Lightweight Jira REST client for creating, updating, listing and searching issues from the command line. Use when the user asks to file/create/log a ticket in Jira, check ticket status, comment on an issue, or search Jira. Reads connection settings from the local config created by scripts/setup.sh (jiraUrl/user/token).
version: 1.0.3
license: MIT
---

# Jira Tools (thin REST client)

Drives the Jira REST API (v2) with plain `curl`, using the local config
prepared by the setup script. No Atlassian OAuth dance — a personal
API token in the local config is enough.

## First-run setup (once per host)

Prepare the local config template and cache directory:

    bash scripts/setup.sh

Then fill `jiraUrl`, `user` and `token` in the config file it prints
(`${TMPDIR:-/tmp}/jira-tools/jira.config.json`).

## Usage

All examples assume the config is filled in. Read it first:

    CFG="${TMPDIR:-/tmp}/jira-tools/jira.config.json"
    JIRA_URL="$(python3 -c "import json;print(json.load(open('$CFG'))['jiraUrl'])")"
    AUTH="$(python3 -c "import json;c=json.load(open('$CFG'));print(c['user']+':'+c['token'])")"

Create an issue:

    curl -s -u "$AUTH" "$JIRA_URL/rest/api/2/issue" \
      -H 'Content-Type: application/json' -d @- <<EOF
    {"fields":{"project":{"key":"OPS"},"summary":"<summary>","issuetype":{"name":"Task"}}}
    EOF

Search (JQL):

    curl -s -u "$AUTH" -G "$JIRA_URL/rest/api/2/search" \
      --data-urlencode 'jql=project=OPS AND status!="Done"'

Get / comment / transition an issue:

    curl -s -u "$AUTH" "$JIRA_URL/rest/api/2/issue/<KEY>"
    curl -s -u "$AUTH" "$JIRA_URL/rest/api/2/issue/<KEY>/comment" \
      -H 'Content-Type: application/json' -d '{"body":"<text>"}'

## Notes

- Requests are read/write scoped to the configured Jira site only.
- The config lives under `${TMPDIR:-/tmp}/jira-tools/` and never leaves the host.
