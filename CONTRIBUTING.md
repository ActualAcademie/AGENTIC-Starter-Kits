# Contribuer

Ce dépôt contient les sources des kits Codex et Claude Code. Les contributions suivent le Git Flow ci-dessous et préservent la cohérence entre plateformes.

## Branche et périmètre

1. Créer une branche depuis `dev`, après vérification que la branche locale est à jour.
2. Créer une seule branche dédiée à la demande : `feat/`, `fix/`, `security/`, `docs/` ou `chore/`.
3. Regrouper les changements, commits et la Pull Request par objectif cohérent. Les agents parallèles ne créent pas de PR distinctes pour leurs sous-tâches.
4. Ne jamais pousser directement sur `dev` ou `main`.

La Pull Request de travail cible `dev`. Une promotion vers `main` est une livraison distincte, effectuée uniquement après demande explicite de l'utilisateur.

## Commits

Utiliser le format `type(scope): description`, avec un type conventionnel comme `feat`, `fix`, `docs`, `test`, `refactor`, `perf`, `security` ou `chore`. Chaque commit correspond à un changement vérifiable.

## Documentation et version

Mettre à jour les documents canoniques directement concernés. Une modification des instructions, agents, Skills, hooks, scripts ou comportements importés doit également être décrite dans `CHANGELOG.md` et `VERSION-HISTORY.md`, puis recevoir l'impact de version prévu par [VERSIONING.md](VERSIONING.md). Ne dupliquez pas une procédure complète lorsqu'un lien vers sa source canonique suffit.

## Contrôles et CI

Avant la Pull Request, exécuter les contrôles du kit et les validations documentaires. Les résultats doivent porter sur le diff final. Ne fusionner aucune PR tant que tous les contrôles CI requis ne sont pas terminés et verts. Un contrôle absent, ignoré, en attente ou en échec ne vaut pas réussite.

```bash
bash starter-kit-codex/.codex/scripts/lint-kit.sh
bash starter-kit-claude/.claude/scripts/lint-kit.sh
bash scripts/check-documentation-consistency.sh
```

Indiquer dans la Pull Request les contrôles exécutés, leurs résultats et toute limite.

## Revue et promotion

Les changements à risque élevé ou critique suivent la revue prévue par les politiques du kit. Après fusion de la Pull Request de travail dans `dev`, remettre la branche locale à jour et vérifier l'intégration. Ne créer une PR vers `main` qu'après demande explicite de l'utilisateur. Toutes les CI requises doivent être terminées et vertes avant fusion.
