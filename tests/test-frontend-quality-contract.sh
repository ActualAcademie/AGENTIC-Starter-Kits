#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
codex_agent="$root/starter-kit-codex/.codex/agents/frontend.toml"
claude_agent="$root/starter-kit-claude/.claude/agents/frontend.md"
codex_policy="$root/starter-kit-codex/.codex/policies/FRONTEND-QUALITY-POLICY.md"
claude_policy="$root/starter-kit-claude/.claude/policies/FRONTEND-QUALITY-POLICY.md"

for file in "$codex_agent" "$claude_agent" "$codex_policy" "$claude_policy"; do
  test -f "$file" || { echo "Fichier frontend absent: $file" >&2; exit 1; }
done

grep -Fq 'FRONTEND-QUALITY-POLICY.md' "$codex_agent"
grep -Fq 'FRONTEND-QUALITY-POLICY.md' "$claude_agent"

for policy in "$codex_policy" "$claude_policy"; do
  grep -Fq 'composition adaptée à la taille du lot' "$policy"
  grep -Fq 'Éviter les fichiers monolithiques' "$policy"
  grep -Fq 'audit complet' "$policy"
  grep -Fq 'une passe Playwright consolidée' "$policy"
  grep -Fq 'SHA source et servi' "$policy"
done

grep -Fq 'composition courte adaptée au périmètre' "$codex_agent"
grep -Fq 'Éviter les fichiers monolithiques' "$codex_policy"
grep -Fq 'composition courte' "$claude_agent"
grep -Fq 'Éviter les fichiers monolithiques' "$claude_policy"

echo "Contrat frontend premium et maintenable: OK"
