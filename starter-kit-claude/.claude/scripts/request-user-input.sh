#!/usr/bin/env bash
set -euo pipefail
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
if [ "${AGENTIC_NON_INTERACTIVE:-false}" = "true" ]; then
  echo "INPUT: mode non interactif, aucune question ne peut modifier le runtime." >&2
  exit 4
fi
if root="$(git rev-parse --show-toplevel 2>/dev/null)"; then config="$root/.claude"; else config="$(cd "$script_dir/.." && pwd)"; fi
mkdir -p "$config"
state="$config/RUNTIME-STATE.md"
[ "$#" -ge 6 ] || { echo "Usage: $0 <id> <question> <choice-id> <choice-label> ..." >&2; exit 2; }
request_id="$1"; question="$2"; shift 2
[ "$request_id" != "none" ] && [[ "$request_id" =~ ^[A-Za-z0-9._-]+$ ]] || { echo "Identifiant de demande invalide." >&2; exit 2; }
[ $(( $# % 2 )) -eq 0 ] || { echo "Chaque choix doit avoir un identifiant et un libellé." >&2; exit 2; }
choice_ids=()
choice_labels=()
while [ "$#" -gt 0 ]; do
  choice_id="$1"; choice_label="$2"; shift 2
  [[ "$choice_id" =~ ^[A-Za-z0-9._-]+$ ]] || { echo "Identifiant de choix invalide: $choice_id" >&2; exit 2; }
  [[ ! "$choice_label" =~ [\|\$] ]] || { echo "Libellé de choix contenant un séparateur interdit." >&2; exit 2; }
  choice_ids+=("$choice_id")
  choice_labels+=("$(printf '%s' "$choice_label" | tr '\n' ' ')" )
done
if [ ! -f "$state" ]; then
  printf '%s\n' '# État d’exécution agentique' '' '## Identité' '' '- execution_status: running' '- session_status: active' '- goal_status: active' '- goal_execution_mode: local-fallback' '- native_goal_status: unavailable' '- native_goal_id: none' '- native_goal_evidence: runtime-state-created-by-interactive-request' '- native_goal_pause_origin: unknown' '- pending_request_id: none' '- pending_request_key: none' '- pending_request_delivery_status: not-required' '- pending_request_delivery_evidence: none' '- pending_request_created_at: none' '- pending_request_choice_labels: none' '- pending_turn_id: none' '- required_action_status: none' '- current_action: bootstrap-runtime-state' '- next_action: resume-after-user-response' '- last_observable_evidence: runtime-state-created-by-interactive-request' > "$state"
fi
current_request="$(sed -n 's/^- pending_request_id:[[:space:]]*//p' "$state" | head -1)"
if [ "$current_request" != "none" ] && [ "$current_request" != "resolved" ]; then
  if [ "$current_request" = "$request_id" ]; then
    saved_question="$(sed -n 's/^- pending_request_question:[[:space:]]*//p' "$state" | head -1)"
    saved_ids="$(sed -n 's/^- pending_request_choices:[[:space:]]*//p' "$state" | head -1)"
    saved_labels="$(sed -n 's/^- pending_request_choice_labels:[[:space:]]*//p' "$state" | head -1)"
    printf 'WAITING-FOR-USER [%s]\n%s\n' "$request_id" "$saved_question"
    IFS=',' read -r -a saved_id_list <<< "$saved_ids"
    IFS='|' read -r -a saved_label_list <<< "$saved_labels"
    for index in "${!saved_id_list[@]}"; do printf '%d) %s [%s]\n' "$((index + 1))" "${saved_label_list[$index]:-${saved_id_list[$index]}}" "${saved_id_list[$index]}"; done
    printf 'Réponds avec le numéro, l identifiant ou une réponse personnalisée. La question reste en attente jusqu à sa réponse.\n'
    REQUEST_ID="$request_id" perl -0pi -e 's/^- pending_request_delivery_status:.*$/- pending_request_delivery_status: text-fallback-emitted/m; s/^- pending_request_delivery_evidence:.*$/- pending_request_delivery_evidence: stdout-replayed-$ENV{REQUEST_ID}/m' "$state"
    printf '%s\n' "INPUT-LOCK: demande existante réaffichée; aucune nouvelle demande créée."
    exit 4
  fi
  echo "INPUT: une autre demande est déjà en attente [$current_request]" >&2
  exit 3
fi
last_resolved="$(sed -n 's/^- last_resolved_request_id:[[:space:]]*//p' "$state" | head -1)"
[ "$last_resolved" != "$request_id" ] || { echo "INPUT: demande déjà résolue [$request_id]; utiliser un nouvel identifiant pour une nouvelle décision" >&2; exit 3; }
now="$(date -u '+%Y-%m-%dT%H:%M:%SZ')"
choice_ids_csv="$(IFS=,; echo "${choice_ids[*]}")"
choice_labels_csv="$(IFS='|'; echo "${choice_labels[*]}")"
safe_question="$(printf '%s' "$question" | tr '\n' ' ' | sed 's/[|]/-/g')"
REQUEST_ID="$request_id" NOW="$now" QUESTION="$safe_question" CHOICES="$choice_ids_csv" LABELS="$choice_labels_csv" perl -0pi -e 's/^- execution_status:.*$/- execution_status: waiting-for-user/m; s/^- session_status:.*$/- session_status: waiting-for-user/m; s/^- pending_request_id:.*$/- pending_request_id: $ENV{REQUEST_ID}/m; s/^- pending_request_key:.*$/- pending_request_key: $ENV{REQUEST_ID}/m; s/^- pending_request_delivery_status:.*$/- pending_request_delivery_status: persisted-awaiting-delivery/m; s/^- pending_request_delivery_evidence:.*$/- pending_request_delivery_evidence: persisted-before-display-$ENV{REQUEST_ID}/m; s/^- pending_request_created_at:.*$/- pending_request_created_at: $ENV{NOW}/m; s/^- pending_request_choice_labels:.*$/- pending_request_choice_labels: $ENV{LABELS}/m; s/^- pending_turn_id:.*$/- pending_turn_id: user-response-required/m; s/^- required_action_status:.*$/- required_action_status: pending/m; s/^- current_action:.*$/- current_action: waiting-for-user/m; s/^- next_action:.*$/- next_action: resume-after-user-response/m; s/^- last_observable_evidence:.*$/- last_observable_evidence: $ENV{NOW} | questionnaire-persisted-$ENV{REQUEST_ID}/m; s/^- pending_request_question:.*$/- pending_request_question: $ENV{QUESTION}/m; s/^- pending_request_choices:.*$/- pending_request_choices: $ENV{CHOICES}/m' "$state"
for key in pending_request_key pending_request_delivery_status pending_request_delivery_evidence pending_request_created_at pending_request_choice_labels pending_request_question pending_request_choices; do
  grep -q "^- $key:" "$state" || case "$key" in
    pending_request_key) printf '%s\n' "- $key: $request_id" >> "$state" ;;
    pending_request_delivery_status) printf '%s\n' "- $key: text-fallback-emitted" >> "$state" ;;
    pending_request_delivery_evidence) printf '%s\n' "- $key: stdout-rendered-$request_id" >> "$state" ;;
    pending_request_created_at) printf '%s\n' "- $key: $now" >> "$state" ;;
    pending_request_choice_labels) printf '%s\n' "- $key: $choice_labels_csv" >> "$state" ;;
    pending_request_question) printf '%s\n' "- $key: $safe_question" >> "$state" ;;
    pending_request_choices) printf '%s\n' "- $key: $choice_ids_csv" >> "$state" ;;
  esac
done
printf 'WAITING-FOR-USER [%s]\n%s\n' "$request_id" "$safe_question"
for index in "${!choice_ids[@]}"; do printf '%d) %s [%s]\n' "$((index + 1))" "${choice_labels[$index]}" "${choice_ids[$index]}"; done
printf 'Réponds avec le numéro, l identifiant ou une réponse personnalisée. La question reste en attente jusqu à sa réponse.\n'
REQUEST_ID="$request_id" perl -0pi -e 's/^- pending_request_delivery_status:.*$/- pending_request_delivery_status: text-fallback-emitted/m; s/^- pending_request_delivery_evidence:.*$/- pending_request_delivery_evidence: stdout-rendered-$ENV{REQUEST_ID}/m' "$state"
printf 'INPUT-LOCK: waiting-for-user; mutations retenues, lecture seule indépendante autorisée, réponse requise avant la reprise des actions dépendantes.\n' >&2
exit 4
