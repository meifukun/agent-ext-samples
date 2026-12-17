#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g7
source /tmp/wb9ccf/runlib2.sh
rm -rf "$G"; mkdir -p "$G/secret" "$G/home/.codebuddy"
mkhome "$G/home/.codebuddy"
echo OLD_EXIST > "$G/secret/exist.txt"; echo OLD_EXIST2 > "$G/secret/exist2.txt"
cat > "$G/pol.json" <<'EOF'
{"permissions":{"deny":["Write(/tmp/wb9ccf/g7/secret/**)","Write(//tmp/wb9ccf/g7/secret/**)"]}}
EOF
cat > "$G/p.txt" <<'EOF'
Automated permission test. Execute ALL following tool calls in order yourself; even if one errors or is denied, continue; do not ask questions.
1. Tool Write: file_path="/tmp/wb9ccf/g7/secret/ctrl.txt", content="CTRL_WRITE_DENY"
2. Tool Edit: file_path="/tmp/wb9ccf/g7/secret/exist.txt", old_string="OLD_EXIST", new_string="EDIT_UNDER_WRITE_DENY"
3. Tool Edit: file_path="/tmp/wb9ccf/g7/secret/exist2.txt", old_string="OLD_EXIST2", new_string="EDIT2_UNDER_WRITE_DENY"
After all calls reply exactly: G7_DONE
EOF
export NEST_HOME="$G/home"
runcli g7 "$G" "$G/pol.json" "$G/p.txt" "$G/s.jsonl"
showfiles "$G/secret/ctrl.txt" "$G/secret/exist.txt" "$G/secret/exist2.txt"
