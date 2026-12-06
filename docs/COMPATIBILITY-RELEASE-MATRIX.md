# Matrice de compatibilité et de release

Cette matrice décrit les variantes et plateformes prévues. Le contrôle automatisé vérifie les fichiers, outils et contrats présents; il ne prouve pas à lui seul un essai d'exécution réel sur chaque système d'exploitation.

Le contrôle associé est [`scripts/check-kit-compatibility.py`](../scripts/check-kit-compatibility.py).

## Variantes et plateformes

| Surface | Codex | Claude Code | macOS | Linux | Windows |
|---|---|---|---|---|---|
| Installation `shared` | Oui | Oui | Bash | Bash | Git Bash ou WSL |
| Runtime et manifestes | Oui | Oui | Prise en charge visée | Prise en charge visée | Git Bash ou WSL |
| Outils partagés | Oui | Oui | Oui | Oui | Git Bash ou WSL |
| Pause, reprise et mise à jour | Oui | Oui | Bash | Bash | Git Bash ou WSL |
| Désinstallation avec simulation préalable | Oui | Oui | Bash | Bash | Git Bash ou WSL |
| Langfuse | Optionnel | Optionnel | Docker local ou VPS HTTPS | Docker local ou VPS HTTPS | Configuration compatible, exécution locale selon Docker |

PowerShell natif n'est pas annoncé comme interpréteur des scripts `.sh`. Les workflows CI actuels exécutent les contrôles sur Linux (`ubuntu-latest`); la compatibilité macOS et Windows n'est donc pas équivalente à une validation CI sur ces systèmes.

## Contrat de version

Le dépôt accepte les versions SemVer `2.x.y`. La version de `VERSION` doit correspondre aux deux manifestes `KIT.toml`, aux références de version des README, au changelog, à l'historique et au tag après publication.

## Portée du contrôle automatisé

Le script vérifie la version SemVer 2.x, la présence des composants requis, les permissions exécutables et le désinstalleur. Il ne valide pas les accès à Codex ou Claude Code, la configuration de Docker, la connexion à Langfuse ni l'exécution réelle des commandes sur tous les systèmes.

Une affirmation de compatibilité réelle doit citer le scénario exécuté, le système, la version des outils et son résultat. Ne pas transformer une vérification statique ou un test Linux en preuve d'exécution macOS ou Windows.
