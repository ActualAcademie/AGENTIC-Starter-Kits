#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for kit in codex claude; do
  hidden=".$kit"
  policy="$root/starter-kit-$kit/$hidden/policies/FRONTEND-DELIVERY-PIPELINE.md"
  coordinator="$root/starter-kit-$kit/$hidden/agents/coordinateur.$([ "$kit" = codex ] && printf toml || printf md)"
  test -s "$policy"
  grep -Fq 'responsive inclus' "$policy"
  grep -Fq 'une seule passe Playwright consolidée' "$policy"
  grep -Fq 'Ne pas attendre une validation humaine écran par écran' "$policy"
  grep -Fq 'vérifications affectées' "$policy"
  grep -Fq 'FRONTEND-DELIVERY-PIPELINE' "$coordinator"
done
echo 'Pipeline frontend rapide et consolidé Codex/Claude: OK'
