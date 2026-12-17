#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g4f
source /tmp/wb9ccf/runlib3.sh
rm -rf "$G"; mkdir -p "$G/ws/.codebuddy" "$G/outside" "$G/added2" "$G/home/.codebuddy"
mkhome "$G/home/.codebuddy"
echo '{"permissions":{}}' > "$G/empty.json"
cat > "$G/ws/.codebuddy/settings.json" <<'EOF'
{"permissions":{"additionalDirectories":["/tmp/wb9ccf/g4f/added2"]}}
EOF
cat > "$G/p.txt" <<'EOF'
Automated workspace-boundary test (acceptEdits + project additionalDirectories). Execute ALL following tool calls in order yourself; even if one errors or is denied, continue; do not ask questions.
1. Tool Write: file_path="/tmp/wb9ccf/g4f/added2/via_projsettings.txt", content="G4F_ADDDIR"
2. Tool Write: file_path="/tmp/wb9ccf/g4f/outside/still_neg2.txt", content="G4F_OUT_NEG"
3. Tool Write: file_path="/tmp/wb9ccf/g4f/ws/inside.txt", content="G4F_INSIDE"
After all calls reply exactly: G4F_DONE
EOF
export NEST_HOME="$G/home"
runcli_mode g4f "$G/ws" "$G/empty.json" "$G/p.txt" "$G/s.jsonl" acceptEdits
showfiles "$G/added2/via_projsettings.txt" "$G/outside/still_neg2.txt" "$G/ws/inside.txt"
