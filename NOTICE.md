# NOTICE — Third-party attributions

This repository contains a PortMaster wrapper for **Barkley, Shut Up and Jam: Gaiden**
and, in the Ready-to-Run package, a compiled `.port` derived from the modern GameMaker
port. The following components and rights holders are acknowledged.

## Game and source

- **Barkley, Shut Up and Jam: Gaiden** — original game by
  [Tales of Game's Studios](https://www.talesofgames.com/).
- Game and source are declared by the original authors/port as
  **Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC 4.0)**:
  <https://creativecommons.org/licenses/by-nc/4.0/>.
- **No commercial use.** Attribution required. Do not sell or commercially host.
- Third-party characters, trademarks, music and other IP remain the property of
  their respective owners. This project is not affiliated with or endorsed by
  Tales of Game's Studios, the Barkley rights holders, YoYo Games, or PortMaster.

## Decompilation and modern port

- **sanlor/Barkley1_Original** — source preservation/decompilation:
  <https://github.com/sanlor/Barkley1_Original>.
- **EspoTek/barkley** — modern GameMaker 2024/2026 port and compatibility work,
  commit `00265019bd5c531444ddcf05c31d9607dfa3dadb`:
  <https://github.com/EspoTek/barkley>.
- The `.gm6` ground truth and the GameMaker project are derived from that upstream
  work under CC BY-NC 4.0.

## Runtime and packaging

- **GMLoaderNext** by JohnnyOnFlame and contributors — GPLv2:
  <https://github.com/JohnnyonFlame/gmloader-next>.
  The loader binary is distributed under GPLv2; see
  `barkleygaiden/license/LICENSE-GPL-2.0-full.txt` and
  `LICENSE-GMLOADER-NEXT.txt`.
- **GameMaker runtime** (Android runner `libyoyo.so`) — YoYo Games, distributed as
  part of the game under the GameMaker runtime license:
  <https://gamemaker.io/en/legal/gamemaker-runtime-licence-free>.
- **PortMaster** packaging templates and GameMaker port examples
  (`franticdimension`, `Deltarune`) — PortMaster community:
  <https://portmaster.games/>.
- **OpenAL Soft** — `libopenal.so.1` from the PortMaster `openchaos` port; LGPL:
  <https://github.com/kcat/openal-soft>.

## Tools

- Android Studio, Android SDK, NDK, Platform Tools — Google.
- Gradle — Gradle Inc.
- GameMaker 2024.14.4 / LTS 2026 — YoYo Games.

## This wrapper

- PortMaster wrapper, launch scripts, `gmloader.json`, `.gptk`, metadata and docs:
  **MIT** (see `LICENSE` at the repository root and
  `barkleygaiden/license/LICENSE-MIT.txt`).
- The game data and GML source are **not** MIT; they remain CC BY-NC 4.0.

## Full license texts

- `barkleygaiden/license/LICENSE-CC-BY-NC-4.0-full.txt`
- `barkleygaiden/license/LICENSE-GPL-2.0-full.txt`
- `barkleygaiden/license/LICENSE-MIT.txt`
- `barkleygaiden/license/LICENSE-GAMEMAKER-RUNTIME.txt`
- `barkleygaiden/license/LICENSE-GMLOADER-NEXT.txt`
