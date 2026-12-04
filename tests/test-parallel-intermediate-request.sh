#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for file in \
  "$root/docs/policies/EXECUTION-EFFICIENCY-POLICY.md" \
  "$root/starter-kit-codex/.codex/policies/EXECUTION-EFFICIENCY-POLICY.md" \
  "$root/starter-kit-claude/.claude/policies/EXECUTION-EFFICIENCY-POLICY.md"; do
  grep -Fq 'Demande reçue pendant un travail actif' "$file"
  grep -Fq 'ne suspend pas le work item principal par défaut' "$file"
  grep -Fq 'conflit réel' "$file"
  grep -Fq 'travail spécialisé' "$file"
  grep -Fq 'reprend automatiquement' "$file"
done

echo 'Orchestration des demandes intermédiaires parallèles: OK'
