#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
for path in \
  starter-kit-codex/.codex/policies/FRONTEND-DELIVERY-PIPELINE.md \
  starter-kit-claude/.claude/policies/FRONTEND-DELIVERY-PIPELINE.md; do
  policy="$root/$path"
  rg -q 'responsive inclus' "$policy"
  rg -q 'une seule passe Playwright consolidée' "$policy"
  rg -q 'Ne pas attendre une validation humaine écran par écran|Ne pas imposer une approbation humaine page par page' "$policy"
  rg -q 'relance uniquement les vérifications affectées' "$policy"
  if rg -q 'Après le `PASS` desktop|après le PASS desktop|validation desktop avant' "$policy"; then
    echo "La politique frontend sépare encore desktop et responsive en portes séquentielles: $path" >&2
    exit 1
  fi
done
for path in \
  starter-kit-codex/.codex/policies/FRONTEND-QUALITY-POLICY.md \
  starter-kit-claude/.claude/policies/FRONTEND-QUALITY-POLICY.md; do
  policy="$root/$path"
  rg -q 'responsive inclus' "$policy" || rg -q 'Le responsive est traité dans l.implémentation' "$policy"
  rg -q 'audit complet.*carte dédiée ou.*demande explicite|audits visuels et responsive exhaustifs ont lieu une fois' "$policy"
done
echo 'Cadence frontend Codex/Claude: OK'
