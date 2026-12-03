#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
for kit in codex claude; do
  if [ "$kit" = codex ]; then hidden=.codex; else hidden=.claude; fi
  request="$root/starter-kit-$kit/$hidden/scripts/request-user-input.sh"
  policy="$root/starter-kit-$kit/$hidden/policies/INTERACTIVE-INPUT-POLICY.md"
  bash -n "$request"
  grep -Fq 'exit 4' "$request"
  grep -Fq 'INPUT-LOCK: waiting-for-user' "$request"
  grep -Fq 'aucun message, outil ou nouvelle question' "$policy"
  grep -Fq 'La demande reste persistée' "$policy"
done
bash tests/test-interactive-response.sh
echo 'Verrou de questionnaire interactif Codex/Claude: OK'
