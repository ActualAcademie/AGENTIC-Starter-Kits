#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "usage: $0 <proof.json> <expected-source-sha>" >&2
  exit 2
fi
proof="$1"
expected_sha="$2"
if ! command -v jq >/dev/null 2>&1 || ! jq -e . "$proof" >/dev/null 2>&1; then
  echo "NOT PROVEN: preuve JSON illisible ou jq indisponible" >&2
  exit 1
fi
value() { jq -r "$1 // empty" "$proof"; }
source_sha="$(value '.source_sha')"
served_sha="$(value '.served_sha')"
tool="$(value '.capture_tool')"
claim="$(value '.claim')"
data_mode="$(value '.data_mode')"
auth_state="$(value '.auth_state')"
intercepts="$(value '.api_intercepts')"
business_path="$(value '.business_path')"
artifact="$(value '.capture_path')"
for field in service url route build_artifact captured_at observer_context; do
  [ -n "$(value ".$field")" ] || { echo "NOT PROVEN: champ absent $field" >&2; exit 1; }
done
jq -e '.service_observation == "reachable" and .test_result == "pass"' "$proof" >/dev/null || { echo "NOT PROVEN: service ou test de rendu non validé" >&2; exit 1; }
jq -e '(.viewport.width | type == "number" and . > 0) and (.viewport.height | type == "number" and . > 0)' "$proof" >/dev/null || { echo "NOT PROVEN: viewport absent ou invalide" >&2; exit 1; }
image_digest="$(value '.image_digest')"
[[ "$image_digest" == "not-applicable" || "$image_digest" =~ ^sha256:[0-9a-fA-F]{64}$ ]] || { echo "NOT PROVEN: image_digest absent ou invalide" >&2; exit 1; }
[ "$tool" = "playwright" ] || { echo "NOT PROVEN: capture non réalisée avec Playwright" >&2; exit 1; }
[ "$source_sha" = "$expected_sha" ] && [ "$served_sha" = "$expected_sha" ] || { echo "NOT PROVEN: preuve périmée ou build servi différent (attendu=$expected_sha source=$source_sha servi=$served_sha)" >&2; exit 1; }
case "$claim" in visual|authenticated-flow) ;; *) echo "NOT PROVEN: type de preuve inconnu" >&2; exit 1 ;; esac
case "$data_mode" in live|synthetic|replay|intercepted) ;; *) echo "NOT PROVEN: mode de données absent ou inconnu" >&2; exit 1 ;; esac
artifact_dir="$(cd "$(dirname "$proof")" && cd "$(dirname "$artifact")" 2>/dev/null && pwd)" || { echo "NOT PROVEN: capture inaccessible" >&2; exit 1; }
artifact_path="$artifact_dir/$(basename "$artifact")"
[ -s "$artifact_path" ] || { echo "NOT PROVEN: capture Playwright absente ou vide" >&2; exit 1; }
if [ "$claim" = "authenticated-flow" ] && { [ "$data_mode" != "live" ] || [ "$auth_state" != "authenticated" ] || [ "$intercepts" != "0" ] || [ "$business_path" != "completed" ]; }; then
  echo "NOT PROVEN: un parcours authentifié exige une session réelle, zéro interception et un parcours métier terminé" >&2
  exit 1
fi
echo "VISUAL-PROOF PASS claim=$claim source=$source_sha viewport=$(value '.viewport.width')x$(value '.viewport.height') data_mode=$data_mode"
if [ "$claim" = "visual" ] && [ "$data_mode" != "live" ]; then
  echo "Périmètre limité au rendu visuel; aucune preuve d'authentification ou de parcours métier n'est établie."
fi
