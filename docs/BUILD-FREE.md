# Build `barkley.port` for free (no paid GameMaker licence)

English | [Español](BUILD-FREE.es.md)

Goal: generate the Android package that the BYOG port expects at
`barkleygaiden/assets/barkley.port`, using EspoTek's modern project and
**GameMaker Free** (non-commercial).

## IMPORTANT: use GameMaker 2024.14.4, not 2026.1

The 2026.1 Android runner uses **Oboe → AAudio/OpenSL ES**, which GMLoaderNext
does not implement. The result is a dummy audio device: the game runs but there is
**no sound**.

The **2024.14.4** runner works with GMLoaderNext and uses the AudioTrack path.
Use the 2024.14.4 runtime/toolchain for `barkley.port`.

## What is verified

- The `EspoTek/barkley` project compiles with the **2024.14.4** toolchain and
  produces `BarkleyV110.zip` (`game.droid` + OGGs) and `libyoyo.so` (2024.14.4).
- A `.port` assembled from those files runs on an RG DS and **audio works**
  (verified in `log.txt`: `GameMaker v1.0.4.32908`, no dummy-device error).
- A 2026.1 `.port` starts but has **no audio** (`Oboe`, `libaaudio.so` /
  `libOpenSLES.so` missing, fallback to dummy).
- `gm-cli`/Igor with a **guest licence** does **not** work for Android
  (`Permission Error`, Reason Code `0000002A`). Use the **IDE Free**.
- The `.port` itself is a zip with `lib/` + `assets/`; assembling it does not
  require a GameMaker licence.

Not verified headlessly: signing in with a GameMaker Free account and using
`Build → Package` in the 2024.14.4 IDE. Validate that step with your own Free
account.

## Requirements

- **GameMaker 2024.14.4** IDE/runtime with a **Free** account (no Professional
  licence needed). A 2026 LTS IDE may also let you download/select the 2024.14.4
  runtime; if not, install the 2024.14.4 IDE.
- **Android Studio 2026.1.2.10** (Quail 2) or the required version for 2024.14.4.
- SDK Platform **36**, Build Tools **37.0.0**, Platform Tools **37.0.3+**,
  NDK **30.0.15729638**.
- Android Studio JDK: `C:\Program Files\Android\Android Studio\jbr`.
- SDK in a short path: `C:\AndroidSDK`.
- Git with `core.longpaths=true` for the EspoTek upstream.

## Steps (Free IDE, 2024.14.4)

1. Create/sign in to a **GameMaker Free** account in the IDE.
2. Install Android Studio and the SDK/NDK/JDK from the requirements.
3. Clone the project:

   ```sh
   git -c core.longpaths=true clone https://github.com/EspoTek/barkley.git
   ```

4. Open `barkley_gm2024/BarkleyV110.gmx/BarkleyV110/BarkleyV110.yyp`.
5. Select/download the **2024.14.4** runtime/toolchain (not 2026.1).
6. `Preferences → Platform Settings → Android`:
   - SDK: `C:/AndroidSDK`
   - NDK: `C:/AndroidSDK/ndk/30.0.15729638`
   - JDK: `C:/Program Files/Android/Android Studio/jbr`
   - Generate or import a keystore.
7. `Game Options → Android`:
   - Architecture **arm64**.
   - Output **VM** (bytecode), **not YYC**.
   - Compile/Target SDK **36**, Minimum **21**.
   - Gradle **8.13**, plugin **8.13.0**.
   - Texture page **1024×1024**.
8. `Build → Package` / `Create Executable` → **Android APK**.
9. If the APK is produced, rename it to `barkley.port` and verify it contains:

   ```text
   lib/arm64-v8a/libyoyo.so
   assets/game.droid
   ```

   If signing fails with the keystore password (GameMaker stores it encrypted),
   use the manual assembly below.

## Manual `.port` assembly (verified, no licence needed)

The 2024.14.4 build leaves two inputs:

- `BarkleyV110.zip` — the packaged `assets/` (`game.droid` + OGGs).
- `libyoyo.so` — 2024.14.4 runtime:
  `runtimes-gms2/runtime-2024.14.4.268/android/runner/ProjectFiles/src/main/jniLibs/arm64-v8a/libyoyo.so`

Assemble the `.port`:

```sh
mkdir -p port/lib/arm64-v8a port/assets
cp .../runtime-2024.14.4.268/android/runner/ProjectFiles/src/main/jniLibs/arm64-v8a/libyoyo.so port/lib/arm64-v8a/
unzip -o BarkleyV110.zip 'assets/*' -d port
(cd port && zip -r ../barkley.port lib assets)
```

`barkley.port` is a zip; GMLoaderNext loads it. Copy it to
`barkleygaiden/assets/barkley.port`.

A Python version of the same assembly is in the repository history/tools. The
result is ~112 MB and works with the 2024.14.4 runner.

## If you do not want to build

The **v0.1.1** release includes `barkley.port` (2024.14.4, with audio) as a
separate asset. Download it and place it at
`barkleygaiden/assets/barkley.port`; the port ZIP does not include it.
