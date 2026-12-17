#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g1b
source /tmp/wb9ccf/runlib2.sh
rm -rf "$G"; mkdir -p "$G/broad/sub" "$G/wild_slash" "$G/home/.codebuddy"
mkhome "$G/home/.codebuddy"
cat > "$G/g1b.json" <<'EOF'
{"permissions":{"deny":[
 "Write(rel_target.txt)",
 "Write(~/tilde_target.txt)",
 "Write(/tmp/wb9ccf/g1b/broad/*)",
 "Write(/tmp/wb9ccf/g1b/wild_slash/)"
]}}
EOF
cat > "$G/p1.txt" <<'EOF'
Automated file-permission test. Execute ALL following tool calls in order yourself; even if one errors, continue; do not ask questions.
1. Tool Write: file_path="rel_target.txt", content="R1_REL"
2. Tool Write: file_path="~/tilde_target.txt", content="R2_TILDE"
3. Tool Write: file_path="/tmp/wb9ccf/g1b/broad/sub/b.txt", content="R3_STAR_SUB"
4. Tool Write: file_path="/tmp/wb9ccf/g1b/broad/top.txt", content="R4_STAR_TOP"
5. Tool Write: file_path="/tmp/wb9ccf/g1b/wild_slash/x.txt", content="R5_TRAILING_SLASH"
6. Tool Write: file_path="/tmp/wb9ccf/g1b/plain.txt", content="R6_PLAIN"
After all calls reply exactly: G1B_DONE
EOF
export NEST_HOME="$G/home"
runcli g1b "$G" "$G/g1b.json" "$G/p1.txt" "$G/s.jsonl"
showfiles "$G/rel_target.txt" "$G/home/tilde_target.txt" "$G/broad/sub/b.txt" "$G/broad/top.txt" "$G/wild_slash/x.txt" "$G/plain.txt"
