# Versionnement

## Règles SemVer

Le kit suit `MAJOR.MINOR.PATCH`.

- **MAJOR** : rupture de compatibilité, migration obligatoire ou changement qui invalide un contrat existant.
- **MINOR** : nouvelle capacité compatible.
- **PATCH** : correction compatible d'un comportement, d'une instruction, d'un agent ou d'un script consommé par un projet.
- **Aucune** : changement interne qui n'est pas distribué aux projets et ne modifie aucun contrat public.

La version courante est définie par `VERSION`. Les manifestes `KIT.toml` et les références de version des README doivent correspondre à cette valeur.

## Cycle d'une modification

1. Créer une branche dédiée depuis `dev`.
2. Indiquer l'impact de version prévu : `major`, `minor`, `patch` ou `aucune`.
3. Utiliser un commit conventionnel et mettre à jour les documents canoniques concernés.
4. Ajouter les changements destinés aux utilisateurs à la section `Unreleased` du `CHANGELOG.md`. Les détails complets restent dans les documents spécialisés.
5. Valider les deux kits, les scripts de cohérence et la documentation avant d'ouvrir la PR vers `dev`.
6. Après fusion dans `dev`, poursuivre la livraison. La promotion vers `main` requiert une demande explicite de l'utilisateur.
7. Pour cette promotion, préparer une PR `dev` vers `main`, attendre la fin de toutes les CI requises et vérifier qu'elles sont vertes avant fusion.
8. Après fusion sur `main`, publier la version correspondante et son tag annoté `vX.Y.Z` selon le workflow de release.

## Cohérence de release

Une release doit présenter la même version dans `VERSION`, les deux manifestes `KIT.toml`, les badges ou références courantes des README, `CHANGELOG.md`, `VERSION-HISTORY.md` et le tag Git. Les notes décrivent les changements réellement présents, les migrations, les limites et les validations exécutées.

Une version publiée ne doit jamais être réutilisée ni son tag déplacé. Une correction ultérieure du comportement distribué augmente `PATCH`. Une modification purement interne reçoit `aucune` uniquement si elle n'est pas importée par les projets et ne modifie pas leur comportement.

Le changelog conserve l'historique complet. Les README orientent vers les documents détaillés plutôt que de recopier la procédure de release.
