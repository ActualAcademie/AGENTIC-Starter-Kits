# Politique d observabilité Langfuse

Langfuse est optionnel. L'installation propose `off`, `local` ou `vps`.

- `off` n'active aucun service.
- `local` utilise une instance accessible sur `http://localhost:3000`, généralement lancée avec le Docker Compose officiel.
- `vps` exige une URL publique HTTPS fournie par l'utilisateur. Le kit ne se connecte pas au VPS et n'active aucun paiement.

Les clés `LANGFUSE_PUBLIC_KEY` et `LANGFUSE_SECRET_KEY` restent dans `langfuse.env`, ignoré par Git. Aucun secret ne doit apparaître dans un manifeste, un rapport ou un commit.

Avant de déclarer l'intégration active, vérifier l'URL, l'authentification et la réception d'une trace de test non sensible. La présence de variables seules ne constitue pas une preuve.

Les prompts, sorties et métadonnées peuvent contenir des données sensibles. Appliquer la minimisation, la rétention et les décisions de conformité du projet.

Référence : <https://langfuse.com/self-hosting/deployment/docker-compose>.
