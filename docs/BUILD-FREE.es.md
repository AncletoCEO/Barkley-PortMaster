# Compilar `barkley.port` gratis (sin licencia paga de GameMaker)

[English](BUILD-FREE.md) | Español

Objetivo: generar el paquete Android que el port BYOG necesita en
`barkleygaiden/assets/barkley.port`, usando el proyecto moderno de EspoTek y
**GameMaker Free** (no comercial).

## IMPORTANTE: usar GameMaker 2024.14.4, no 2026.1

El runner Android de 2026.1 usa **Oboe → AAudio/OpenSL ES**, que GMLoaderNext no
implementa. El resultado es un dispositivo de audio dummy: el juego corre pero
**no hay sonido**.

El runner **2024.14.4** funciona con GMLoaderNext y usa la ruta AudioTrack. Usá la
runtime/toolchain **2024.14.4** para `barkley.port`.

## Qué está verificado

- El proyecto `EspoTek/barkley` compila con la toolchain **2024.14.4** y genera
  `BarkleyV110.zip` (`game.droid` + OGGs) y `libyoyo.so` (2024.14.4).
- Un `.port` armado con esos archivos corre en un RG DS y **el audio funciona**
  (verificado en `log.txt`: `GameMaker v1.0.4.32908`, sin error de dummy device).
- Un `.port` 2026.1 arranca pero **no tiene audio** (`Oboe`, faltan
  `libaaudio.so`/`libOpenSLES.so`, cae a dummy).
- `gm-cli`/Igor con **guest license** **no** sirve para Android (`Permission
  Error`, Reason Code `0000002A`). Usá el **IDE Free**.
- El `.port` en sí es un zip con `lib/` + `assets/`; armarlo no requiere licencia
  de GameMaker.

No verificado headless: iniciar sesión con una cuenta GameMaker Free y usar
`Build → Package` en el IDE 2024.14.4. Validá ese paso con tu cuenta Free.

## Requisitos

- **GameMaker 2024.14.4** IDE/runtime con cuenta **Free** (no hace falta
  Professional). Un IDE LTS 2026 puede permitir descargar/seleccionar la runtime
  2024.14.4; si no, instalá el IDE 2024.14.4.
- **Android Studio 2026.1.2.10** (Quail 2) o la versión requerida para 2024.14.4.
- SDK Platform **36**, Build Tools **37.0.0**, Platform Tools **37.0.3+**,
  NDK **30.0.15729638**.
- JDK de Android Studio: `C:\Program Files\Android\Android Studio\jbr`.
- SDK en una ruta corta: `C:\AndroidSDK`.
- Git con `core.longpaths=true` para el upstream de EspoTek.

## Pasos (IDE Free, 2024.14.4)

1. Crear/iniciar sesión con una cuenta **GameMaker Free** en el IDE.
2. Instalar Android Studio y el SDK/NDK/JDK de los requisitos.
3. Clonar el proyecto:

   ```sh
   git -c core.longpaths=true clone https://github.com/EspoTek/barkley.git
   ```

4. Abrir `barkley_gm2024/BarkleyV110.gmx/BarkleyV110/BarkleyV110.yyp`.
5. Seleccionar/descargar la runtime/toolchain **2024.14.4** (no 2026.1).
6. `Preferences → Platform Settings → Android`:
   - SDK: `C:/AndroidSDK`
   - NDK: `C:/AndroidSDK/ndk/30.0.15729638`
   - JDK: `C:/Program Files/Android/Android Studio/jbr`
   - Generar o importar un keystore.
7. `Game Options → Android`:
   - Arquitectura **arm64**.
   - Salida **VM** (bytecode), **no YYC**.
   - Compile/Target SDK **36**, Minimum **21**.
   - Gradle **8.13**, plugin **8.13.0**.
   - Texture page **1024×1024**.
8. `Build → Package` / `Create Executable` → **Android APK**.
9. Si se genera el APK, renombralo a `barkley.port` y verificá que tenga:

   ```text
   lib/arm64-v8a/libyoyo.so
   assets/game.droid
   ```

   Si la firma falla por la contraseña del keystore (GameMaker la guarda cifrada),
   usá el armado manual de abajo.

## Armado manual del `.port` (verificado, sin licencia)

El build 2024.14.4 deja dos insumos:

- `BarkleyV110.zip` — los `assets/` empaquetados (`game.droid` + OGGs).
- `libyoyo.so` — runtime 2024.14.4:
  `runtimes-gms2/runtime-2024.14.4.268/android/runner/ProjectFiles/src/main/jniLibs/arm64-v8a/libyoyo.so`

Armar el `.port`:

```sh
mkdir -p port/lib/arm64-v8a port/assets
cp .../runtime-2024.14.4.268/android/runner/ProjectFiles/src/main/jniLibs/arm64-v8a/libyoyo.so port/lib/arm64-v8a/
unzip -o BarkleyV110.zip 'assets/*' -d port
(cd port && zip -r ../barkley.port lib assets)
```

`barkley.port` es un zip; GMLoaderNext lo carga. Copialo a
`barkleygaiden/assets/barkley.port`.

En el historial/tools del repo hay una versión Python del mismo armado. El
resultado pesa ~112 MB y funciona con el runner 2024.14.4.

## Si no querés compilar

El Release **v0.1.1** incluye `barkley.port` (2024.14.4, con audio) como asset
separado. Descargalo y colocalo en `barkleygaiden/assets/barkley.port`; el ZIP
del port no lo incluye.
