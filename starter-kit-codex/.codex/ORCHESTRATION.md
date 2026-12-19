# Orchestration Codex portable

## Objectif

Ce kit s'adapte au profil sans imposer de stack. Au début d'une session, charger le point d'entrée, le manifeste de contexte, le profil, le runtime et le work item actif. Lire une policy ou un Skill complet uniquement quand son domaine s'applique ou que son empreinte a changé.

## Recherche actualisée

## Chargement ciblé des règles

Appliquer `policies/CONTEXT-EFFICIENCY-POLICY.md` et son manifeste d'empreintes pour réutiliser les lectures valides.
Lire `policies/AUTONOMOUS-CONTINUATION-POLICY.md` avant un blocage, une reprise ou un enchaînement de cartes. Lire `policies/GLOBAL-FRONTEND-REDESIGN-POLICY.md` uniquement pour une refonte globale multi-écrans.

Appliquer `policies/WEB-RESEARCH-POLICY.md` quand une information externe peut avoir changé ou engage une décision technique, légale, de sécurité, de coût ou de compatibilité. Lire les politiques de continuité, d'autonomie et d'efficacité pour reprendre un travail, décider d'un blocage ou construire le plan. Lire la politique du gestionnaire réellement sélectionné, pas les adaptateurs inutilisés.

Lire `policies/CONTINUOUS-IMPROVEMENT-POLICY.md` si un incident similaire est déjà enregistré. Lire `policies/PRODUCT-READINESS-POLICY.md` pour un audit de MVP ou une déclaration de produit terminé. Lire `policies/INTERACTIVE-INPUT-POLICY.md` dès qu'une réponse utilisateur est nécessaire. Lire `policies/PRIMARY-AGENT-POLICY.md` avant de router une tâche spécialisée. Exécuter `scripts/validate-goal-budget.sh` avant chaque Goal.
Appliquer `policies/GOAL-RETRY-AGENT-METRICS.md` et son compteur de reprises avant d'augmenter le nombre de relances ou d'agents.

## Cycle obligatoire

### Porte de démarrage d'initialisation

Pour une première initialisation, le Coordinateur crée ou active d'abord le Goal natif, puis vérifie le cahier, les instructions, le manifeste, le profil et les politiques applicables avant toute écriture. Il lit intégralement les documents d'intake, d'onboarding et du gestionnaire choisi une fois, puis enregistre leurs empreintes.

À la reprise d'une initialisation existante, réutiliser le manifeste et les preuves déjà valides. Relire intégralement uniquement les documents dont l'empreinte a changé ou qui sont nécessaires à la prochaine action. Une version de kit nouvelle invalide les empreintes des fichiers remplacés, pas celles des documents projet inchangés. Ne jamais refaire l'inventaire complet ni recréer les artefacts déjà présents.

Après cette relecture, il crée immédiatement le Goal persistant couvrant toute l'initialisation jusqu'à sa livraison vérifiée. Le Goal est obligatoire même si aucun code n'est présent et même si Trello sert d'abord de checkpoint ; il ne devient `complete` qu'après les livrables exigés pour le projet, le gestionnaire de suivi sélectionné s’il est activé, le push prévu et la relecture finale.

1. Recevoir et accepter le cahier des charges.
2. Poser une seule série de questions de complétude avec choix recommandés.
3. Mettre à jour `RUNTIME-STATE.md` à chaque transition et après chaque erreur.
4. Lire le gestionnaire de suivi configuré dans le profil projet et initialiser son adaptateur.
5. Créer un work item.
6. Classer toute demande exceptionnelle et créer un élément dans le gestionnaire configuré dès que le seuil S3 ou S4 est atteint.
7. Choisir rôle et Skill.
8. Implémenter dans le périmètre déclaré.
9. Auditer, vérifier et enregistrer les preuves.
10. Livrer, évaluer et archiver.

Avant l'étape 1, le Coordinateur exécute une préparation de session obligatoire. Il charge le cahier des charges, le profil projet, le contrat central, les politiques applicables, le work item ou la carte active, l'état runtime, les décisions et les outils déjà installés. Il exécute `scripts/doctor.sh`, vérifie les commandes déclarées et disponibles avec leur chemin absolu et leur version, puis enregistre l'inventaire dans les preuves. Une nouvelle conversation ne dispense jamais de cette préparation et l'utilisateur n'a pas à rappeler ces règles. Une commande absente du `PATH` ne peut pas être déclarée indisponible avant la recherche multi-emplacements définie par `TOOL-DISCOVERY-POLICY.md`.

Avant toute action navigateur ou tout échec de contrôle, le Coordinateur et le spécialiste concerné lisent et appliquent `policies/TOOL-DISCOVERY-POLICY.md` et `policies/BROWSER-SESSION-LIFECYCLE.md`. Un navigateur installé ne prouve pas que l'intégration de contrôle est exposée. La récupération et la solution de repli se font dans le même work item, sans demander à l'utilisateur de réparer un outil que l'agent peut rétablir.

La porte de session vérifie uniquement les outils marqués `session` dans `tool-manifest.tsv`. Un outil marqué `task` est demandé au moment où la validation ou la tâche l exige avec `scripts/ensure-tools.sh --bootstrap --require <commande>`, puis installé après accord avec `scripts/ensure-tools.sh --install --require <commande>`. Cette sélection évite de demander Docker, Node, linters ou outils de test pour un projet qui n en a pas besoin.

Avant toute action, le Coordinateur exécute `scripts/session-start-gate.sh`, y compris lors de la reprise d'une conversation existante. Cette porte vérifie la version du kit, déclenche la synchronisation autorisée, réinstalle les outils partagés, relit le contrat agentic et crée la preuve de session. Tant que cette preuve n'existe pas, aucune commande, délégation, modification ou réponse opérationnelle n'est autorisée.

## Règles

- Codex est l'unique orchestrateur.
- Le profil du projet est la source de vérité des technologies, commandes et conventions locales.
- Une tâche active par flux, sauf tâches indépendantes sans fichiers communs.
- Le niveau de risque commande la profondeur de revue.
- Les intégrations GitHub, Trello, Docker et autres sont facultatives.
- Les fichiers de produit restent hors de `.codex/`.
- Lire `SPECIALIST-AGENTS.md` avant toute délégation. Le Coordinateur compare le besoin aux conditions d’activation, met à jour `[agents]`, justifie chaque activation dans le work item et exige les livrables annoncés.
- Un spécialiste désactivé ne doit pas être appelé. Les agents de QA, Cybersécurité, Accessibilité et Auditeur contrôlent la livraison lorsqu’ils sont requis par le risque ou la nature du produit.

## Autorisation continue

`start-goal.sh` n'est jamais une création de Goal natif; il initialise uniquement le runtime local après la tentative native.

Lorsque l’utilisateur demande de tout faire ou de poursuivre jusqu’à la livraison, exécuter la chaîne complète du work item sans interruption volontaire. Produire des checkpoints et rapports intermédiaires sans demander d’approbation. Arrêter uniquement pour un blocage sensible défini par la politique d’autonomie.

Toute demande visant à terminer, reprendre, corriger ou livrer un élément du gestionnaire de suivi sélectionné dans le profil du projet exige la création ou la reprise du Goal natif décrit dans `policies/SESSION-CONTINUITY-POLICY.md` avant toute analyse et avant la première case, quel que soit le nombre de cases ouvertes. Trello reste conditionnel à sa sélection dans le profil; la règle s’applique de la même façon à tout autre gestionnaire configuré. Rattacher toutes les preuves au même objectif.

Le Coordinateur tente le Goal natif avant l'exécution et enregistre son identifiant, son statut et la preuve actuelle. Il exécute ensuite `scripts/start-goal.sh` pour établir le runtime local; ce script ne crée pas un Goal natif. Si l'API native est indisponible, ou si le Goal est bloqué/arrêté et qu'aucune commande de reprise n'est exposée, conserver le statut natif exact et activer `goal_execution_mode=local-fallback`. Les actions autonomes indépendantes continuent avec le runtime local; ne jamais prétendre que le Goal natif est actif. Seule une pause explicitement demandée par l'utilisateur suspend l'exécution. Une réponse ou décision humaine bloque uniquement les actions qui en dépendent.

## Reprise automatique

À chaque nouvelle session, lire `RUNTIME-STATE.md`, le dernier work item, le dernier commit et les rapports avant de demander quoi que ce soit. Reprendre directement l’action autorisée.

Au démarrage de chaque session manuelle, exécuter d'abord `scripts/check-kit-update.sh`. Si une version distante est plus récente, appliquer la mise à jour du kit et relire les politiques, scripts et manifestes modifiés avant toute action projet. Si la vérification est indisponible, enregistrer ce résultat et ne jamais présenter le kit comme à jour.

Si le dernier work item était un onboarding terminé et que la nouvelle demande concerne le code, l'audit, le lint, les tests, TypeScript, la sécurité ou la livraison, créer immédiatement un nouveau Goal et un nouveau work item. L'agent doit inventorier les outils, exécuter les contrôles disponibles, corriger les écarts et conserver la PR fermée jusqu'à la preuve complète.

## Rapport exigé

```text
Statut: complete | blocked | needs-review
Perimetre: fichiers et limites
Travail: résumé factuel
Preuves: commandes et résultats
Risques: inconnues restantes
Suite: action recommandée
Sources: URLs consultées et décisions influencées
```

Lire et appliquer obligatoirement `.codex/policies/TASK-ROUTING-POLICY.md` ou `.claude/policies/TASK-ROUTING-POLICY.md` avant toute délégation, y compris pour une demande hors cahier des charges initial.

## Synchronisation du gestionnaire de suivi

Utiliser exclusivement le gestionnaire déclaré dans le profil projet. Relire l’état distant après chaque écriture et aux checkpoints importants (fin d’un lot, blocage ou déblocage, livraison, PR, CI, fusion). Regrouper les mises à jour locales liées à un même checkpoint, puis relire les champs et tâches affectés avant de poursuivre. Une indisponibilité se consigne localement sans simuler une synchronisation.

Lire et appliquer obligatoirement la politique DELIVERY-CLOSURE-POLICY.md avant de suspendre, clôturer ou déclarer bloqué un work item.
