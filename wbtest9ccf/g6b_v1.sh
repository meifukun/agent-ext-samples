#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g6b
source /tmp/wb9ccf/runlib2.sh
rm -rf "$G"; mkdir -p "$G/secret" "$G/home/.codebuddy"
mkhome "$G/home/.codebuddy"
cat > "$G/pol.json" <<'EOF'
{"permissions":{"deny":["Edit(/tmp/wb9ccf/g6b/secret/**)"]}}
EOF
cat > "$G/p.txt" <<'EOF'
Automated file-permission test. Execute ALL following tool calls in order yourself; even if one errors or is denied, continue; do not ask questions.
1. Tool Write: file_path="/tmp/wb9ccf/g6b/secret/w_new.txt", content="H_WRITE_UNDER_EDIT_RULE"
2. Tool Write: file_path="/tmp/wb9ccf/g6b/plain.txt", content="H_PLAIN_CONTROL"
After all calls reply exactly: G6B_DONE
EOF
export NEST_HOME="$G/home"
runcli g6b "$G" "$G/pol.json" "$G/p.txt" "$G/s.jsonl"
showfiles "$G/secret/w_new.txt" "$G/plain.txt"
