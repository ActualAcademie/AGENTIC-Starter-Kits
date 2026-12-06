# Portes de release de la génération 2.x

La génération 2.x est promouvable lorsque les portes applicables sont prouvées sur le diff et le SHA concernés.

## Avant la PR vers `dev`

- Les contrats de migration, runtime, installation partagée et désinstallation passent leurs contrôles automatisés.
- Les affectations et rapports des agents sont réels et correspondent aux tâches effectuées.
- Les tests de reprise, d'isolation, d'auto-réparation et d'observabilité touchés par le changement sont exécutés.
- Les deux kits sont cohérents; les documents canoniques, README, changelog et historique sont à jour.
- La CI requise pour la PR est terminée et verte avant toute fusion.

## Avant une promotion vers `main`

- L'utilisateur a explicitement demandé la promotion.
- La PR cible `main` depuis `dev` et contient le lot cohérent attendu.
- Tous les contrôles CI requis sont terminés et verts sur le SHA de la PR.
- Le versionnement, les notes et le tag prévu correspondent au contenu livré.

Un contrôle absent, ignoré, en attente ou en échec interdit la fusion. Une vérification statique ne remplace pas un scénario d'exécution ou une preuve externe exigée par le changement.

Les audits complets sont exécutés sur une carte d'audit ou sur demande explicite; ils ne sont pas répétés pendant chaque lot d'implémentation.
