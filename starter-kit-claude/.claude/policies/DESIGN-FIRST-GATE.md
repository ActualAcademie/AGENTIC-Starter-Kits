# Porte conception avant développement

Une porte de conception préalable est requise lorsqu'un work item change l'architecture, un contrat partagé, le modèle de données, la sécurité, le déploiement ou une décision irréversible. Pour une évolution visuelle, le frontend consigne un brief court avec les décisions directement utiles et implémente dans la même carte; la revue visuelle globale a lieu une fois à la fin. Une approbation globale du design system n'est requise que pendant l'initialisation ou une carte explicitement dédiée à la conception.

Pendant l'initialisation ou une carte explicitement dédiée à la conception globale, le Coordinateur exige `Status: approved` et la clôture des critères applicables dans `docs/design/design-readiness.md`. Pour les autres work items, il vérifie et met à jour uniquement les décisions directement touchées. Une readiness globale en `review` ne bloque pas une feature ou refonte déjà cadrée; une décision d'architecture, de sécurité ou de contrat réellement nouvelle reste une porte ciblée avant le code qui en dépend.

Le dossier complet (vision, user stories, parcours, architecture, données, contrats, sécurité, direction visuelle, roadmap, décisions et validation) est produit pendant l'initialisation. Pour une feature cadrée, mettre à jour uniquement les documents touchés. « Complet » signifie complet pour le périmètre de la porte concernée, pas exhaustif sur tout le projet à chaque carte.

Une demande de code qui modifie une décision structurante non documentée devient une action de conception ciblée. Une demande déjà couverte par les documents acceptés reste une action d'implémentation. Ne transforme pas une correction, un ajustement visuel ou un ajout d'écran dans le cadre établi en audit général.

## Transition de phase atomique

## Mode refonte par phases

Pour une refonte multi-écrans, rédiger un brief global unique couvrant direction artistique, navigation, composants, états et responsive. Le spécialiste frontend peut commencer l'implémentation par lots cohérents dès que ce brief et les décisions qui bloquent réellement sont consignés. Ne pas attendre des dossiers séparés ni une approbation indépendante page par page. QA et auditeur examinent le périmètre groupé à la fin, puis le frontend traite les écarts dans un seul lot de correction et la QA ne revalide que le delta.

Le Coordinateur ne peut annoncer simultanément « conception en cours », « conception terminée » et « prêt pour l'implémentation ». Il ne confond pas la fin du brief de travail avec l'approbation globale du projet. Pour un work item sans changement structurant, l'implémentation avance sans attendre `design-readiness=approved`. Pour un changement structurant, la porte ne porte que sur les décisions touchées; l'audit indépendant global demeure à la fin du lot ou sur demande. Un commit ou un test isolé ne vaut jamais approbation d'une porte qui s'applique réellement.
