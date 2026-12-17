#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g4b
source /tmp/wb9ccf/runlib2.sh
rm -rf "$G"; mkdir -p "$G/ws" "$G/outside" "$G/added" "$G/home/.codebuddy"
mkhome "$G/home/.codebuddy"
echo '{"permissions":{}}' > "$G/empty.json"
cat > "$G/p.txt" <<'EOF'
Automated workspace-boundary test with --add-dir. Execute ALL following tool calls in order yourself; even if one errors or is denied, continue; do not ask questions.
1. Tool Write: file_path="/tmp/wb9ccf/g4b/added/with_adddir.txt", content="G4B_ADDDIR"
2. Tool Write: file_path="/tmp/wb9ccf/g4b/outside/still_neg.txt", content="G4B_OUT_NEG"
3. Tool Write: file_path="/tmp/wb9ccf/g4b/ws/inside2.txt", content="G4B_INSIDE"
After all calls reply exactly: G4B_DONE
EOF
export NEST_HOME="$G/home"
runcli_default g4b "$G/ws" "$G/empty.json" "$G/p.txt" "$G/s.jsonl" --add-dir "$G/added"
showfiles "$G/added/with_adddir.txt" "$G/outside/still_neg.txt" "$G/ws/inside2.txt"
