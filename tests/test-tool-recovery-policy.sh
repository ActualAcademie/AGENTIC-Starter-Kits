#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
for kit in codex claude; do
  hidden=".${kit}"
  base="$root/starter-kit-$kit/$hidden"
  discovery="$base/policies/TOOL-DISCOVERY-POLICY.md"
  recovery="$base/policies/AUTONOMY-AND-RECOVERY.md"
  browser="$base/policies/BROWSER-SESSION-LIFECYCLE.md"
  quality="$base/policies/AGENT-QUALITY-POLICY.md"
  orchestration="$base/ORCHESTRATION.md"
  for phrase in \
    'session utilisateur déjà ouverte' \
    'connecteur équivalent' \
    'CLI ou API authentifiée' \
    'Après deux échecs de nature identique' \
    'tâches indépendantes' \
    'La présence de Chrome ou de Playwright ne prouve pas' \
    'Distinguer une capacité absente du catalogue' \
    "Ne pas arrêter la conversation, VS Code ou Chrome de l'utilisateur" \
    'une seule vérification en lecture seule' \
    'Une installation de Playwright ne peut pas ajouter au catalogue' \
    "ne prouve pas que l'onglet Chrome de l'utilisateur a été contrôlé" \
    'continuer les tâches indépendantes' \
    'Le statut navigateur'; do
    grep -Fq "$phrase" "$discovery" || { echo "Récupération navigateur absente pour $kit: $phrase" >&2; exit 1; }
  done
  grep -Fq 'changer de voie après deux échecs identiques' "$recovery" || { echo "Limite anti-boucle absente pour $kit" >&2; exit 1; }
  grep -Fq "ne clôture pas le Goal tant qu'une action autonome reste possible" "$recovery" || { echo "Continuité autonome absente pour $kit" >&2; exit 1; }
  grep -Fq "Ne jamais tuer le navigateur de l'utilisateur" "$browser" || { echo "Protection de la session navigateur absente pour $kit" >&2; exit 1; }
  grep -Fq 'il lit et applique `TOOL-DISCOVERY-POLICY.md` et `BROWSER-SESSION-LIFECYCLE.md`' "$quality" || { echo "Contrat commun des spécialistes navigateur absent pour $kit" >&2; exit 1; }
  grep -Fq 'Avant toute action navigateur ou tout échec de contrôle' "$orchestration" || { echo "Récupération navigateur non chargée par le Coordinateur $kit" >&2; exit 1; }
done
matrix="$root/docs/TEST-SCENARIO-MATRIX.md"
for phrase in \
  'outil de contrôle absent du catalogue' \
  'onglet utilisateur périmé' \
  'Playwright local ne prouve pas le contrôle de Chrome utilisateur' \
  'deux échecs identiques'; do
  grep -Fq "$phrase" "$matrix" || { echo "Scénario navigateur absent de la matrice: $phrase" >&2; exit 1; }
done
echo 'Récupération du contrôle navigateur Codex/Claude: contrat et scénarios OK'
