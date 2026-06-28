#!/usr/bin/env bash
# Instalador del starter de Claude Code.
# Copia/enlaza skills + comandos a ~/.claude y deja un settings.json sano.
# Seguro: hace backup de lo que ya tengas antes de tocar nada.
set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE="$HOME/.claude"
BACKUP="$CLAUDE/.starter-backup/$(date +%Y%m%d-%H%M%S)"

echo "==> Instalando el starter de Claude Code en $CLAUDE"
mkdir -p "$CLAUDE/skills" "$CLAUDE/commands"

# 1) settings.json
#    - Si no tienes ninguno: copia el del starter.
#    - Si ya tienes uno: lo respeta y solo fusiona (necesita 'jq'); si no hay jq,
#      hace backup y te avisa para que lo mires a mano.
if [ ! -f "$CLAUDE/settings.json" ]; then
  cp "$REPO/settings.json" "$CLAUDE/settings.json"
  echo "==> settings.json creado"
elif command -v jq >/dev/null 2>&1; then
  mkdir -p "$BACKUP"; cp "$CLAUDE/settings.json" "$BACKUP/settings.json"
  jq -s '.[0] * .[1]' "$CLAUDE/settings.json" "$REPO/settings.json" > "$CLAUDE/settings.json.tmp"
  mv "$CLAUDE/settings.json.tmp" "$CLAUDE/settings.json"
  echo "==> settings.json fusionado (backup en $BACKUP)"
else
  mkdir -p "$BACKUP"; cp "$CLAUDE/settings.json" "$BACKUP/settings.json"
  echo "WARN: ya tienes settings.json y no hay 'jq' para fusionar."
  echo "      Backup en $BACKUP. Revisa $REPO/settings.json y copia a mano las claves que quieras."
fi

# 2) Enlazar skills y comandos (symlinks: si actualizas el repo con 'git pull',
#    los cambios se reflejan solos). Respalda lo que choque, nunca borra.
link_dir() {
  local src="$1" destroot="$2"
  for item in "$src"/*; do
    [ -e "$item" ] || continue
    name="$(basename "$item")"
    local dest="$destroot/$name"
    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$item" ]; then continue; fi
    if [ -e "$dest" ] || [ -L "$dest" ]; then
      mkdir -p "$BACKUP/$(basename "$destroot")"
      mv "$dest" "$BACKUP/$(basename "$destroot")/$name"
    fi
    ln -s "$item" "$dest"
  done
}
link_dir "$REPO/skills" "$CLAUDE/skills"
link_dir "$REPO/commands" "$CLAUDE/commands"
echo "==> skills y comandos enlazados"

# 3) Binario de engram (memoria persistente). El plugin se activa solo, pero
#    necesita este binario instalado. Best-effort: no detiene la instalación.
if command -v engram >/dev/null 2>&1; then
  echo "==> engram ya instalado ($(command -v engram))"
elif [ "$(uname -s)" = "Darwin" ] && command -v brew >/dev/null 2>&1; then
  echo "==> Instalando engram con brew..."
  brew install gentleman-programming/tap/engram && echo "==> engram instalado" \
    || echo "WARN: no se pudo instalar engram con brew; instálalo a mano (ver README)."
else
  echo "WARN: falta el binario 'engram' (la memoria persistente no funcionará hasta instalarlo)."
  echo "      Mira la sección 'Memoria persistente' del README para tu sistema."
fi

echo
echo "==> Listo. Abre Claude Code y:"
echo "    - Escribe /help para ver los comandos."
echo "    - Los plugins (superpowers, frontend-design, context7) se instalan solos al arrancar."
echo "    - Tus skills están en: ls -la $CLAUDE/skills"
