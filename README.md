# Barkley Gaiden — PortMaster

English | [Español](README.es.md)

PortMaster port of **Barkley, Shut Up and Jam: Gaiden** (v1.20) for aarch64
(Anbernic RG DS/RG DS Plus with BananaOS, Anbernic H700).

## BYOG + separate Release asset

This repository **does not include the game data**. The port is **BYOG**
(Bring Your Own Game): the user supplies `barkley.port` (a zip/APK built from the
modern EspoTek GameMaker project with the **2024.14.4** runner) at
`barkleygaiden/assets/barkley.port`.

The release publishes two separate assets:

- `barkleygaiden.zip` — the PortMaster wrapper (launcher, GMLoaderNext, libraries,
  scripts, licenses). **No game data.**
- `barkley.port` — the compiled game data (zip/APK with `game.droid` +
  `libyoyo.so`), as a separate asset.
- `SHA256SUMS` — hashes for both.

This keeps the repository free of game data and avoids GitHub's 100 MiB per-file
limit for the `.port`.

## Repository layout

- `ports/barkleygaiden/` — PortMaster package.
  - `port.json`, `README.md`, `gameinfo.xml`, `screenshot.png`, `cover.png`
  - `Barkley, Shut Up and Jam - Gaiden.sh`
  - `barkleygaiden/`
    - `assets/README.txt` — instructions for supplying `barkley.port`
    - `gmloadernext.aarch64` — loader (2026-07-19 build)
    - `lib/arm64-v8a/` — GMLoaderNext Android libraries + OpenAL Soft
    - `gmloader.json`, `barkleygaiden.gptk`, `saves/`, `license/`
- `docs/BUILD-FREE.md` — how to build `barkley.port` for free with GameMaker Free.
- `LICENSE`, `NOTICE.md`, `CREDITS.md` — licenses and attributions.

## Install

1. Download `barkleygaiden.zip` from the release (or clone this repo) and extract it
   into your Ports folder.
2. Download `barkley.port` from the same release, or build it with
   `docs/BUILD-FREE.md`.
3. Place it at `barkleygaiden/assets/barkley.port`.
4. Launch **Barkley, Shut Up and Jam - Gaiden** from the Ports menu.

On RG DS/BananaOS the Ports folder is usually `/mnt/mmc/Ports`; the launcher uses
`${HM_PORTS_DIR:-/$directory/ports}`.

## Build it yourself (free)

See `docs/BUILD-FREE.md`. The project is built from the modern EspoTek GameMaker
project, not from the original `BarkleyV120.exe`.

**Use the GameMaker 2024.14.4 runtime/toolchain.** The 2026.1 Android runner uses
Oboe/AAudio, which GMLoaderNext does not support, so the game runs without audio.
The 2024.14.4 runner uses the AudioTrack path and works.

Verified:

- The project compiles with the **2024.14.4** toolchain; the `.port` contains
  `game.droid` + the 2024.14.4 `libyoyo.so`.
- Audio was verified on an RG DS with the 2024.14.4 runner.
- A 2026.1 `.port` starts but has **no audio** (dummy device).
- `gm-cli`/Igor with a guest license does **not** work for Android; the free route
  is the **GameMaker Free IDE** (Mobile Exports) with the 2024.14.4 runtime.

Not verified headlessly: signing in with a GameMaker Free account and using
`Build → Package` in the 2024.14.4 IDE. Validate that step with your own free account.

## Controls

| Button | Action |
|--|--|
| D-pad / Left Stick | Move |
| A | Action (Z) |
| B | Cancel (X) |
| X / Start | Start (C) |
| Y | Action (Z) |
| Select + Start | Exit port (PortMaster hotkey) |

The game has an in-game menu for rebinding keyboard keys; the port maps the gamepad
to the default keys with `gptokeyb`.

## Status (v0.1.1)

- **Audio fixed** with the GameMaker 2024.14.4 runner; verified on RG DS/BananaOS.
- The `.port` is built from the 2024.14.4 toolchain. Do not use the 2026.1 runner:
  it falls back to a dummy audio device with GMLoaderNext.
- The game runs on one screen; the second RG DS panel is not used.
- CRT filter is off by default on Mali/1 GB RAM.

## License and credits

- Game and source: **Tales of Game's Studios**, **CC BY-NC 4.0** — attribution
  required, **no commercial use**.
- Decompilation: [sanlor/Barkley1_Original](https://github.com/sanlor/Barkley1_Original).
- Modern GameMaker port: [EspoTek/barkley](https://github.com/EspoTek/barkley).
- Runtime: [GMLoaderNext](https://github.com/JohnnyonFlame/gmloader-next) (GPLv2),
  GameMaker Android runtime (YoYo Games), OpenAL Soft (LGPL).
- Port wrapper/scripts: MIT.
- Third-party characters, trademarks and music remain with their owners. This
  project is not affiliated with or endorsed by them.

See `NOTICE.md`, `CREDITS.md`, `LICENSE` and
`ports/barkleygaiden/barkleygaiden/license/` for full texts.

## Links

- Repository: <https://github.com/AncletoCEO/Barkley-PortMaster>
- Release v0.1.1: <https://github.com/AncletoCEO/Barkley-PortMaster/releases/tag/v0.1.1>
