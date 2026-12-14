# Barkley Gaiden — PortMaster

PortMaster port de **Barkley, Shut Up and Jam: Gaiden** para aarch64
(RG DS/BananaOS, Anbernic H700).

## Modelo BYOG + Release

Este repositorio **no incluye los datos del juego**. El port es BYOG (Bring Your
Own Game): el usuario aporta `barkley.port` (un APK Android del port moderno de
EspoTek) en `barkleygaiden/assets/barkley.port`.

En **Releases** se publican dos assets separados:

- `barkleygaiden.zip` — el port (wrapper, loader, libs, scripts, licencias). **Sin** `.port`.
- `barkley.port` — los datos del juego compilados (APK). Archivo separado, no versionado.
- `SHA256SUMS` — hashes de ambos.

Así el repo queda sin datos del juego y GitHub no rechaza el `.port` por el límite
de 100 MiB por archivo.

## Estructura del repo

- `ports/barkleygaiden/` — paquete PortMaster.
  - `port.json`, `README.md`, `gameinfo.xml`, `screenshot.png`, `cover.png`
  - `Barkley Gaiden.sh`
  - `barkleygaiden/`
    - `assets/README.txt` — instrucciones para aportar `barkley.port`
    - `gmloadernext.aarch64` — loader 2026-07-19
    - `lib/arm64-v8a/` — libs Android de GMLoaderNext + OpenAL
    - `gmloader.json`, `barkleygaiden.gptk`, `saves/`, `license/`
- `docs/BUILD-FREE.md` — cómo compilar `barkley.port` gratis con GameMaker Free.
- `LICENSE`, `NOTICE.md`, `CREDITS.md` — licencias y atribuciones.

## Instalar

1. Descargar `barkleygaiden.zip` del Release (o clonar el repo) y descomprimirlo
   en la carpeta de Ports.
2. Descargar `barkley.port` del mismo Release, o compilarlo con
   `docs/BUILD-FREE.md`.
3. Colocarlo en `barkleygaiden/assets/barkley.port`.
4. Lanzar **Barkley Gaiden** desde Ports.

El launcher verifica que `assets/barkley.port` exista y avisa si falta.

Para RG DS/BananaOS, la carpeta de Ports suele ser `/mnt/mmc/Ports`; el launch
script usa `${HM_PORTS_DIR:-/$directory/ports}`.

## Cómo se generó `barkley.port`

El APK salió del proyecto moderno de EspoTek (`BarkleyV110.yyp`, GameMaker 2026),
no del `BarkleyV120.exe` original:

1. `gm-cli package --target android` generó el proyecto Gradle y `game.droid`.
2. Se editó el `build.gradle` generado para firmar con el keystore local.
3. Se compiló con `gradlew assembleRelease -x lint`.
4. El APK se renombró a `barkley.port`.

Toolchain usado: Android Studio 2026.1.2.10, SDK 36, Build Tools 37.0.0,
Platform Tools 37.0.3, NDK 30.0.15729638, JDK de Android Studio.

## Estado de la guía gratis

- **Verificado:** el build final con Gradle funciona **sin licencia de GameMaker**
  (se movió `licence.plist` y terminó `BUILD SUCCESSFUL`).
- **Verificado:** el proyecto compila y el APK contiene `game.droid` +
  `libyoyo.so`.
- **No verificado headless:** el login con cuenta **GameMaker Free** y el
  `Build → Package` del IDE. Free incluye Mobile Exports; es el camino gratis.
  Se valida creando una cuenta Free y usando el IDE.
- **No usar `gm-cli`/Igor con Free:** el guest license falla Android con
  `Permission Error` (`0000002A`).

## Pendiente

- Probar en RG DS/BananaOS y H700 con el `.port` del Release.
- Verificar audio, gamepad, saves y salida.
- Si GMLoaderNext no acepta la runtime 2026, probar un loader más nuevo o
  compilar GMLoaderNext para la rama 2026.
- Ajustar `disable_controller`/`gptk` según lo que detecte el juego.
