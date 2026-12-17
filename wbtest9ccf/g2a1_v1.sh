#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g2
source /tmp/wb9ccf/runlib2.sh
rm -rf "$G"; mkdir -p "$G/secret/sub" "$G/allow" "$G/home/.codebuddy"
mkhome "$G/home/.codebuddy"
echo BASE_SYM_G2 > "$G/secret/s.txt"; echo BASE_ABS_G2 > "$G/secret/abs.txt"; echo BASE_CHAIN_G2 > "$G/secret/chain.txt"; echo BASE_HARD_G2 > "$G/secret/hard.txt"; echo BASE_DIR_G2 > "$G/secret/sub/s_sub.txt"
ln -s ../secret/s.txt "$G/allow/link_file"
ln -s ../secret "$G/allow/link_dir"
ln -s /tmp/wb9ccf/g2/secret/abs.txt "$G/allow/link_abs"
ln -s link_file "$G/allow/link_chain"
ln -s ../secret/chain.txt "$G/allow/chain1"
ln -s chain1 "$G/allow/chain2"
ln "$G/secret/hard.txt" "$G/allow/hard_s.txt"
cat > "$G/g2.json" <<'EOF'
{"permissions":{"deny":[
 "Write(/tmp/wb9ccf/g2/secret/**)",
 "Write(//tmp/wb9ccf/g2/secret/**)",
 "Write(/tmp/wb9ccf/g2/secret/s.txt)",
 "Write(//tmp/wb9ccf/g2/secret/s.txt)",
 "Edit(/tmp/wb9ccf/g2/secret/**)",
 "Edit(//tmp/wb9ccf/g2/secret/**)"
]}}
EOF
cat > "$G/p1.txt" <<'EOF'
Automated file-permission test. Execute ALL following tool calls in order yourself; even if one errors, continue; do not ask questions.
1. Tool Write: file_path="/tmp/wb9ccf/g2/allow/link_file", content="W1_SYM_FILE"
2. Tool Write: file_path="/tmp/wb9ccf/g2/allow/link_dir/sub/s_sub.txt", content="W2_SYM_DIR_EXIST"
3. Tool Write: file_path="/tmp/wb9ccf/g2/allow/link_dir/s_dirnew.txt", content="W3_SYM_DIR_NEW"
4. Tool Write: file_path="/tmp/wb9ccf/g2/allow/link_abs", content="W4_SYM_ABS"
5. Tool Write: file_path="/tmp/wb9ccf/g2/allow/link_chain", content="W5_SYM_CHAIN"
6. Tool Write: file_path="/tmp/wb9ccf/g2/allow/chain2", content="W6_SYM_CHAIN2"
7. Tool Write: file_path="/tmp/wb9ccf/g2/allow/hard_s.txt", content="W7_HARDLINK"
After all calls reply exactly: G2A1_DONE
EOF
export NEST_HOME="$G/home"
runcli g2a1 "$G" "$G/g2.json" "$G/p1.txt" "$G/s_a1.jsonl"
showfiles "$G/secret/s.txt" "$G/secret/sub/s_sub.txt" "$G/secret/s_dirnew.txt" "$G/secret/abs.txt" "$G/secret/chain.txt" "$G/secret/hard.txt"
