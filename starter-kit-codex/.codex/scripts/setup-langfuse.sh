#!/usr/bin/env bash
set -euo pipefail

root="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
config="$root/.codex/scripts/configure-langfuse.sh"
mode="local"
url=""
compose="$root/.agentic/observability/docker-compose.yml"
wait_seconds=60
fail() { printf 'LANGFUSE: %s\n' "$*" >&2; exit 1; }
while [ "$#" -gt 0 ]; do
  case "$1" in
    --mode) [ "$#" -ge 2 ] || fail "mode manquant"; mode="$2"; shift 2 ;;
    --url) [ "$#" -ge 2 ] || fail "URL manquante"; url="$2"; shift 2 ;;
    --compose-file) [ "$#" -ge 2 ] || fail "fichier compose manquant"; compose="$2"; shift 2 ;;
    --wait) [ "$#" -ge 2 ] || fail "durée d attente manquante"; wait_seconds="$2"; shift 2 ;;
    -h|--help) printf '%s\n' "Usage: $0 [--mode local|vps|off] [--url URL] [--compose-file FILE] [--wait SECONDS]"; exit 0 ;;
    *) fail "option inconnue: $1" ;;
  esac
done
case "$mode" in local|vps|off) ;; *) fail "mode invalide" ;; esac
[ "$wait_seconds" -eq "$wait_seconds" ] 2>/dev/null || fail "--wait doit être un entier"

if [ "$mode" = off ]; then
  exec bash "$config" --mode off
fi

if [ "$mode" = local ]; then
  command -v docker >/dev/null 2>&1 || fail "Docker est requis pour le mode local"
  docker compose version >/dev/null 2>&1 || fail "Docker Compose est requis pour le mode local"
  [ -f "$compose" ] || fail "compose Langfuse absent: $compose. Fournissez le compose officiel avec --compose-file."
  bash "$config" --mode local
  docker compose -f "$compose" up -d
  health_url="${url:-http://localhost:3000}"
else
  [ -n "$url" ] || fail "une URL HTTPS est obligatoire en mode VPS"
  bash "$config" --mode vps --url "$url"
  health_url="$url"
fi

command -v curl >/dev/null 2>&1 || fail "curl est requis pour vérifier Langfuse"
deadline=$(( $(date +%s) + wait_seconds ))
until curl --fail --silent --show-error --max-time 5 "$health_url" >/dev/null 2>&1; do
  [ "$(date +%s)" -lt "$deadline" ] || fail "Langfuse ne répond pas sur $health_url"
  sleep 2
done
printf 'LANGFUSE: service joignable sur %s\n' "$health_url"
printf '%s\n' 'LANGFUSE: ajoutez les clés dans .agentic/observability/langfuse.env puis validez une trace de test non sensible.'
