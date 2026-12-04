# Politique d observabilité Langfuse

Langfuse est une intégration optionnelle du kit. L'installation propose trois états : désactivé, instance locale ou instance sur VPS.

## Choix d'hébergement

- `off` n'installe ni service ni secret.
- `local` référence une instance Langfuse accessible sur `http://localhost:3000`, généralement lancée avec Docker Compose selon la documentation officielle.
- `vps` exige une URL publique HTTPS fournie par l'utilisateur. Le kit ne se connecte pas au VPS, ne crée pas de ressource et ne déclenche aucun paiement.

Le script `setup-langfuse.sh` automatise la vérification des prérequis, le démarrage d'un compose local explicitement fourni, l'attente de disponibilité et le contrôle d'une URL VPS. Il ne télécharge pas de compose distant, ne crée pas de compte et ne fabrique pas de secret.

Le déploiement Docker Compose officiel Langfuse regroupe plusieurs services et convient au développement local ou à une VM de test. Une production à haute disponibilité doit suivre la documentation officielle Langfuse et prévoir sauvegardes, TLS, contrôle d'accès et restauration testée.

## Secrets et données

Les clés `LANGFUSE_PUBLIC_KEY` et `LANGFUSE_SECRET_KEY` restent dans le fichier local ignoré `langfuse.env`. Elles ne doivent jamais être écrites dans `.workspace.toml`, un commit, un rapport, une issue ou un message.

Les traces peuvent contenir des prompts, sorties ou métadonnées sensibles. Le Coordinateur doit vérifier le périmètre, activer la minimisation et la rétention adaptées au projet, et demander une décision humaine pour toute donnée personnelle ou exigence réglementaire.

## Vérification

Une intégration Langfuse n'est déclarée active qu'après vérification de l'URL configurée, de la connectivité, de l'authentification et de la réception d'une trace de test non sensible. Une simple présence de variables d'environnement ne constitue pas une preuve.

Référence officielle : <https://langfuse.com/self-hosting/deployment/docker-compose>.
