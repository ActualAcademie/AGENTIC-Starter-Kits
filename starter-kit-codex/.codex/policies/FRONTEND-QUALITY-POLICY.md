# Qualité frontend

Cette politique s'applique aux créations, corrections et refontes d'interface. Elle vise une qualité perceptible et maintenable sans transformer chaque demande en audit long.

## Responsabilités

`frontend` possède l'implémentation visuelle et son architecture. Le Coordinateur cadre et intègre. QA vérifie le comportement et les viewports à la fin du lot. L'Auditeur vérifie indépendamment les critères et les preuves, sans refaire les mêmes essais.

## Mise en œuvre

- Lire le work item, le brief produit, la direction visuelle existante et les composants concernés. Réutiliser les décisions déjà validées.
- Pour une correction ciblée, corriger directement la cause dans le périmètre et exécuter les contrôles ciblés.
- Pour une feature ou refonte, consigner dans le work item une composition adaptée à la taille du lot. Mettre à jour la documentation de conception seulement si une décision durable ou la direction visuelle change.
- Ne pas attendre une validation humaine écran par écran. L'utilisateur peut revoir l'ensemble à la fin, sauf demande explicite de revue intermédiaire.
- Structurer le code selon les responsabilités réellement présentes: layouts, pages, composants, hooks, types, données et styles. Rechercher la réutilisation utile sans créer d'abstraction artificielle. Un fichier long déclenche une évaluation, pas un découpage mécanique.
- Éviter les fichiers monolithiques qui mélangent plusieurs responsabilités; extraire uniquement les modules qui clarifient le code ou facilitent sa réutilisation.
- Préserver les parcours existants ou documenter leur remplacement. Couvrir les états loading, vide, erreur, succès, focus, désactivé et tactile lorsqu'ils s'appliquent au périmètre.

## Responsive et vérification

Le responsive est traité dans l'implémentation avec des layouts fluides et des règles adaptées aux contenus. Une matrice complète de compatibilité n'est pas exigée pendant le développement courant. L'audit complet d'accessibilité, de performance ou de responsive est réservé à une carte dédiée ou à une demande explicite.

À la fin d'un lot frontend, QA effectue une passe Playwright consolidée sur les routes, interactions, états et viewports essentiels du périmètre. L'Auditeur relit les mêmes preuves et les critères sans relancer les captures. Après correction, ne rejouer que les contrôles affectés, sauf changement de SHA, de build ou de comportement commun. L'audit complet d'accessibilité, de performance ou de responsive est réservé à une carte dédiée ou à une demande explicite.

Une capture visuelle est rattachée au SHA source et servi, au build, à l'URL, à la route, au viewport et à l'heure. Une preuve avec données synthétiques démontre le rendu uniquement, pas l'authentification ni la fin d'un parcours métier réel. Voir `VISUAL-PROOF-POLICY.md`.

Un résultat d'environnement inaccessible depuis un contexte ne prouve pas l'indisponibilité du service. Utiliser Playwright et une voie d'observation autorisée et bornée; sans preuve, noter `NOT PROVEN` sans rebuild ou modification d'infrastructure spéculatif.

## Niveau de finition

Le résultat respecte l'identité, la hiérarchie visuelle, la lisibilité, l'accessibilité et les performances du produit. Une refonte doit produire des différences visuelles observables et non une simple retouche cosmétique. Pour les produits qui le permettent, appliquer les principes Framer-like sans copier une marque ni sacrifier la maintenabilité.

Les médias sont cohérents avec la marque, utilisables aux formats prévus et accompagnés de leur provenance et texte alternatif lorsqu'ils s'appliquent. Les animations respectent `prefers-reduced-motion`.

## Compte rendu

Le rapport de fin de lot indique les pages et états traités, les composants créés ou modifiés, les tests ciblés, la passe Playwright groupée, les viewports, les captures et les limites restantes. Ne pas produire un dossier d'audit séparé sauf si le work item ou l'utilisateur le demande.
