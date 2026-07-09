# fd-cayoperico

**MLO map bundle for FiveM**  Cayo Perico and a curated set of enterable interiors, packaged as a single map resource with elevators, entity-set door control, IPL activation, and patch loading.

- **Author:** Forge Development
- **Description by:** Sangam King
- **Version:** 1.0

---

## Overview

`fd-cayoperico` streams a collection of MLOs / interiors and the supporting map data (timecycles, doortuning, heightmap, audio door game data) needed to run them cleanly. Interiors are toggled through entity sets, floors are connected with configurable elevators, and per-map patches keep everything compatible with other resources.

## Included MLOs / Interiors

| Interior | Notes |
|----------|-------|
| Cayo Perico | Heist island map data |
| Pearl's Resort | Resort interior |
| V Hotel | Hotel interior |
| Jurassic Jackpot | Casino-style interior + elevator |
| Fleeca Banks | Bank interiors |
| Laundromats | Multiple locations (Paleto, Davis, Banyon Canyon) |
| MRPD | Police department + elevator |
| Pillbox MD | Hospital + elevator |
| Peak Towers Apartments | Apartments + elevator |

**Elevators:** Alden Tes, Jurassic Jackpot, MRPD, Opium Nights, Peak Towers, Pillbox MD, Tropical Heights, VMC.

## Installation

1. Drop the `fd-cayoperico` folder into your server `resources` directory (e.g. inside a `[maps]` category folder).
2. Add to your `server.cfg`:
   ```cfg
   ensure fd-cayoperico
   ```
3. Ensure the required builds are met (see below), then restart the server.

## Requirements

- **Server build:** 4960 or higher
- **Game build:** 2545 or higher
- Asset packs enabled (`/assetpacks`)

## Configuration

Edit [`config.lua`](config.lua):

| Option | Description |
|--------|-------------|
| `Config.Debug` | Enable debug prints |
| `Config.ElevatorsEnabled` | Master toggle for all elevator logic (markers, blips, menus) |
| `Config.Locale` | Default locale for elevator menus and prompts (`en`, `de`, …) |
| `Config.CustomHelpNotify` | Custom help-notify function, or `nil` for default |
| `Config.EntitySets` | Per-interior entity-set / door state configuration |

## Structure

```
fd-cayoperico/
├── client/        Elevator, IPL, entity-set, privacy-glass, volume logic
├── server/        Patch loader + resource monitoring
├── elevators/     Per-interior elevator definitions
├── entitysets/    Per-interior entity-set (door) definitions
├── patches/       Per-map compatibility patches
├── src/           Menu (RageMenu) UI + keybinds
├── config.lua     Main configuration
└── fxmanifest.lua Resource manifest
```

## Credits

- Map data and interiors bundled per original authors (see `patches/` for per-map attribution).
- Packaging & maintenance: **Forge Development**
- Description: **ALL LICENSE OF THIS IS WITH FD**

---

*Made by Forge Development.*
