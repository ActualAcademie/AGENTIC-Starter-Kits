# Politique de fraîcheur des builds et déploiements

Tout rebuild doit utiliser le dernier commit réellement présent sur la branche cible.

Avant un build, le coordinateur doit vérifier le checkout, actualiser les références distantes, sélectionner explicitement `dev` ou `main`, puis confirmer que `HEAD` est exactement égal à `origin/dev` ou `origin/main`. Un ancien checkout local, une image `latest` non vérifiée ou un conteneur existant ne sont jamais acceptés.

L'image doit être étiquetée avec le SHA source et son digest immuable; le conteneur réellement servi doit exposer le même SHA. Une vérification fonctionnelle est obligatoire après le rebuild. Toute divergence suspend la preuve et invalide les captures antérieures.

Le rapport doit conserver la branche, le SHA source, le digest d'image, le service, l'URL et la route vérifiés, le résultat fonctionnel, les captures Playwright, les viewports et les caches invalidés. Tous ces éléments se rapportent au même SHA et au même digest. Le rebuild, le redémarrage et la vérification constituent une seule étape consolidée. Le script `validate-visual-proof.sh` refuse une preuve dont la révision servie diffère de la révision attendue.

## Limites d'observation

Une erreur réseau du processus agent ne prouve pas que le service est indisponible. Le rapport sépare le résultat observé depuis le réseau du processus, le résultat depuis le contexte de service autorisé et l'état réel du service. Une vérification sur `127.0.0.1` ne prouve que l'accès depuis le même hôte ou espace réseau; elle ne prouve pas l'accès depuis le LAN. Si l'accès est refusé par la sandbox, tenter une voie autorisée et bornée; à défaut, écrire `NOT PROVEN` sans rebuild ni changement d'infrastructure déduit de cette seule erreur.

Les fixtures synthétiques, intercepts Playwright, replays et réponses HTTP 200 peuvent prouver le rendu ou la disponibilité de la route observée. Ils ne prouvent pas à eux seuls une authentification réelle ni la fin d'un parcours métier.
