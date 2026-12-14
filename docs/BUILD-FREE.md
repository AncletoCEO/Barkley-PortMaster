# Build `barkley.port` for free (no paid GameMaker licence)

English | [Español](BUILD-FREE.es.md)

Goal: generate the Android APK that the BYOG port expects at
`barkleygaiden/assets/barkley.port`, using EspoTek's modern project and
**GameMaker Free** (non-commercial).

## What is verified and what is not

**Verified in this environment:**

- The `EspoTek/barkley` project (`BarkleyV110.yyp`, GameMaker 2026) compiles and
  produces an Android arm64 APK with `assets/game.droid` +
  `lib/arm64-v8a/libyoyo.so`.
- The final **Gradle** step works **without a GameMaker licence**: the
  `licence.plist` was moved aside and `gradlew assembleRelease` finished with
  `BUILD SUCCESSFUL` (`exit 0`). That step only needs the Android SDK/JDK.
- `gm-cli`/Igor with a **guest licence** (no account) does **not** work for
  Android: it fails with `Permission Error` (Reason Code `0000002A`). Do not use it
  for the free path.

**Not verified headlessly:**

- Signing in with a **GameMaker Free account** and using `Build → Package` in the
  IDE. GameMaker documents that Free includes **Mobile Exports** (Android/iOS),
  with no watermark and for non-commercial use; that is the free route. Free does
  not include access keys/Igor/CI builds.
- To validate it on your machine: create a Free account, sign in to the IDE and
  follow the steps below. If the IDE reaches `Build → Package → Android`, the free
  path is confirmed.

## Requirements

- **GameMaker LTS 2026** with a **Free** account (no Professional licence needed).
- **Android Studio 2026.1.2.10** (Quail 2).
- SDK Platform **36**, Build Tools **37.0.0**, Platform Tools **37.0.3+**,
  NDK **30.0.15729638**.
- Android Studio JDK: `C:\Program Files\Android\Android Studio\jbr`.
- SDK in a short path: `C:\AndroidSDK`.
- Git with `core.longpaths=true` for the EspoTek upstream.

## Steps (Free IDE)

1. Create/sign in to a **GameMaker Free** account in the IDE.
2. Install Android Studio and the SDK/NDK/JDK from the requirements.
3. Clone the project:

   ```sh
   git -c core.longpaths=true clone https://github.com/EspoTek/barkley.git
   ```

4. Open `barkley_gm2024/BarkleyV110.gmx/BarkleyV110/BarkleyV110.yyp`.
5. `Preferences → Platform Settings → Android`:
   - SDK: `C:/AndroidSDK`
   - NDK: `C:/AndroidSDK/ndk/30.0.15729638`
   - JDK: `C:/Program Files/Android/Android Studio/jbr`
   - Generate or import a keystore.
6. `Game Options → Android`:
   - Architecture **arm64**.
   - Output **VM** (bytecode), **not YYC**.
   - Compile/Target SDK **36**, Minimum **21**.
   - Gradle **8.13**, plugin **8.13.0**.
   - Texture page **1024×1024**.
7. `Build → Package` / `Create Executable` → **Android APK**.
8. Rename the APK to `barkley.port`.
9. Verify it is a ZIP containing:

   ```text
   lib/arm64-v8a/libyoyo.so
   assets/game.droid
   ```

10. Copy it to `barkleygaiden/assets/barkley.port` and launch the port.

## Fallback: manual Gradle (verified without a licence)

If the IDE generates the Gradle project but signing fails, build it manually.
The generated project lives at:

```text
.gmcache/build-gms2-android-VM/android/Default/
```

Edit `com.company.game/build.gradle`:

```gradle
signingConfigs {
    release {
        storeFile file("C:/AndroidSDK/barkley.keystore")
        storePassword "YOUR_PASSWORD"
        keyAlias "barkley"
        keyPassword "YOUR_PASSWORD"
    }
}
```

Build (does not require a GameMaker licence):

```sh
set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
set ANDROID_HOME=C:\AndroidSDK
set ANDROID_SDK_ROOT=C:\AndroidSDK
gradle\gradlew.bat assembleRelease -x lint
```

Output:

```text
com.company.game/build/outputs/apk/release/com.company.game-release.apk
```

## If you do not want to build

The repository Release includes `barkley.port` as a separate asset. Download it
and place it at `barkleygaiden/assets/barkley.port`; the port ZIP does not include
it.
