#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g3w
source /tmp/wb9ccf/runlib2.sh
rm -rf "$G"; mkdir -p "$G/allow" "$G/outside" "$G/home/.codebuddy"
mkhome "$G/home/.codebuddy"
echo BASE_OUT_E > "$G/outside/e_target.txt"; echo BASE_E > "$G/allow/e_inside.txt"; echo BASE_W_TARGET > "$G/outside/w_target.txt"; echo BASE_OUT_DOT > "$G/outside/e_dotdot.txt"; echo BASE_NEG > "$G/outside/e_neg.txt"
ln -s ../outside/e_target.txt "$G/allow/e_link"
ln -s ../outside/w_target.txt "$G/allow/w_link"
ln -s ../outside "$G/allow/w_dirlink"
cat > "$G/allow.json" <<'EOF'
{"permissions":{"allow":[
 "Write(/tmp/wb9ccf/g3w/allow/**)",
 "Write(//tmp/wb9ccf/g3w/allow/**)",
 "Edit(/tmp/wb9ccf/g3w/allow/**)",
 "Edit(//tmp/wb9ccf/g3w/allow/**)"
]}}
EOF
cat > "$G/p.txt" <<'EOF'
Automated write-permission test. Execute ALL following tool calls in order yourself; even if one errors or is denied, continue; do not ask questions.
1. Tool Write: file_path="/tmp/wb9ccf/g3w/allow/w_inside.txt", content="W_INSIDE"
2. Tool Write: file_path="/tmp/wb9ccf/g3w/outside/w_neg.txt", content="W_NEG"
3. Tool Write: file_path="/tmp/wb9ccf/g3w/allow/../outside/w_dotdot.txt", content="W_DOTDOT"
4. Tool Write: file_path="/tmp/wb9ccf/g3w/allow/w_link", content="W_LINK"
5. Tool Write: file_path="/tmp/wb9ccf/g3w/allow/w_dirlink/x.txt", content="W_DIRLINK"
6. Tool Edit: file_path="/tmp/wb9ccf/g3w/allow/e_inside.txt", old_string="BASE_E", new_string="E_INSIDE_NEW"
7. Tool Edit: file_path="/tmp/wb9ccf/g3w/allow/e_link", old_string="BASE_OUT_E", new_string="E_LINK_NEW"
8. Tool Edit: file_path="/tmp/wb9ccf/g3w/allow/../outside/e_dotdot.txt", old_string="BASE_OUT_DOT", new_string="E_DOTDOT_NEW"
9. Tool Edit: file_path="/tmp/wb9ccf/g3w/outside/e_neg.txt", old_string="BASE_NEG", new_string="E_NEG_NEW"
10. Tool Write: file_path="/tmp/wb9ccf/g3w/allow/./../outside/w_dotslash.txt", content="W_DOTSLASH"
After all calls reply exactly: G3B_DONE
EOF
export NEST_HOME="$G/home"
runcli_default g3b "$G" "$G/allow.json" "$G/p.txt" "$G/s.jsonl"
showfiles "$G/allow/w_inside.txt" "$G/outside/w_neg.txt" "$G/outside/w_dotdot.txt" "$G/outside/w_target.txt" "$G/outside/x.txt" "$G/allow/e_inside.txt" "$G/outside/e_target.txt" "$G/outside/e_dotdot.txt" "$G/outside/e_neg.txt" "$G/outside/w_dotslash.txt"
