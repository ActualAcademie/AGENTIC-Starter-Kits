# Politique de preuve visuelle

## Règle obligatoire

Pour toute capture d'écran, comparaison avant/après ou preuve de rendu, utiliser Playwright exclusivement. Le scénario doit être reproductible et utiliser la version courante du projet, le viewport déclaré et les états réellement testés.

Le navigateur manuel, une capture réalisée depuis une fenêtre utilisateur ou une simple inspection visuelle ne constitue pas une preuve visuelle du kit, sauf demande explicite de l'utilisateur.

## Contenu minimal

La preuve `proof.json` est validée par `bash scripts/validate-visual-proof.sh <proof.json> <sha-attendu>`. Elle associe le SHA du code, le SHA exposé par le service, le digest d'image ou `not-applicable`, l'identifiant du build, le service, l'URL, la route, le viewport, l'horodatage, les interactions, le chemin réel de la capture Playwright, le résultat, les limites et le type de données. Le vérificateur classe `NOT PROVEN` toute preuve périmée, capture manquante ou révision servie divergente.

Une preuve de rendu peut utiliser des données synthétiques si son périmètre est clairement limité au visuel. Une preuve d'authentification ou de parcours métier exige une session réelle, zéro interception/replay et la fin observée du parcours. Un HTTP 200 ou un rendu sur un serveur mocké ne ferme pas ces critères.

Séparer l'accès depuis le processus agent de l'état réel du service. Une erreur DNS, socket ou sandbox indique d'abord une limite d'observation. `127.0.0.1` ne prouve pas l'accès LAN. Après une tentative autorisée et bornée, garder le contrôle `NOT PROVEN` si la cible correcte ne peut pas être observée; ne pas relancer un build sur cette seule base.

## Périmètre

Cette règle s'applique à Frontend, QA, Auditeur, Coordinateur et aux agents de génération d'images. Elle ne force pas un audit exhaustif pendant l'implémentation. La validation visuelle est regroupée en fin de feature, dans une carte dédiée ou sur demande explicite.
