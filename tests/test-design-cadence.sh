#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

for pair in \
  "starter-kit-codex/AGENTS.md:starter-kit-codex/.codex/policies/DESIGN-FIRST-GATE.md:starter-kit-codex/.codex/scripts/preflight.sh" \
  "starter-kit-claude/CLAUDE.md:starter-kit-claude/.claude/policies/DESIGN-FIRST-GATE.md:starter-kit-claude/.claude/scripts/preflight.sh"; do
  IFS=: read -r entrypoint policy preflight <<< "$pair"
  rg -q 'Pendant cette initialisation|Pendant l initialisation' "$root/$entrypoint"
  rg -q 'Une approbation globale du design system n.est requise que pendant l.initialisation' "$root/$policy"
  rg -q 'brief global unique' "$root/$policy"
  rg -q 'initialization_active' "$root/$preflight"
  rg -q 'Conception globale non bloquante au preflight' "$root/$preflight"
done

if rg -q 'Avant toute implémentation, exécuter .*initialize-project-design' \
  "$root/starter-kit-codex/AGENTS.md" "$root/starter-kit-claude/CLAUDE.md"; then
  echo 'Une règle de conception complète avant chaque implémentation est encore active.' >&2
  exit 1
fi

echo 'Cadence de conception et preflight Codex/Claude: OK'
