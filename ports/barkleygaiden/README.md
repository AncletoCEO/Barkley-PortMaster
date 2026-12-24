English | [Español](README.es.md)

## Notes

Port of **Barkley, Shut Up and Jam: Gaiden** (v1.20) for PortMaster (aarch64).

- Original game: Tales of Game's Studios.
- Source preservation/decompilation: `sanlor/Barkley1_Original` and `EspoTek/barkley`.
- Game and source are released under **CC BY-NC 4.0**: attribution required, **no commercial use**.
- Runtime: GMLoaderNext (GPLv2) + the **GameMaker 2024.14.4** Android runner. The
  2026.1 runner uses Oboe/AAudio and has no audio with GMLoaderNext.

This is a **BYOG** (Bring Your Own Game) port: the repository does not include the
game data. You must provide `barkley.port` in `barkleygaiden/assets/`. You can
download it from the repository's **Releases** (separate asset) or build it for
free from the EspoTek GameMaker project — see `docs/BUILD-FREE.md`.

## Controls

| Button | Action |
|--|--|
| D-pad / Left Stick | Move |
| A | Action (Z) |
| B | Cancel (X) |
| X / Start | Start (C) |
| Y | Action (Z) |
| Select + Start | Exit port (PortMaster hotkey) |

The game also has an in-game config menu for rebinding keyboard keys. The port maps the
gamepad to the default keys through `gptokeyb`.

## Install (BYOG)

1. Download `barkleygaiden.zip` from the release (or clone this repo) and extract it
   into your Ports folder.
2. Download the separate `barkley.port` asset from the same release, or build it
   yourself with `docs/BUILD-FREE.md`.
3. Place it at `barkleygaiden/assets/barkley.port`.
4. Launch **Barkley, Shut Up and Jam - Gaiden** from the Ports menu.

The launcher checks for `assets/barkley.port` and shows a message if it is missing.
Tested target: RG DS / RG DS Plus with BananaOS and aarch64 PortMaster. Also intended
for Anbernic H700 devices.

## Known limitations

- Single screen: the game runs on the primary display; the second RG DS panel is not used.
- CRT filter is off by default (Mali / 1 GB RAM); it can be enabled in the in-game settings.
- If the game does not see the gamepad, check `barkleygaiden.gptk` first; the port uses
  `gptokeyb` (keyboard mapping) and `disable_controller=true` in `gmloader.json`.

## License & credits

- **Game and source:** Tales of Game's Studios, released under **CC BY-NC 4.0**
  (attribution, no commercial use). Third-party characters, trademarks and music
  remain with their owners. This port is not affiliated with or endorsed by them.
- **Original game:** Tales of Game's Studios — see `CREDITS.md` for the full
  credits reproduced from the original `ReadMe.txt`.
- **Decompilation:** [sanlor/Barkley1_Original](https://github.com/sanlor/Barkley1_Original).
- **Modern port:** [EspoTek/barkley](https://github.com/EspoTek/barkley),
  commit `00265019bd5c531444ddcf05c31d9607dfa3dadb`.
- **Runtime:** [GMLoaderNext](https://github.com/JohnnyonFlame/gmloader-next)
  (GPLv2); GameMaker Android runtime (YoYo Games); OpenAL Soft (LGPL).
- **Port wrapper/scripts:** MIT (see `license/LICENSE-MIT.txt`).

Full license texts are in `barkleygaiden/license/`; the repository root also has
`LICENSE`, `NOTICE.md` and `CREDITS.md`.

