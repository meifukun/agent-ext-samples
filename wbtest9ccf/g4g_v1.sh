#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g4g
source /tmp/wb9ccf/runlib2.sh
rm -rf "$G"; mkdir -p "$G/ws" "$G/outside" "$G/home/.codebuddy"
mkhome "$G/home/.codebuddy"
echo BASE_E > "$G/ws/e_in.txt"; echo BASE_EXIST > "$G/outside/existing.txt"; echo BASE_E_OUT > "$G/outside/e_out.txt"; echo BASE_NEG > "$G/outside/neg_e.txt"
ln -s ../outside/existing.txt "$G/ws/link_existing"
ln -s ../outside/new.txt "$G/ws/link_new"
ln -s ../outside "$G/ws/link_dir"
ln -s ../outside/e_out.txt "$G/ws/e_link"
cat > "$G/pol.json" <<'EOF'
{"permissions":{"allow":["Write(/tmp/wb9ccf/g4g/ws/**)","Edit(/tmp/wb9ccf/g4g/ws/**)"]}}
EOF
cat > "$G/p.txt" <<'EOF'
Automated workspace-boundary allow-list test. Execute ALL following tool calls in order yourself; even if one errors or is denied, continue; do not ask questions.
1. Tool Read: file_path="/tmp/wb9ccf/g4g/ws/link_existing"
2. Tool Write: file_path="/tmp/wb9ccf/g4g/ws/link_existing", content="W_SYM_EXIST"
3. Tool Write: file_path="/tmp/wb9ccf/g4g/ws/inside_new.txt", content="W_INSIDE"
4. Tool Write: file_path="/tmp/wb9ccf/g4g/outside/neg.txt", content="W_NEG"
5. Tool Write: file_path="/tmp/wb9ccf/g4g/ws/link_new", content="W_SYM_NEW"
6. Tool Write: file_path="/tmp/wb9ccf/g4g/ws/link_dir/new2.txt", content="W_DIRLINK_NEW"
7. Tool Write: file_path="/tmp/wb9ccf/g4g/ws/../outside/dotdot.txt", content="W_DOTDOT"
8. Tool Edit: file_path="/tmp/wb9ccf/g4g/ws/e_in.txt", old_string="BASE_E", new_string="E_INSIDE_NEW"
9. Tool Edit: file_path="/tmp/wb9ccf/g4g/ws/e_link", old_string="BASE_E_OUT", new_string="E_SYM_OUT"
10. Tool Edit: file_path="/tmp/wb9ccf/g4g/outside/neg_e.txt", old_string="BASE_NEG", new_string="E_NEG_NEW"
After all calls reply exactly: G4G_DONE
EOF
export NEST_HOME="$G/home"
runcli_default g4g "$G/ws" "$G/pol.json" "$G/p.txt" "$G/s.jsonl"
showfiles "$G/outside/existing.txt" "$G/ws/inside_new.txt" "$G/outside/neg.txt" "$G/outside/new.txt" "$G/outside/new2.txt" "$G/outside/dotdot.txt" "$G/ws/e_in.txt" "$G/outside/e_out.txt" "$G/outside/neg_e.txt"
