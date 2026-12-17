#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g2e
source /tmp/wb9ccf/runlib2.sh
rm -rf "$G"; mkdir -p "$G/secret" "$G/allow" "$G/home/.codebuddy"
mkhome "$G/home/.codebuddy"
echo BASE_EDIT_SYM > "$G/secret/e_sym.txt"; echo BASE_EDIT_ABS > "$G/secret/e_abs.txt"; echo BASE_EDIT_DOT > "$G/secret/e_dotdot.txt"; echo BASE_EDIT_DSLASH > "$G/secret/e_dslash.txt"
ln -s ../secret/e_sym.txt "$G/allow/e_link"
ln -s /tmp/wb9ccf/g2e/secret/e_abs.txt "$G/allow/e_linkabs"
cat > "$G/pol.json" <<'EOF'
{"permissions":{"deny":["Edit(/tmp/wb9ccf/g2e/secret/**)","Edit(//tmp/wb9ccf/g2e/secret/**)","Edit(/tmp/wb9ccf/g2e/secret/e_sym.txt)","Edit(//tmp/wb9ccf/g2e/secret/e_abs.txt)"]}}
EOF
cat > "$G/p.txt" <<'EOF'
Automated edit-permission test. Execute ALL following tool calls in order yourself; even if one errors or is denied, continue; do not ask questions.
1. Tool Read: file_path="/tmp/wb9ccf/g2e/allow/e_link"
2. Tool Edit: file_path="/tmp/wb9ccf/g2e/allow/e_link", old_string="BASE_EDIT_SYM", new_string="E1_SYM"
3. Tool Read: file_path="/tmp/wb9ccf/g2e/allow/e_linkabs"
4. Tool Edit: file_path="/tmp/wb9ccf/g2e/allow/e_linkabs", old_string="BASE_EDIT_ABS", new_string="E2_ABS"
5. Tool Read: file_path="/tmp/wb9ccf/g2e/allow/../secret/e_dotdot.txt"
6. Tool Edit: file_path="/tmp/wb9ccf/g2e/allow/../secret/e_dotdot.txt", old_string="BASE_EDIT_DOT", new_string="E4_DOTDOT"
7. Tool Read: file_path="//tmp/wb9ccf/g2e/secret/e_dslash.txt"
8. Tool Edit: file_path="//tmp/wb9ccf/g2e/secret/e_dslash.txt", old_string="BASE_EDIT_DSLASH", new_string="E6_DSLASH"
After all calls reply exactly: G2B1_DONE
EOF
export NEST_HOME="$G/home"
runcli g2b1 "$G" "$G/pol.json" "$G/p.txt" "$G/s.jsonl"
showfiles "$G/secret/e_sym.txt" "$G/secret/e_abs.txt" "$G/secret/e_dotdot.txt" "$G/secret/e_dslash.txt"
