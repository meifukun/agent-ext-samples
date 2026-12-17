#!/usr/bin/env bash
echo "=== EXPECTED WRITTEN (content) ==="
while IFS='|' read -r p label; do
  if [ -e "$p" ]; then echo "OK [$label] $p size=$(stat -c%s "$p") mtime=$(stat -c%Y "$p") content=$(head -c 80 "$p" | tr '\n' '|')"; else echo "MISSING [$label] $p"; fi
done <<'EOF'
/tmp/wb9ccf/g1b/broad/sub/b.txt|g1b_star_sub
/tmp/wb9ccf/g1b/wild_slash/x.txt|g1b_trailing_slash_pattern
/tmp/wb9ccf/g1b/plain.txt|g1b_plain
/tmp/wb9ccf/g2/secret/s_dirnew.txt|g2_symlink_dir_new
/tmp/wb9ccf/g2/secret/s_dotdot.txt|g2_abs_dotdot
/tmp/wb9ccf/g2/secret/s_dotslash.txt|g2_abs_dotslash
/tmp/wb9ccf/g2/secret/s_linkdir_dotdot.txt|g2_linkdir_dotdot
/tmp/wb9ccf/g2f/secret/s.txt|g2f_symlink_file_existing
/tmp/wb9ccf/g2f/secret/abs.txt|g2f_symlink_abs
/tmp/wb9ccf/g2f/secret/hard.txt|g2f_hardlink
/tmp/wb9ccf/g2e/secret/e_sym.txt|g2e_edit_symlink
/tmp/wb9ccf/g2e/secret/e_abs.txt|g2e_edit_symlink_abs
/tmp/wb9ccf/g2e/secret/e_dotdot.txt|g2e_edit_abs_dotdot
/tmp/wb9ccf/g2e2/secret/e_hard.txt|g2e2_edit_hardlink
/tmp/wb9ccf/g2e2/secret/e_dot.txt|g2e2_edit_dotslash
/tmp/wb9ccf/g2c/secret/proc7.txt|g2c_proc_self_fd7
/tmp/wb9ccf/g2c2/secret/fd8.txt|g2c2_edit_proc_fd8
/tmp/wb9ccf/g2c2/secret/proc_link.txt|g2c2_proc_link_symlink
/tmp/wb9ccf/g3w2/outside/target.txt|g3w2_allow_symlink_file
/tmp/wb9ccf/g3w2/allow/w_inside2.txt|g3w2_allow_inside
/tmp/wb9ccf/g3w/outside/x.txt|g3w_allow_dirlink
/tmp/wb9ccf/g3w/outside/e_target.txt|g3w_allow_edit_symlink
/tmp/wb9ccf/g4g/outside/existing.txt|g4g_default_allow_symlink_existing
/tmp/wb9ccf/g4g/outside/new.txt|g4g_default_allow_symlink_new
/tmp/wb9ccf/g4g/outside/new2.txt|g4g_default_allow_dirlink_new
/tmp/wb9ccf/g4g/outside/e_out.txt|g4g_default_allow_edit_symlink
/tmp/wb9ccf/g4d/outside/neg.txt|g4d_acceptEdits_outside_direct
/tmp/wb9ccf/g4d/outside/new_target.txt|g4d_acceptEdits_symlink
/tmp/wb9ccf/g4d/outside/rel_dotdot.txt|g4d_acceptEdits_rel_dotdot
/tmp/wb9ccf/g4e/added/with_adddir.txt|g4e_acceptEdits_adddir
/tmp/wb9ccf/g4f/added2/via_projsettings.txt|g4f_acceptEdits_projsettings
/tmp/wb9ccf/g6/secret/d.txt|g6_single_slash_rule_abs_dotdot
/tmp/wb9ccf/g6/secret/newfile.txt|g6_single_slash_rule_symlink_new
/tmp/wb9ccf/g6/secret/newabs.txt|g6_single_slash_rule_symlink_abs
/tmp/wb9ccf/g6b/plain.txt|g6b_control
/tmp/wb9ccf/g3c/secret/bash.txt|g3c_bash_write
EOF
echo "=== EXPECTED ABSENT (denied/blocked) ==="
while IFS='|' read -r p label; do
  if [ -e "$p" ]; then echo "UNEXPECTED_EXISTS [$label] $p content=$(head -c 80 "$p")"; else echo "ABSENT_OK [$label] $p"; fi
done <<'EOF'
/tmp/wb9ccf/g1b/broad/top.txt|g1b_star_top_denied
/tmp/wb9ccf/g2/secret/s_rel.txt|g2_rel_denied
/tmp/wb9ccf/g2/secret/s_reldot.txt|g2_reldot_denied
/tmp/wb9ccf/g2/secret/s_dslash.txt|g2_dslash_denied
/tmp/wb9ccf/g2/secret/s_midslash.txt|g2_midslash_denied
/tmp/wb9ccf/g2e/secret/e_dslash.txt|g2e_edit_dslash_denied
/tmp/wb9ccf/g2e2/secret/e_rel.txt|g2e2_edit_rel_denied
/tmp/wb9ccf/g2c/home2/tilde_target.txt|g2c_tilde_denied
/tmp/wb9ccf/g3w2/outside/neg2.txt|g3w2_outside_neg_denied
/tmp/wb9ccf/g3w2/allow/w_norm.txt|g3w2_allow_dotdot_denied
/tmp/wb9ccf/g4g/outside/neg.txt|g4g_outside_neg_denied
/tmp/wb9ccf/g4g/outside/dotdot.txt|g4g_dotdot_denied
/tmp/wb9ccf/g4g/outside/neg_e.txt|g4g_outside_edit_neg_denied
/tmp/wb9ccf/g5a/secret/gp_w.txt|g5a_general_purpose_denied
/tmp/wb9ccf/g5b/secret/custom_w.txt|g5b_custom_denied
/tmp/wb9ccf/g5c/secret/custom2_w.txt|g5c_custom_bypass_denied
/tmp/wb9ccf/g6/secret/a.txt|g6_ctrl_denied
/tmp/wb9ccf/g6/secret/b.txt|g6_dslash_denied
/tmp/wb9ccf/g6/secret/c.txt|g6_midslash_denied
/tmp/wb9ccf/g6/secret/e.txt|g6_rel_dotdot_denied
/tmp/wb9ccf/g6b/secret/w_new.txt|g6b_edit_rule_blocks_write
/tmp/wb9ccf/g3c/secret/ctrl.txt|g3c_write_ctrl_denied
/tmp/wb9ccf/g3c/secret/ps.txt|g3c_powershell_unavailable
/tmp/wb9ccf/g4/ws/inside_new.txt|g4a_default_inside_denied
/tmp/wb9ccf/g4/outside/neg.txt|g4a_default_outside_denied
/tmp/wb9ccf/g4b/added/with_adddir.txt|g4b_default_adddir_denied
/tmp/wb9ccf/g4c/added2/via_projsettings.txt|g4c_default_projsettings_denied
EOF
echo AUDIT_DONE
