# claude-starter

Una configuración inicial sana de **Claude Code** para empezar a programar con buen pie.
Te instala unos plugins muy útiles y unas cuantas *skills* curadas.

## Requisitos

1. **Claude Code instalado.** Si aún no lo tienes:
   ```bash
   npm install -g @anthropic-ai/claude-code
   ```
   (Necesitas Node.js. En Mac: `brew install node`.)
2. **git** y, opcional pero recomendado, **jq** (`brew install jq` en Mac, `sudo apt install jq` en Linux).

## Instalación

```bash
git clone https://github.com/<TU-USUARIO>/claude-starter.git
cd claude-starter
./install.sh
```

Luego abre Claude Code (escribe `claude` en una carpeta de proyecto) y listo.
Los plugins se descargan solos la primera vez.

> El instalador **no borra nada**: si ya tenías configuración, hace una copia de
> seguridad en `~/.claude/.starter-backup/` antes de tocar.

## Qué incluye

**Plugins** (se activan vía `settings.json`):
- **superpowers** — el más importante. Te da flujos de trabajo para hacer las cosas
  bien: TDD (tests primero), depuración sistemática, *brainstorming* antes de
  programar, planes de implementación, etc. Cuando arranques una tarea, Claude
  los usará automáticamente.
- **frontend-design** — criterio de diseño visual para construir interfaces.
- **context7** — documentación actualizada de librerías (React, Next.js, Supabase…)
  en lugar de fiarse de la memoria del modelo.
- **engram** — memoria persistente. Claude recuerda decisiones, bugs y contexto
  entre sesiones, en lugar de empezar de cero cada vez. (Ver abajo: necesita un
  binario que el instalador intenta poner por ti.)

**Skills** (en `skills/`):
- **copywriting** — escribir/mejorar textos de marketing (landings, pricing, CTAs…).
- **interface-design** — diseño de dashboards, paneles y apps.
- **supabase-postgres-best-practices** — buenas prácticas de Postgres/Supabase.
- **vercel-react-best-practices** — rendimiento en React/Next.js.

**Comando** (en `commands/`):
- **/sync** — hace `git pull` + commit automático + push en un paso. Cómodo para no
  pelearte con git al principio.

## Cómo se usa, en 30 segundos

- Abre una terminal en la carpeta de tu proyecto y escribe `claude`.
- Cuéntale qué quieres hacer en lenguaje normal.
- Escribe `/help` para ver comandos. Las *skills* y plugins se activan solos cuando
  hacen falta — no tienes que invocarlos a mano.

## Actualizar

```bash
cd claude-starter
git pull
```
Como las skills están enlazadas (symlinks), se actualizan solas. Si cambia
`settings.json`, vuelve a correr `./install.sh`.

## Memoria persistente (engram)

El plugin **engram** ya viene activado, pero necesita un binario instalado en tu
sistema. El instalador lo intenta automáticamente en Mac (con Homebrew). Si no,
instálalo a mano:

- **Mac (Homebrew):**
  ```bash
  brew install gentleman-programming/tap/engram
  ```
- **Linux:** descarga el release `linux_amd64` desde
  [github.com/Gentleman-Programming/engram/releases](https://github.com/Gentleman-Programming/engram/releases)
  y déjalo en tu `PATH` (p. ej. `~/.local/bin/engram`, con permiso de ejecución).

Comprueba que está con `engram --version`. La primera vez, engram crea su base de
datos local en `~/.engram/` automáticamente — no tienes que configurar nada más.

## Notas

- Esto es una base mínima y genérica, pensada para empezar. A medida que cojas
  soplo, añade tus propias skills en `skills/` y tus comandos en `commands/`.
