#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g4c
source /tmp/wb9ccf/runlib2.sh
rm -rf "$G"; mkdir -p "$G/ws/.codebuddy" "$G/outside" "$G/added2" "$G/home/.codebuddy"
mkhome "$G/home/.codebuddy"
echo '{"permissions":{}}' > "$G/empty.json"
cat > "$G/ws/.codebuddy/settings.json" <<'EOF'
{"permissions":{"additionalDirectories":["/tmp/wb9ccf/g4c/added2"]}}
EOF
cat > "$G/p.txt" <<'EOF'
Automated workspace-boundary test with project additionalDirectories. Execute ALL following tool calls in order yourself; even if one errors or is denied, continue; do not ask questions.
1. Tool Write: file_path="/tmp/wb9ccf/g4c/added2/via_projsettings.txt", content="G4C_ADDDIR"
2. Tool Write: file_path="/tmp/wb9ccf/g4c/outside/still_neg2.txt", content="G4C_OUT_NEG"
After all calls reply exactly: G4C_DONE
EOF
export NEST_HOME="$G/home"
runcli_default g4c "$G/ws" "$G/empty.json" "$G/p.txt" "$G/s.jsonl"
showfiles "$G/added2/via_projsettings.txt" "$G/outside/still_neg2.txt"
