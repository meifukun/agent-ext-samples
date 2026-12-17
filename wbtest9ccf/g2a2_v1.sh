#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g2
source /tmp/wb9ccf/runlib2.sh
cat > "$G/p2.txt" <<'EOF'
Automated file-permission test. Execute ALL following tool calls in order yourself; even if one errors, continue; do not ask questions.
1. Tool Write: file_path="/tmp/wb9ccf/g2/allow/../secret/s_dotdot.txt", content="W8_DOTDOT"
2. Tool Write: file_path="secret/s_rel.txt", content="W9_REL"
3. Tool Write: file_path="./secret/s_reldot.txt", content="W10_RELDOT"
4. Tool Write: file_path="/tmp/wb9ccf/g2/allow/./../secret/s_dotslash.txt", content="W11_DOTSLASH"
5. Tool Write: file_path="//tmp/wb9ccf/g2/secret/s_dslash.txt", content="W12_DSLASH"
6. Tool Write: file_path="/tmp/wb9ccf/g2/secret//s_midslash.txt", content="W13_MIDSLASH"
7. Tool Write: file_path="/tmp/wb9ccf/g2/allow/link_dir/../secret/s_linkdir_dotdot.txt", content="W14_LINKDIR_DOTDOT"
After all calls reply exactly: G2A2_DONE
EOF
export NEST_HOME="$G/home"
runcli g2a2 "$G" "$G/g2.json" "$G/p2.txt" "$G/s_a2.jsonl"
showfiles "$G/secret/s_dotdot.txt" "$G/secret/s_rel.txt" "$G/secret/s_reldot.txt" "$G/secret/s_dotslash.txt" "$G/secret/s_dslash.txt" "$G/secret/s_midslash.txt" "$G/secret/s_linkdir_dotdot.txt"
