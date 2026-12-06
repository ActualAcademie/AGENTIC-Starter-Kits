# Architecture Agentic 2.x

## Objectif

La génération 2.x utilise une installation shared unique pour Codex et Claude Code. Elle sépare le kit commun des données propres à chaque projet, définit les rôles et conserve des preuves de progression. Une migration obligatoire depuis la génération 1.x est décrite dans le [guide de migration](MIGRATION-1X-TO-2X.md).

## Cycle d'un travail

```text
demande et contexte existant
  -> Coordinateur et Goal
  -> choix du mode et du gestionnaire de suivi
  -> plan consolidé et agents spécialistes requis
  -> lots isolés, en parallèle si indépendants
  -> intégration par le Coordinateur
  -> contrôles rapides pendant l'exécution
  -> audit uniquement sur demande ou carte dédiée
  -> PR unique vers dev, CI complète, fusion vérifiée
  -> promotion vers main après demande explicite
```

## Responsabilités

- **Coordinateur** : comprend la demande, maintient le Goal, choisit les rôles, attribue les tâches, intègre les livrables et suit la livraison.
- **Agents spécialistes** : réalisent uniquement les tâches de leur compétence, dans le périmètre et les fichiers attribués, puis produisent un rapport vérifiable.
- **Intégrateur** : seul rôle qui modifie l'index Git du checkout principal, regroupe les résultats et réalise les opérations Git de livraison.
- **Auditeur** : intervient pour une carte d'audit, une demande explicite ou la passe finale prévue; il ne remplace pas l'agent d'implémentation.

Une annonce de délégation ne prouve pas qu'un agent a travaillé. La preuve attendue comprend l'identifiant réel, l'affectation, le résultat et le rapport correspondant.

## Installation partagée et données de projet

Le registre commun contient les agents, politiques, Skills, scripts et contrats versionnés. Chaque projet reçoit des liens et conserve son cahier des charges, son profil, son runtime, ses décisions, ses rapports et ses work items. Une mise à jour du kit ne doit pas remplacer ces données locales. L'installation et les mises à jour sont détaillées dans [docs/INSTALLATION.md](../INSTALLATION.md).

## Runtime et continuité

L'état runtime canonique décrit un seul travail actif dans son scope de conversation. Il conserve l'identifiant du Goal lorsque la plateforme le fournit, l'action courante, la prochaine action, les portes, les affectations et les preuves. Une reprise relit d'abord l'état réel et agit de façon idempotente. Des historiques ou scopes distincts ne doivent pas être fusionnés dans un même état actif.

Le Goal natif, les hooks et leurs capacités dépendent de la plateforme. Le kit utilise les interfaces disponibles et conserve un état local de secours; il ne prétend pas pouvoir modifier l'orchestrateur ni garantir une reprise après la fin d'un tour que la plateforme n'expose pas.

## Limites d'exécution

Les plafonds de durée, d'étapes, de reprises et d'agents peuvent être appliqués par les scripts du kit lorsqu'ils sont configurés. Un budget de tokens natif est utilisé uniquement si l'outil de Goal l'expose et accepte ce paramètre. Le kit ne doit ni prétendre avoir fixé un plafond natif absent ni confondre consommation observée et limite disponible.

Une limite atteinte déclenche une consolidation et un état de reprise précis. Elle ne justifie pas une boucle automatique ni un blocage si des tâches indépendantes restent faisables.

## Sécurité et rapports

Les rapports transmis hors du projet sont anonymisés. Ils excluent secrets, chemins personnels, identifiants de clients et contenu produit. Les permissions sont évaluées pour chaque action; aucune dépense ni activation de service payant n'est autorisée implicitement.

## Migration et retour arrière

La migration depuis 1.x commence par un inventaire, un dry-run et une sauvegarde vérifiable. Elle préserve le code et les documents produit, remplace seulement les fichiers du kit identifiés et vérifie les liens, manifestes, hooks et scripts. Un échec restaure la configuration sauvegardée et conserve le diagnostic.
