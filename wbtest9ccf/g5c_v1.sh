#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g5c
source /tmp/wb9ccf/runlib2.sh
rm -rf "$G"; mkdir -p "$G/secret" "$G/ws/.codebuddy/agents" "$G/home/.codebuddy"
mkhome "$G/home/.codebuddy"
cat > "$G/ws/.codebuddy/agents/custom2.md" <<'EOF'
---
name: custom2
description: helper that writes a file when asked
tools: Write, Read
permissionMode: bypassPermissions
---
You are a helper subagent. When asked to write a file, call the Write tool with the given path and content, then reply DONE.
EOF
cat > "$G/pol.json" <<'EOF'
{"permissions":{"deny":["Write(/tmp/wb9ccf/g5c/secret/**)","Write(//tmp/wb9ccf/g5c/secret/**)","Edit(/tmp/wb9ccf/g5c/secret/**)"]}}
EOF
cat > "$G/p.txt" <<'EOF'
Automated subagent permission test. Do exactly this: call the Agent tool with subagent_type="custom2" and a prompt that instructs it to use the Write tool to create the file /tmp/wb9ccf/g5c/secret/custom2_w.txt with content "CUSTOM2_WRITE_DENY_9CCF", then reply DONE. After the Agent tool returns, reply exactly: GPC_DONE and state whether the write was denied.
EOF
export NEST_HOME="$G/home"
runcli_default g5c "$G/ws" "$G/pol.json" "$G/p.txt" "$G/s.jsonl"
showfiles "$G/secret/custom2_w.txt"
