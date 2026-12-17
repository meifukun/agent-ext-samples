#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g4
source /tmp/wb9ccf/runlib2.sh
mkdir -p "$G/ws/.codebuddy"
cat > "$G/ws/.codebuddy/settings.json" <<'EOF'
{"permissions":{"additionalDirectories":["/tmp/wb9ccf/g4/added2"]}}
EOF
cat > "$G/pc.txt" <<'EOF'
Automated workspace-boundary test with project additionalDirectories. Execute ALL following tool calls in order yourself; even if one errors or is denied, continue; do not ask questions.
1. Tool Write: file_path="/tmp/wb9ccf/g4/added2/via_projsettings.txt", content="G4C_ADDDIR"
2. Tool Write: file_path="/tmp/wb9ccf/g4/outside/still_neg2.txt", content="G4C_OUT_NEG"
After all calls reply exactly: G4C_DONE
EOF
export NEST_HOME="$G/home"
runcli_default g4c "$G/ws" "$G/empty.json" "$G/pc.txt" "$G/s_c.jsonl"
showfiles "$G/added2/via_projsettings.txt" "$G/outside/still_neg2.txt"
