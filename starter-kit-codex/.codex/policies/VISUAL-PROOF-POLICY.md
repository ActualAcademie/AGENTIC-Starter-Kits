# Politique de preuve visuelle

## Règle obligatoire

Pour toute capture d'écran, comparaison avant/après ou preuve de rendu, utiliser Playwright exclusivement. Le scénario doit être reproductible et utiliser la version courante du projet, le viewport déclaré et les états réellement testés.

Le navigateur manuel, une capture réalisée depuis une fenêtre utilisateur ou une simple inspection visuelle ne constitue pas une preuve visuelle du kit, sauf demande explicite de l'utilisateur.

## Contenu minimal

La preuve indique le SHA observé, l'URL, le viewport, les interactions, les états testés, le chemin des captures Playwright, le résultat et les limites. Une capture issue d'une image Docker ou d'un checkout antérieur est refusée.

## Périmètre

Cette règle s'applique à Frontend, QA, Auditeur, Coordinateur et aux agents de génération d'images. Elle ne force pas un audit exhaustif pendant l'implémentation. La validation visuelle est regroupée en fin de feature, dans une carte dédiée ou sur demande explicite.
