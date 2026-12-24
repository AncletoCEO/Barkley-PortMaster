[English](README.md) | Español

## Notas

Port de **Barkley, Shut Up and Jam: Gaiden** (v1.20) para PortMaster (aarch64).

- Juego original: Tales of Game's Studios.
- Preservación/decompilación: `sanlor/Barkley1_Original` y `EspoTek/barkley`.
- Juego y fuente bajo **CC BY-NC 4.0**: atribución obligatoria, **sin uso comercial**.
- Runtime: GMLoaderNext (GPLv2) + el runner Android de **GameMaker 2024.14.4**. El
  runner 2026.1 usa Oboe/AAudio y no tiene audio con GMLoaderNext.

Este es un port **BYOG** (Bring Your Own Game): el repositorio no incluye los datos
del juego. Tenés que aportar `barkley.port` en `barkleygaiden/assets/`. Podés
descargarlo de los **Releases** del repo (asset separado) o compilarlo gratis desde
el proyecto GameMaker de EspoTek — ver `docs/BUILD-FREE.es.md`.

## Controles

| Botón | Acción |
|--|--|
| D-pad / Stick izquierdo | Mover |
| A | Acción (Z) |
| B | Cancelar (X) |
| X / Start | Start (C) |
| Y | Acción (Z) |
| Select + Start | Salir del port (hotkey de PortMaster) |

El juego también tiene un menú para reasignar teclas. El port mapea el gamepad a las
teclas por defecto con `gptokeyb`.

## Instalar (BYOG)

1. Descargar `barkleygaiden.zip` del Release (o clonar este repo) y descomprimirlo
   en la carpeta de Ports.
2. Descargar el asset separado `barkley.port` del mismo Release, o compilarlo con
   `docs/BUILD-FREE.es.md`.
3. Colocarlo en `barkleygaiden/assets/barkley.port`.
4. Lanzar **Barkley, Shut Up and Jam - Gaiden** desde Ports.

El launcher verifica `assets/barkley.port` y muestra un mensaje si falta.
Target probado: RG DS / RG DS Plus con BananaOS y PortMaster aarch64. También
pensado para dispositivos Anbernic H700.

## Limitaciones conocidas

- Una sola pantalla: el juego corre en el display principal; el segundo panel del
  RG DS no se usa.
- El filtro CRT está apagado por defecto (Mali / 1 GB RAM); se puede activar en las
  opciones del juego.
- Si el juego no detecta el gamepad, revisá `barkleygaiden.gptk`; el port usa
  `gptokeyb` (mapeo a teclado) y `disable_controller=true` en `gmloader.json`.

## Licencia y créditos

- **Juego y fuente:** Tales of Game's Studios, bajo **CC BY-NC 4.0**
  (atribución, sin uso comercial). Personajes, marcas y música de terceros siguen
  siendo de sus dueños. Este port no está afiliado ni respaldado por ellos.
- **Juego original:** Tales of Game's Studios — ver `CREDITS.md` para los créditos
  completos reproducidos del `ReadMe.txt` original.
- **Decompilación:** [sanlor/Barkley1_Original](https://github.com/sanlor/Barkley1_Original).
- **Port moderno:** [EspoTek/barkley](https://github.com/EspoTek/barkley),
  commit `00265019bd5c531444ddcf05c31d9607dfa3dadb`.
- **Runtime:** [GMLoaderNext](https://github.com/JohnnyonFlame/gmloader-next)
  (GPLv2); GameMaker Android runtime (YoYo Games); OpenAL Soft (LGPL).
- **Wrapper/scripts:** MIT (ver `license/LICENSE-MIT.txt`).

Los textos completos están en `barkleygaiden/license/`; la raíz del repo también
tiene `LICENSE`, `NOTICE.md` y `CREDITS.md`.
