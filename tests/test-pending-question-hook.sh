#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for kit in codex claude; do
  hidden=".$kit"
  tmp="$(mktemp -d)"
  mkdir -p "$tmp/$hidden/hooks"
  cp "$root/starter-kit-$kit/$hidden/hooks/pre-tool-use.sh" "$tmp/$hidden/hooks/"
  if [ "$kit" = codex ]; then cp "$root/starter-kit-codex/.codex/hooks/hook-runtime.sh" "$tmp/$hidden/hooks/"; fi
  git -C "$tmp" init -q
  touch "$tmp/$hidden/.session-kit-validated"
  cat > "$tmp/$hidden/RUNTIME-STATE.md" <<'EOF'
- execution_status: waiting-for-user
- session_status: waiting-for-user
- goal_status: active
- native_goal_status: unavailable
- native_goal_id: none
- native_goal_evidence: test-only
- current_action: wait-for-owner-choice
- next_action: resume-after-user-response
- pending_request_id: tracker-mode
- required_action_status: pending
EOF
  read_result="$(cd "$tmp" && printf '%s' '{"tool_name":"exec_command","arguments":{"cmd":"git status --short --branch"}}' | bash "$tmp/$hidden/hooks/pre-tool-use.sh")"
  [[ "$read_result" == *'"additionalContext"'* && "$read_result" == *'Lecture seule autorisée'* ]] || { echo "Échec: lecture indépendante refusée par le hook $kit" >&2; exit 1; }
  edit_result="$(cd "$tmp" && printf '%s' '{"tool_name":"Edit","tool_input":{"file_path":"README.md"}}' | bash "$tmp/$hidden/hooks/pre-tool-use.sh")"
  [[ "$edit_result" == *'"permissionDecision":"deny"'* ]] || { echo "Échec: mutation autorisée pendant une décision humaine $kit" >&2; exit 1; }
  command_result="$(cd "$tmp" && printf '%s' '{"tool_name":"exec_command","arguments":{"cmd":"git status; touch forbidden"}}' | bash "$tmp/$hidden/hooks/pre-tool-use.sh")"
  [[ "$command_result" == *'"permissionDecision":"deny"'* ]] || { echo "Échec: commande composée autorisée pendant une décision humaine $kit" >&2; exit 1; }
  rm -rf "$tmp"
done
echo 'Question en attente: lecture indépendante permise, écriture retenue Codex/Claude: OK'
