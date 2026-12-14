# Compilar `barkley.port` gratis (sin licencia paga de GameMaker)

Objetivo: generar el APK Android que el port BYOG necesita en
`barkleygaiden/assets/barkley.port`, usando el proyecto moderno de EspoTek y
**GameMaker Free** (no comercial).

## Qué está verificado y qué no

**Verificado en este entorno:**

- El proyecto `EspoTek/barkley` (`BarkleyV110.yyp`, GameMaker 2026) compila y genera
  un APK Android arm64 con `assets/game.droid` + `lib/arm64-v8a/libyoyo.so`.
- El paso final **Gradle** funciona **sin la licencia de GameMaker**: se movió
  `licence.plist` y `gradlew assembleRelease` terminó con `BUILD SUCCESSFUL`
  (`exit 0`). Ese paso solo necesita Android SDK/JDK.
- El camino `gm-cli`/Igor con **guest license** (sin cuenta) **no** sirve para
  Android: falla con `Permission Error` (Reason Code `0000002A`). No lo uses para
  el flujo gratis.

**No verificado headless:**

- El login con una **cuenta GameMaker Free** y el botón `Build → Package` del IDE.
  GameMaker documenta que Free incluye **Mobile Exports** (Android/iOS), sin
  watermark y para uso no comercial; ese es el camino gratis. La cuenta Free no
  incluye access keys/Igor/CI builds.
- Para validarlo en tu máquina: creá una cuenta Free, iniciá sesión en el IDE y
  seguí los pasos de abajo. Si el IDE llega a `Build → Package → Android`, el
  flujo gratis está confirmado.

## Requisitos

- **GameMaker LTS 2026** con cuenta **Free** (no hace falta Professional).
- **Android Studio 2026.1.2.10** (Quail 2).
- SDK Platform **36**, Build Tools **37.0.0**, Platform Tools **37.0.3+**,
  NDK **30.0.15729638**.
- JDK de Android Studio: `C:\Program Files\Android\Android Studio\jbr`.
- SDK en una ruta corta: `C:\AndroidSDK`.
- Git con `core.longpaths=true` para el upstream de EspoTek.

## Pasos (IDE Free)

1. Crear/iniciar sesión con una cuenta **GameMaker Free** en el IDE.
2. Instalar Android Studio y el SDK/NDK/JDK de los requisitos.
3. Clonar el proyecto:

   ```sh
   git -c core.longpaths=true clone https://github.com/EspoTek/barkley.git
   ```

4. Abrir `barkley_gm2024/BarkleyV110.gmx/BarkleyV110/BarkleyV110.yyp`.
5. `Preferences → Platform Settings → Android`:
   - SDK: `C:/AndroidSDK`
   - NDK: `C:/AndroidSDK/ndk/30.0.15729638`
   - JDK: `C:/Program Files/Android/Android Studio/jbr`
   - Generar un keystore (o importar uno).
6. `Game Options → Android`:
   - Arquitectura **arm64**.
   - Salida **VM** (bytecode), **no YYC**.
   - Compile/Target SDK **36**, Minimum **21**.
   - Gradle **8.13**, plugin **8.13.0**.
   - Texture page **1024×1024**.
7. `Build → Package` / `Create Executable` → **Android APK**.
8. Renombrar el APK a `barkley.port`.
9. Verificar que sea un ZIP con:

   ```text
   lib/arm64-v8a/libyoyo.so
   assets/game.droid
   ```

10. Copiarlo a `barkleygaiden/assets/barkley.port` y lanzar el port.

## Fallback: Gradle manual (verificado sin licencia)

Si el IDE genera el proyecto Gradle pero la firma falla, se puede compilar a mano.
El proyecto queda en:

```text
.gmcache/build-gms2-android-VM/android/Default/
```

Editar `com.company.game/build.gradle`:

```gradle
signingConfigs {
    release {
        storeFile file("C:/AndroidSDK/barkley.keystore")
        storePassword "TU_PASSWORD"
        keyAlias "barkley"
        keyPassword "TU_PASSWORD"
    }
}
```

Compilar (no requiere licencia de GameMaker):

```sh
set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
set ANDROID_HOME=C:\AndroidSDK
set ANDROID_SDK_ROOT=C:\AndroidSDK
gradle\gradlew.bat assembleRelease -x lint
```

Salida:

```text
com.company.game/build/outputs/apk/release/com.company.game-release.apk
```

## Si no querés compilar

El Release del repo incluye `barkley.port` como asset separado. Descargalo y
colocalo en `barkleygaiden/assets/barkley.port`; el ZIP del port no lo incluye.
