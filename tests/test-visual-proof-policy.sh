#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for policy in "$root/starter-kit-codex/.codex/policies/VISUAL-PROOF-POLICY.md" "$root/starter-kit-claude/.claude/policies/VISUAL-PROOF-POLICY.md"; do
  test -s "$policy"
  rg -q 'Playwright exclusivement' "$policy"
  rg -q 'navigateur manuel' "$policy"
  rg -q 'demande explicite' "$policy"
  rg -q 'SHA' "$policy"
  script="${policy%/policies/*}/scripts/validate-visual-proof.sh"
  test -s "$script"
  if ! git -C "$root" ls-files --error-unmatch -- "${script#"$root"/}" >/dev/null 2>&1; then
    echo "Validateur visuel absent du dépôt: ${script#"$root"/}" >&2
    exit 1
  fi
done
for validation in "$root/starter-kit-codex/.codex/policies/VALIDATION-POLICY.md" "$root/starter-kit-claude/.claude/policies/VALIDATION-POLICY.md"; do
  rg -q 'validation Playwright' "$validation"
done
echo "VISUAL-PROOF-POLICY: OK"
