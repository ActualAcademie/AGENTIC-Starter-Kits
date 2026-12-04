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
