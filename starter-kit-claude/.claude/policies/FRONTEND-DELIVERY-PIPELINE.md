# Pipeline de livraison frontend

Cette politique s'applique aux créations, refontes et améliorations visuelles. Son objectif est une livraison de qualité en un cycle cohérent, sans audits répétitifs.

## Cycle de travail

1. Le Coordinateur cadre les routes, les états concernés, le résultat visuel attendu et les exclusions dans le work item. Il réutilise la conception existante lorsqu'elle répond à la demande.
2. Le Coordinateur affecte réellement `frontend` à l'implémentation. Si la carte comporte des lots indépendants, il active en parallèle les spécialistes utiles, avec des périmètres sans chevauchement.
3. `frontend` prépare une composition courte adaptée au périmètre et implémente le lot complet, responsive inclus. Il ne suspend pas le travail pour une approbation visuelle page par page.
4. Pendant l'implémentation, seuls les contrôles ciblés nécessaires à la correction immédiate sont exécutés. Aucun audit responsive, accessibilité, animation ou navigateur exhaustif ne s'intercale entre les lots.
5. À la fin du lot, QA exécute une seule passe Playwright consolidée sur les routes, états et viewports du périmètre. En parallèle, l'Auditeur relit les critères et les preuves disponibles sans refaire les mêmes captures.
6. Le Coordinateur regroupe tous les écarts, les fait corriger en un lot, puis relance uniquement les vérifications affectées. Il livre selon le Git Flow du projet.

## Cadence rapide

- Pour un correctif localisé, modifier directement le périmètre et lancer uniquement le test ciblé et le lint pertinent. Ne pas déclencher le cycle complet d'une refonte.
- Pour une feature ou refonte multi-écrans, traiter toutes les pages du périmètre dans le même lot. Une carte de composition synthétique suffit; ne pas produire un dossier de conception exhaustif si la direction artistique est déjà établie.
- Le responsive fait partie de l'implémentation: utiliser les layouts fluides et les points de rupture nécessaires dès le début. Sa revue exhaustive se fait une fois à la fin, avec les viewports réellement utiles au produit, pas après chaque écran ou changement CSS.
- Utiliser le serveur local courant pour la validation tant qu'il sert le SHA testé. Ne reconstruire Docker que si le livrable ou le comportement concerné dépend de l'image Docker. Dans ce cas, un seul rebuild consolidé par lot.
- Une preuve reste valide si son SHA source et servi, son build et son périmètre n'ont pas changé. Après une correction ciblée, conserver ces preuves et rejouer seulement le delta.
- Fixer une liste bornée de routes et d'états à partir de la carte. Toute extension de périmètre devient un autre work item.
- Ne pas rouvrir une page déjà vérifiée sans changement pertinent ni défaut nouveau observé.
- Ne pas attendre une validation humaine écran par écran lorsque l'utilisateur demande une revue globale en fin de lot.

## Preuves et rôles

- `frontend` implémente et consigne les routes, états, fichiers et tests ciblés.
- `qa` vérifie les parcours, le responsive et les captures Playwright dans une passe groupée.
- `auditeur` vérifie indépendamment les critères et la validité des preuves; il ne relance pas le même audit visuel.
- Le Coordinateur assemble les résultats, affecte les corrections et conserve une seule liste d'écarts ouverte.
- Toute preuve visuelle indique le SHA source et servi, le build, l'URL, la route, le viewport et la capture Playwright. Une preuve de rendu synthétique ne prouve pas l'authentification ni un parcours métier réel.
- Un service ou navigateur inaccessible depuis un contexte ne prouve pas qu'il est indisponible dans tous les contextes. Utiliser une voie d'observation autorisée et bornée; sinon noter `NOT PROVEN` sans rebuild ou changement d'infrastructure spéculatif.

## Interdictions

- Le Coordinateur ne remplace pas l'agent frontend lorsque celui-ci est disponible.
- Ne pas répéter le même audit complet après chaque correction mineure.
- Ne pas imposer une approbation humaine page par page lorsque l'utilisateur demande une revue globale en fin de lot.
- Ne pas considérer une capture sur un build obsolète comme une preuve du résultat courant.
- Ne pas déclarer une refonte terminée sur un lint ou un test fonctionnel seul.

## État de travail

Le work item conserve le lot de routes, les états à vérifier, le SHA testé, les agents réellement activés, les défauts ouverts et la prochaine action. Les phases sont des repères de progression, pas des portes qui imposent une validation séquentielle du desktop avant toute implémentation responsive.
