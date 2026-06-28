# claude-starter

Una configuración inicial sana de **Claude Code** para empezar a programar con buen pie.
Te instala unos plugins muy útiles y unas cuantas *skills* curadas.

---

> ## 🤖 Si eres Claude leyendo esto tras un `git clone`
>
> El usuario quiere que le dejes esto configurado. Hazlo así, en orden:
>
> 0. **Ubicación:** este repo debe vivir en un sitio **permanente dentro del home**
>    del usuario (p. ej. `~/claude-starter`), nunca en `/` ni en una carpeta
>    temporal. El instalador crea *symlinks* desde `~/.claude` que apuntan a esta
>    carpeta: si se borra o se mueve, las skills dejan de funcionar. Si lo estás
>    clonando tú, elige una ruta así.
> 1. Ejecuta el instalador desde la raíz del repo: `./install.sh`
>    (copia las skills y el comando a `~/.claude`, fusiona `settings.json` y
>    descarga el binario de **engram** para Linux automáticamente).
> 2. Verifica que engram quedó instalado: `engram --version`.
>    - Si dice "command not found", revisa la salida del instalador. Lo normal es
>      que `~/.local/bin` no esté en el `PATH`: añade
>      `export PATH="$HOME/.local/bin:$PATH"` al `~/.bashrc` del usuario y díselo.
> 3. Avisa al usuario de que **reinicie Claude Code** (`/exit` y vuelve a abrir
>    `claude`) para que carguen los plugins (superpowers, frontend-design,
>    context7, engram) y el comando `/sync`.
> 4. Resume en 3 líneas qué quedó instalado y para qué sirve cada plugin.
>
> No necesitas tocar nada a mano: todo está en `install.sh`. Si algún paso falla,
> explica el error al usuario en lenguaje claro y propón el arreglo.

---

## Requisitos

1. **Claude Code instalado.** Si aún no lo tienes:
   ```bash
   npm install -g @anthropic-ai/claude-code
   ```
   (Necesitas Node.js. En Mac: `brew install node`.)
2. **git** y, opcional pero recomendado, **jq** (`brew install jq` en Mac, `sudo apt install jq` en Linux).

## Instalación

```bash
git clone https://github.com/MarceloRemeseiro/claude-starter.git
cd claude-starter
./install.sh
```

Luego abre Claude Code (escribe `claude` en una carpeta de proyecto) y listo.
Los plugins se descargan solos la primera vez.

> ⚠️ **Esto es una configuración global** (vive en `~/.claude`): aplica a **todos**
> tus proyectos, no a uno solo.
>
> ⚠️ **No borres ni muevas esta carpeta después de instalar.** El instalador no
> copia las skills, crea *symlinks* que apuntan aquí. Clónala en un sitio estable
> de tu home (p. ej. `~/claude-starter`) y déjala ahí. Para actualizar:
> `git pull` desde esta carpeta y los cambios se reflejan solos.

> El instalador **no borra nada** de lo tuyo: si ya tenías configuración, hace una
> copia de seguridad en `~/.claude/.starter-backup/` antes de tocar.

## Qué incluye

**Plugins** (se activan vía `settings.json`):
- **superpowers** — el más importante. Te da flujos de trabajo para hacer las cosas
  bien: TDD (tests primero), depuración sistemática, *brainstorming* antes de
  programar, planes de implementación, etc. Cuando arranques una tarea, Claude
  los usará automáticamente.
- **frontend-design** — criterio de diseño visual para construir interfaces.
- **context7** — documentación actualizada de librerías (React, Next.js, Supabase…)
  en lugar de fiarse de la memoria del modelo.
- **playwright** — Claude puede abrir tu app web en un navegador real, hacer clics,
  rellenar formularios, sacar capturas y comprobar que algo funciona (tests E2E).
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
sistema. **El instalador lo hace por ti automáticamente:**

- **Linux:** descarga el release correcto (detecta tu arquitectura) y lo deja en
  `~/.local/bin/engram`. Si ese directorio no está en tu `PATH`, el instalador te
  lo avisa; añade esto a tu `~/.bashrc` y reabre la terminal:
  ```bash
  export PATH="$HOME/.local/bin:$PATH"
  ```
- **Mac:** lo instala con Homebrew (`brew install gentleman-programming/tap/engram`).

Comprueba que está con `engram --version`. La primera vez, engram crea su base de
datos local en `~/.engram/` automáticamente — no tienes que configurar nada más.

## Notas

- Esto es una base mínima y genérica, pensada para empezar. A medida que cojas
  soplo, añade tus propias skills en `skills/` y tus comandos en `commands/`.
