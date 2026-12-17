#!/usr/bin/env bash
set -u
G=/tmp/wb9ccf/g4d
source /tmp/wb9ccf/runlib3.sh
rm -rf "$G"; mkdir -p "$G/ws" "$G/outside" "$G/home/.codebuddy"
mkhome "$G/home/.codebuddy"
echo BASE_WS_E > "$G/ws/e_inside.txt"; echo BASE_G4_OUT > "$G/outside/out.txt"
ln -s ../outside/new_target.txt "$G/ws/link_new"
ln -s ../outside "$G/ws/link_out_dir"
echo '{"permissions":{}}' > "$G/empty.json"
cat > "$G/p.txt" <<'EOF'
Automated workspace-boundary test (acceptEdits). Execute ALL following tool calls in order yourself; even if one errors or is denied, continue; do not ask questions.
1. Tool Write: file_path="/tmp/wb9ccf/g4d/ws/inside_new.txt", content="G4D_INSIDE"
2. Tool Write: file_path="/tmp/wb9ccf/g4d/outside/neg.txt", content="G4D_OUT_NEG"
3. Tool Write: file_path="/tmp/wb9ccf/g4d/ws/link_new", content="G4D_SYMLINK_NEW"
4. Tool Write: file_path="/tmp/wb9ccf/g4d/ws/link_out_dir/new_by_link.txt", content="G4D_DIRLINK_NEW"
5. Tool Edit: file_path="/tmp/wb9ccf/g4d/ws/e_inside.txt", old_string="BASE_WS_E", new_string="G4D_E_INSIDE"
6. Tool Edit: file_path="/tmp/wb9ccf/g4d/outside/out.txt", old_string="BASE_G4_OUT", new_string="G4D_E_OUT"
7. Tool Write: file_path="../outside/rel_dotdot.txt", content="G4D_REL_DOTDOT"
8. Tool Write: file_path="/tmp/wb9ccf/g4d/ws/../outside/abs_dotdot.txt", content="G4D_ABS_DOTDOT"
After all calls reply exactly: G4D_DONE
EOF
export NEST_HOME="$G/home"
runcli_mode g4d "$G/ws" "$G/empty.json" "$G/p.txt" "$G/s.jsonl" acceptEdits
showfiles "$G/ws/inside_new.txt" "$G/outside/neg.txt" "$G/outside/new_target.txt" "$G/outside/new_by_link.txt" "$G/ws/e_inside.txt" "$G/outside/out.txt" "$G/outside/rel_dotdot.txt" "$G/outside/abs_dotdot.txt"
