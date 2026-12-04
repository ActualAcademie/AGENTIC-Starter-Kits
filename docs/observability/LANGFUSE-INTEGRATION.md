# Intégration Langfuse

Le kit peut préparer l'observabilité des agents avec Langfuse sans imposer de fournisseur hébergé ni de service payant.

## Installation

En mode interactif, l'installateur demande :

1. observabilité désactivée ;
2. instance locale Docker ;
3. instance Langfuse sur VPS.

En mode automatisé :

```bash
bash install.sh --kit codex --mode shared --target "/chemin/projet" --langfuse local
bash install.sh --kit claude --mode shared --target "/chemin/projet" --langfuse vps --langfuse-url "https://langfuse.exemple.fr"
```

`--langfuse off` désactive l'intégration. Une URL VPS doit être en HTTPS.

## Projet déjà installé

Pour modifier uniquement l'observabilité sans refaire l'initialisation :

```bash
bash .codex/scripts/configure-langfuse.sh --mode local
bash .codex/scripts/configure-langfuse.sh --mode vps --url "https://langfuse.exemple.fr"
bash .codex/scripts/configure-langfuse.sh --mode off
```

Avec Claude Code, remplacer `.codex` par `.claude`. La commande met à jour `.workspace.toml`, crée la configuration non secrète et conserve les secrets locaux existants.

Pour automatiser le démarrage et le contrôle de disponibilité :

```bash
bash .codex/scripts/setup-langfuse.sh --mode local --compose-file ".agentic/observability/docker-compose.yml"
bash .codex/scripts/setup-langfuse.sh --mode vps --url "https://langfuse.exemple.fr"
```

Le mode local démarre uniquement le compose explicitement fourni et attend que l'URL réponde. Le kit ne télécharge pas silencieusement une définition Docker distante.

## Fichiers générés dans le projet

- `.workspace.toml` contient le mode et l'URL, sans secret.
- `.agentic/observability/langfuse.toml` contient la configuration non secrète.
- `.agentic/observability/langfuse.env.example` documente les variables attendues.
- `.agentic/observability/langfuse.env` reste local et ignoré par Git lorsqu'il est créé par l'utilisateur.

Le kit prépare la configuration, mais ne prétend pas avoir déployé Langfuse. Pour le mode local, suivre le compose officiel Langfuse. Pour le VPS, fournir une URL déjà déployée et sécurisée.

## Sources officielles

- [Docker Compose Langfuse](https://langfuse.com/self-hosting/deployment/docker-compose)
- [Configuration self-hosted](https://langfuse.com/self-hosting/configuration)
- [Initialisation headless](https://langfuse.com/self-hosting/administration/headless-initialization)
