# Barkley Gaiden — PortMaster

[English](README.md) | Español

PortMaster port de **Barkley, Shut Up and Jam: Gaiden** (v1.20) para aarch64
(Anbernic RG DS/RG DS Plus con BananaOS, Anbernic H700).

## BYOG + asset separado del Release

Este repositorio **no incluye los datos del juego**. El port es **BYOG**
(Bring Your Own Game): el usuario aporta `barkley.port` (un zip/APK compilado
desde el proyecto moderno de EspoTek con el runner **2024.14.4**) en
`barkleygaiden/assets/barkley.port`.

El Release publica dos assets separados:

- `barkleygaiden.zip` — el wrapper de PortMaster (launcher, GMLoaderNext, librerías,
  scripts, licencias). **Sin datos del juego.**
- `barkley.port` — los datos compilados (zip/APK con `game.droid` +
  `libyoyo.so`), como asset separado.
- `SHA256SUMS` — hashes de ambos.

Así el repo queda sin datos del juego y GitHub no rechaza el `.port` por el límite
de 100 MiB por archivo.

## Estructura del repositorio

- `ports/barkleygaiden/` — paquete PortMaster.
  - `port.json`, `README.md`, `gameinfo.xml`, `screenshot.png`, `cover.png`
  - `Barkley, Shut Up and Jam - Gaiden.sh`
  - `barkleygaiden/`
    - `assets/README.txt` — instrucciones para aportar `barkley.port`
    - `gmloadernext.aarch64` — loader (build 2026-07-19)
    - `lib/arm64-v8a/` — librerías Android de GMLoaderNext + OpenAL Soft
    - `gmloader.json`, `barkleygaiden.gptk`, `saves/`, `license/`
- `docs/BUILD-FREE.es.md` — cómo compilar `barkley.port` gratis con GameMaker Free.
- `LICENSE`, `NOTICE.md`, `CREDITS.md` — licencias y atribuciones.

## Instalar

1. Descargar `barkleygaiden.zip` del Release (o clonar el repo) y descomprimirlo
   en la carpeta de Ports.
2. Descargar `barkley.port` del mismo Release, o compilarlo con
   `docs/BUILD-FREE.es.md`.
3. Colocarlo en `barkleygaiden/assets/barkley.port`.
4. Lanzar **Barkley, Shut Up and Jam - Gaiden** desde Ports.

En RG DS/BananaOS la carpeta de Ports suele ser `/mnt/mmc/Ports`; el launcher usa
`${HM_PORTS_DIR:-/$directory/ports}`.

## Compilar gratis

Ver `docs/BUILD-FREE.es.md`. El proyecto se compila desde el proyecto moderno de
EspoTek, no desde el `BarkleyV120.exe` original.

**Usá la runtime/toolchain GameMaker 2024.14.4.** El runner Android 2026.1 usa
Oboe/AAudio, que GMLoaderNext no soporta, así que el juego corre sin audio. El
runner 2024.14.4 usa la ruta AudioTrack y funciona.

Verificado:

- El proyecto compila con la toolchain **2024.14.4**; el `.port` contiene
  `game.droid` + el `libyoyo.so` de 2024.14.4.
- El audio fue verificado en un RG DS con el runner 2024.14.4.
- Un `.port` 2026.1 arranca pero **no tiene audio** (dummy device).
- `gm-cli`/Igor con guest license **no** sirve para Android; el camino gratis es
  el **IDE de GameMaker Free** (Mobile Exports) con la runtime 2024.14.4.

No verificado headless: iniciar sesión con una cuenta GameMaker Free y usar
`Build → Package` en el IDE 2024.14.4. Validá ese paso con tu cuenta Free.

## Controles

| Botón | Acción |
|--|--|
| D-pad / Stick izquierdo | Mover |
| A | Acción (Z) |
| B | Cancelar (X) |
| X / Start | Start (C) |
| Y | Acción (Z) |
| Select + Start | Salir del port (hotkey de PortMaster) |

El juego tiene un menú para reasignar teclas; el port mapea el gamepad a las teclas
por defecto con `gptokeyb`.

## Estado (v0.1.1)

- **Audio corregido** con el runner GameMaker 2024.14.4; verificado en RG DS/BananaOS.
- El `.port` se compila con la toolchain 2024.14.4. No uses el runner 2026.1:
  cae a un dispositivo de audio dummy con GMLoaderNext.
- El juego corre en una pantalla; el segundo panel del RG DS no se usa.
- El filtro CRT está apagado por defecto en Mali/1 GB RAM.

## Licencia y créditos

- Juego y fuente: **Tales of Game's Studios**, **CC BY-NC 4.0** — atribución
  obligatoria, **sin uso comercial**.
- Decompilación: [sanlor/Barkley1_Original](https://github.com/sanlor/Barkley1_Original).
- Port moderno: [EspoTek/barkley](https://github.com/EspoTek/barkley).
- Runtime: [GMLoaderNext](https://github.com/JohnnyonFlame/gmloader-next) (GPLv2),
  GameMaker Android runtime (YoYo Games), OpenAL Soft (LGPL).
- Wrapper/scripts: MIT.
- Personajes, marcas y música de terceros siguen siendo de sus dueños. Este
  proyecto no está afiliado ni respaldado por ellos.

Ver `NOTICE.md`, `CREDITS.md`, `LICENSE` y
`ports/barkleygaiden/barkleygaiden/license/` para los textos completos.

## Links

- Repo: <https://github.com/AncletoCEO/Barkley-PortMaster>
- Release v0.1.1: <https://github.com/AncletoCEO/Barkley-PortMaster/releases/tag/v0.1.1>
