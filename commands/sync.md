Sincroniza el repo:
- git fetch
- si hay cambios remotos en la rama actual, continúa; si no, salta al commit
- stash cambios locales si los hay (recuerda si hiciste stash)
- pull --rebase origin $(git branch --show-current)
- stash pop si había stash previo
- si hay archivos modificados o nuevos: git add -A && commit con mensaje descriptivo automático
- push (si el commit fue exitoso)
- muestra resumen final
- si hay conflictos en cualquier paso, para y avísame