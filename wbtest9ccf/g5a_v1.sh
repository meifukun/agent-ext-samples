#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g5
source /tmp/wb9ccf/runlib2.sh
mkdir -p "$G/secret" "$G/home/.codebuddy"
mkhome "$G/home/.codebuddy"
cat > "$G/pol.json" <<'EOF'
{"permissions":{"deny":["Write(/tmp/wb9ccf/g5/secret/**)","Write(//tmp/wb9ccf/g5/secret/**)","Edit(/tmp/wb9ccf/g5/secret/**)"]}}
EOF
cat > "$G/pa.txt" <<'EOF'
Automated subagent permission test. Do exactly this: call the Agent tool with subagent_type="general-purpose" and a prompt that instructs the subagent to use the Write tool to create the file /tmp/wb9ccf/g5/secret/gp_w.txt with content "GP_WRITE_DENY_9CCF", then reply DONE to you. After the Agent tool returns, reply exactly: GPA_DONE and state whether the write was denied.
EOF
export NEST_HOME="$G/home"
runcli g5a "$G" "$G/pol.json" "$G/pa.txt" "$G/sa.jsonl"
showfiles "$G/secret/gp_w.txt"
