#!/usr/bin/env bash
set -euo pipefail

root="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
config="$root/.codex"
mode=""
url=""

usage() { printf '%s\n' "Usage: $0 --mode off|local|vps [--url https://...]"; }
fail() { printf 'LANGFUSE: %s\n' "$*" >&2; exit 1; }
while [ "$#" -gt 0 ]; do
  case "$1" in
    --mode) [ "$#" -ge 2 ] || fail "mode manquant"; mode="$2"; shift 2 ;;
    --url) [ "$#" -ge 2 ] || fail "URL manquante"; url="$2"; shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) fail "option inconnue: $1" ;;
  esac
done
case "$mode" in off|local|vps) ;; *) usage >&2; fail "utiliser --mode off, local ou vps" ;; esac
if [ "$mode" = local ]; then url="${url:-http://localhost:3000}"; fi
if [ "$mode" = vps ]; then
  [ -n "$url" ] || fail "une URL HTTPS est obligatoire en mode VPS"
  case "$url" in https://*) ;; *) fail "l URL VPS doit utiliser HTTPS" ;; esac
fi

workspace="$root/.workspace.toml"
[ -f "$workspace" ] || fail ".workspace.toml absent"
temporary="$workspace.tmp.$$"
awk '
  /^\[observability\]$/ {skip=1; next}
  skip && /^\[/ {skip=0}
  !skip {print}
' "$workspace" > "$temporary"
{
  printf '\n[observability]\n'
  printf 'provider = "%s"\n' "$( [ "$mode" = off ] && printf none || printf langfuse )"
  printf 'deployment = "%s"\n' "$mode"
  printf 'base_url = "%s"\n' "$url"
  printf 'configuration_file = ".agentic/observability/langfuse.toml"\n'
  printf 'secrets_file = ".agentic/observability/langfuse.env"\n'
} >> "$temporary"
mv "$temporary" "$workspace"

gitignore="$root/.gitignore"
touch "$gitignore"
grep -Fqx '.agentic/observability/*.env' "$gitignore" || printf '%s\n' '.agentic/observability/*.env' >> "$gitignore"
grep -Fqx '.agentic/observability/.env' "$gitignore" || printf '%s\n' '.agentic/observability/.env' >> "$gitignore"

if [ "$mode" != off ]; then
  directory="$root/.agentic/observability"
  mkdir -p "$directory"
  cat > "$directory/langfuse.toml" <<EOF
provider = "langfuse"
deployment = "$mode"
base_url = "$url"
compose_source = "https://langfuse.com/self-hosting/deployment/docker-compose"
secrets_file = "langfuse.env"
EOF
  [ -f "$directory/langfuse.env.example" ] || cat > "$directory/langfuse.env.example" <<'EOF'
LANGFUSE_PUBLIC_KEY=
LANGFUSE_SECRET_KEY=
LANGFUSE_HOST=
EOF
  printf 'LANGFUSE: configuration %s appliquée dans %s\n' "$mode" "$directory"
else
  printf '%s\n' 'LANGFUSE: intégration désactivée; les secrets locaux existants sont conservés.'
fi
