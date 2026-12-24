#!/bin/bash

XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/mnt/ports/PortMaster/" ]; then
  controlfolder="/mnt/ports/PortMaster"
elif [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source "$controlfolder/control.txt"
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

GAMEDIR="${HM_PORTS_DIR:-/$directory/ports}/barkleygaiden"
cd "$GAMEDIR"
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1

if [ ! -f "$GAMEDIR/assets/barkley.port" ]; then
  if command -v pm_message >/dev/null 2>&1; then
    pm_message "Falta barkley.port. Coloca tu APK en barkleygaiden/assets/barkley.port"
  else
    echo "Falta barkley.port. Coloca tu APK en barkleygaiden/assets/barkley.port"
  fi
  echo "Missing required game data: assets/barkley.port" >&2
  sleep 5
  exit 1
fi

$ESUDO chmod +x "$GAMEDIR/gmloadernext.aarch64"
export LD_LIBRARY_PATH="$GAMEDIR/lib/arm64-v8a:$GAMEDIR/lib:$GAMEDIR/libs:/usr/lib:$LD_LIBRARY_PATH"
export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
# BananaOS has no sound server: force ALSA for OpenAL/SDL
export ALSOFT_DRIVERS=alsa
export SDL_AUDIODRIVER=alsa

$GPTOKEYB "gmloadernext.aarch64" -c "barkleygaiden.gptk" &
pm_platform_helper "$GAMEDIR/gmloadernext.aarch64" >/dev/null
./gmloadernext.aarch64 -c gmloader.json

pm_finish
