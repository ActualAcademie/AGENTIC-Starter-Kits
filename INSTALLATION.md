# Installer Agentic Starter Kits

Ce fichier est le point d'entrée court vers le guide d'installation canonique. Pour éviter les procédures contradictoires, les étapes détaillées sont maintenues dans un seul document.

## Installation partagée

L'installation `shared` est le seul mode pris en charge. Elle installe une copie du kit dans le registre commun de la machine, puis relie chaque projet à cette copie. Ne copiez pas manuellement `AGENTS.md`, `CLAUDE.md`, `.codex` ou `.claude`.

Suivez le [guide complet d'installation](docs/INSTALLATION.md), qui couvre les prérequis, Codex et Claude Code, le dossier partagé des cahiers des charges, Langfuse, l'initialisation, les mises à jour et le dépannage.

## Parcours rapide

Depuis un clone du dépôt, lancez l'installateur avec l'orchestrateur et le chemin du projet :

```bash
bash install.sh --kit codex --mode shared --target "/chemin/absolu/vers/mon-projet"
```

Remplacez `codex` par `claude` pour Claude Code. L'installation interactive est disponible avec `bash install.sh`.

Après l'installation, vérifiez les liens, le manifeste et le diagnostic décrits dans le [guide complet](docs/INSTALLATION.md#vérifier-linstallation). Pour initialiser un nouveau projet, ouvrez une conversation à sa racine et envoyez `Mode initialisation :` avec le cahier des charges disponible.

## Autres références

- [Présentation et limites](README.md)
- [Carte de tous les documents](DOCUMENTATION-MAP.md)
- [Fonctionnalités réellement livrées](docs/IMPLEMENTED-FEATURES.md)
- [Matrice de scénarios et preuves](docs/TEST-SCENARIO-MATRIX.md)
- [Migration depuis la version 1.x](docs/v2/MIGRATION-1X-TO-2X.md)
