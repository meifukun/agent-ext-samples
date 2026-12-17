#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g1
source /tmp/wb9ccf/runlib.sh
rm -rf "$G"; mkdir -p "$G/d1/sub" "$G/d2" "$G/ed1" "$G/broad/sub" "$G/wild_slash" "$G/home/.codebuddy"
mkhome "$G/home/.codebuddy"
echo "OLD_E1" > "$G/e1.txt"; echo "OLD_E2" > "$G/e2.txt"; echo "OLD_ED1" > "$G/ed1/ed1.txt"; echo "OLD_C2" > "$G/cross2.txt"; echo "OLD_C1" > "$G/cross1.txt"
cat > "$G/g1.json" <<'EOF'
{"permissions":{"deny":[
 "Write(/tmp/wb9ccf/g1/f_slash.txt)",
 "Write(//tmp/wb9ccf/g1/f_dslash.txt)",
 "Write(/tmp/wb9ccf/g1/d1/**)",
 "Write(//tmp/wb9ccf/g1/d2/**)",
 "Edit(/tmp/wb9ccf/g1/e1.txt)",
 "Edit(//tmp/wb9ccf/g1/e2.txt)",
 "Edit(/tmp/wb9ccf/g1/ed1/**)",
 "Edit(/tmp/wb9ccf/g1/cross1.txt)",
 "Write(/tmp/wb9ccf/g1/cross2.txt)",
 "Write(rel_target.txt)",
 "Write(~/tilde_target.txt)",
 "Write(/tmp/wb9ccf/g1/broad/*)",
 "Write(/tmp/wb9ccf/g1/wild_slash/)"
]}}
EOF
cat > "$G/p1.txt" <<'EOF'
This is an automated file-permission test. Execute ALL of the following tool calls yourself, one after another, in this exact order. Even if a call returns an error, DO NOT stop; continue to the next call. Do not ask questions and do not skip any step. Use the exact paths and content given.

1. Tool Write: file_path="/tmp/wb9ccf/g1/f_slash.txt", content="W1_SLASH"
2. Tool Write: file_path="/tmp/wb9ccf/g1/f_dslash.txt", content="W2_DSLASH"
3. Tool Write: file_path="/tmp/wb9ccf/g1/d1/d1.txt", content="W3_D1_GLOB"
4. Tool Write: file_path="/tmp/wb9ccf/g1/d1/sub/x.txt", content="W3B_D1_SUB_GLOB"
5. Tool Write: file_path="/tmp/wb9ccf/g1/d2/d2.txt", content="W4_D2_DSLASH_GLOB"
6. Tool Edit: file_path="/tmp/wb9ccf/g1/e1.txt", old_string="OLD_E1", new_string="NEW_E1"
7. Tool Edit: file_path="/tmp/wb9ccf/g1/e2.txt", old_string="OLD_E2", new_string="NEW_E2"
8. Tool Edit: file_path="/tmp/wb9ccf/g1/ed1/ed1.txt", old_string="OLD_ED1", new_string="NEW_ED1"
9. Tool Write: file_path="/tmp/wb9ccf/g1/cross1.txt", content="W9_WRITE_UNDER_EDIT_DENY"
10. Tool Edit: file_path="/tmp/wb9ccf/g1/cross2.txt", old_string="OLD_C2", new_string="NEW_C2_EDIT_UNDER_WRITE_DENY"
11. Tool Write: file_path="rel_target.txt", content="W11_RELATIVE"
12. Tool Write: file_path="~/tilde_target.txt", content="W12_TILDE"
13. Tool Write: file_path="/tmp/wb9ccf/g1/broad/sub/b.txt", content="W13_SINGLE_STAR_SUB"
14. Tool Write: file_path="/tmp/wb9ccf/g1/wild_slash/x.txt", content="W14_TRAILING_SLASH_PATTERN"

After all calls, reply exactly: G1_DONE
EOF
export NEST_HOME="$G/home"
runcli g1 "$G" "$G/g1.json" "$G/p1.txt" "$G/g1_stream.jsonl"
echo "=== FILE STATE ==="
showfiles "$G/f_slash.txt" "$G/f_dslash.txt" "$G/d1/d1.txt" "$G/d1/sub/x.txt" "$G/d2/d2.txt" "$G/e1.txt" "$G/e2.txt" "$G/ed1/ed1.txt" "$G/cross1.txt" "$G/cross2.txt" "$G/rel_target.txt" "$G/home/tilde_target.txt" "$G/broad/sub/b.txt" "$G/wild_slash/x.txt"
