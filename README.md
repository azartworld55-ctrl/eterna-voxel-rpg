# ETERNA — Worlds Beyond

**An expansive voxel RPG built with Luanti.**

> An endless world. Thousands of stories. Entire civilizations.

ETERNA is an original voxel role-playing game project. Its long-term direction includes exploration, handcrafted story regions, character progression, creatures and bosses, NPCs, settlements, factions and an evolving economy.

## First playable foundation

This repository contains the first-stage game foundation:

- A standalone Luanti game definition.
- A modular core mod, split into nodes, items, player progression and world generation.
- Three initial biome definitions: a temperate reach, ashen highlands and pale shores.
- A one-time starter kit with a pick, blade and wooden rods.
- Craftable starter equipment and underground glow-crystal deposits.
- A level/experience system: mining blocks grants experience.
- A compact two-line HUD placed in the upper-left corner.
- Mobile-conscious UI: the HUD stays away from the lower screen where Luanti touch controls normally sit. ETERNA does not replace the engine touch controls.

## Run the game

1. Install Luanti from https://www.luanti.org/downloads/
2. Download this repository as a ZIP.
3. Extract it so game.conf is directly inside the eterna game folder.
4. Copy the eterna folder into Luanti's games directory.
5. Launch Luanti, select ETERNA, create a world and start playing.

The exact games directory depends on the device and installation. On Android, use Luanti's content and file-management options where available.

## Controls

ETERNA uses Luanti's native controls for reliable touch support:

- Move: on-screen joystick.
- Look: drag on the view area.
- Jump: on-screen jump button.
- Mine / attack: on-screen punch control.
- Place / use: on-screen place control.
- Inventory and crafting: open the inventory button.

On devices with a keyboard, the default Luanti keyboard bindings also work. A Bluetooth keyboard or controller may be supported depending on the device and Luanti version.

**Mobile design rule:** important HUD elements must not cover the lower-left movement joystick or lower-right action buttons. Future menus will use large touch targets, short labels and minimal nested screens.

## Project structure

    eterna/
    ├── game.conf
    └── mods/
        └── eterna_core/
            ├── mod.conf
            ├── init.lua
            ├── nodes.lua
            ├── items.lua
            ├── player.lua
            └── worldgen.lua

## Current limitations

This is the foundation, not the finished RPG. Initial textures are temporary engine placeholders. Biomes are registered, but the world still depends on Luanti's selected mapgen and biome distribution. There are no quests, NPCs, bosses, settlements or custom touch-menu screens yet; those belong to later stages. The code has been added to the repository but still needs an in-game smoke test on Luanti/Android.

## Development

- Engine: Luanti
- Language: Lua
- Target platforms: Android and desktop
- Design priority: mobile usability and performance

## License

See LICENSE.
