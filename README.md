# Digimon World Reloaded en Linux

Scripts para jugar [Digimon World Reloaded](https://ko-fi.com/digibaguette) (fan remaster de Digibaguette) en Linux
usando el Proton que ya trae Steam. Este repo no incluye el juego, el instalador ni el disco original.

El instalador es un Inno Setup de Windows y el launcher está hecho con Godot. Instalador y launcher abren bajo
Proton 10.0 (Garuda Linux, KDE Wayland, RTX 3080). El juego exige Vulkan, que Proton resuelve con DXVK/VKD3D.

## Qué necesitás

- Steam con algún Proton instalado (Proton 10.0, Proton Hotfix o GE-Proton en `compatibilitytools.d`).
- El instalador `DigimonWorldReloaded-Setup.exe`, que se baja del canal #announcements del Discord del proyecto.
- Tu propia copia de Digimon World USA (SLUS-01032) en `.bin` + `.cue`. SHA-1 del `.bin`:
  `5611645da66183e30d11fb6c11a2784ff47e1fdb`.

## Uso

```bash
# 1. Instalar el launcher en un prefix propio (~/Games/digimon-world-reloaded)
scripts/install.sh ~/Descargas/DigimonWorldReloaded-Setup.exe

# 2. (opcional) Si tu disco es .chd, convertirlo a bin/cue y verificar el hash
scripts/chd-to-bincue.sh "Digimon World (USA).chd"

# 3. Abrir el launcher, apretar INSTALL (baja ~1.4 GB) y elegir el .cue
scripts/launch.sh

# 4. (opcional) Acceso en el menú de aplicaciones
scripts/install-desktop-entry.sh
```

Variables opcionales: `DWR_HOME` (prefix), `STEAM_ROOT`, `PROTON_DIR` (ej. una carpeta de GE-Proton).

## Datos

- Partidas: `~/Games/digimon-world-reloaded/pfx/drive_c/users/steamuser/AppData/Roaming/Digimon World Reloaded/saves`
- Controles y ajustes: Esc o F1 en el juego. Reporte de bug: F3 o click en el stick izquierdo.

## Notas

- `chdman` viene en el paquete `mame-tools`. Si no querés instalarlo, `pacman -Sp mame-tools` da la URL y alcanza con
  extraer el paquete en una carpeta temporal y usar el binario con `LD_LIBRARY_PATH=usr/lib`.
- Proyecto no oficial, sin relación con Bandai Namco.
