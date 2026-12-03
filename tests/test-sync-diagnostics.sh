#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
for kit in codex claude; do
  if [ "$kit" = codex ]; then hidden=.codex; else hidden=.claude; fi
  gate="$root/starter-kit-$kit/$hidden/scripts/session-start-gate.sh"
  bash -n "$gate"
  grep -Fq 'sync_diagnostic=' "$gate"
  grep -Fq 'diagnostic_version=1' "$gate"
  grep -Fq 'reason=' "$gate"
  grep -Fq 'exit_code=' "$gate"
  grep -Fq 'output_begin' "$gate"
  grep -Fq 'reason=timeout' "$gate"
  grep -Fq 'reason=sync-exit' "$gate"
done
echo 'Diagnostics de synchronisation causaux et non vides: OK'
