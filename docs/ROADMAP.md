# ETERNA — Master Roadmap (Android only)

This is the project's source of truth for planned work and completion status. Update it whenever a task is started, completed, postponed or redesigned.

## Product rules
- **Target platform: Android only.** No desktop-specific controls, keyboard/mouse UX, desktop packaging or desktop performance targets.
- **Engine:** Luanti. **Language:** Lua.
- **Primary interaction:** touchscreen, designed for two thumbs.
- Choose and document a minimum supported Luanti/Android version before depending on newer APIs. Verify API availability on the actual Android build.
- Performance first: profile on a real Android device; use conservative texture sizes, bounded active entities and distance-based simulation.
- Code committed to GitHub is not considered tested until launched and checked in Luanti on Android.

## Android UX acceptance rules
- Left thumb: movement joystick.
- Right side: camera look by dragging; action controls must remain reachable without covering the view.
- Large, clearly separated touch targets; avoid tiny controls and dense menus.
- Combat actions should use a small number of contextual buttons and three active ability slots on the HUD.
- Dodge/dash must be a reliable touch action, not depend on a keyboard key.
- Inventory, equipment, map, quests and spell/radial selection need touch-friendly screens with large targets and shallow navigation.
- HUD must not overlap Luanti's movement joystick or action buttons on common phone aspect ratios.
- Default gameplay layout should be landscape unless device testing shows otherwise.
- Do not claim a custom control exists until implemented and tested. Native Luanti touch controls are the current fallback.

## Current repository status (2026-11-28)
### Implemented in code, not yet Android-tested
- [x] Standalone Luanti game metadata (game.conf).
- [x] eterna_core mod entry point and split Lua files.
- [x] Initial terrain node definitions and starter resource.
- [x] Three biome registrations: Verdant Reach, Ashen Highlands, Pale Shores.
- [x] Glow-crystal ore registration.
- [x] Starter pick, blade, wooden rod item definitions and recipes.
- [x] One-time starter inventory grant.
- [x] Basic level/XP metadata; mining a node awards XP.
- [x] Small two-line HUD positioned near the upper-left.
- [x] Repository README and initial project structure.

### Not implemented yet
- [ ] Android installation/launch smoke test and error log review.
- [ ] Real custom textures, icons, models, sounds and animation assets.
- [ ] Dedicated touch combat HUD / three ability slots / radial ability menu.
- [ ] Stamina, dodge/dash, weapon movesets, hit feedback and combat balance.
- [ ] Two ordinary enemy types and their AI.
- [ ] One mini-boss and one handcrafted starter dungeon.
- [ ] Save/load validation for player progression.
- [ ] Performance profiling on a real Android device.

**Important:** the existing scaffold is a starting codebase, not a completed first vertical slice. Some existing recipes, mapgen behavior and placeholder textures still require in-game verification.

---

## Stage 1 — Combat Core (first playable vertical slice)
Goal: a small but complete combat-and-exploration loop that feels good on a touchscreen.

### 1.1 Stabilize the Android build
- [ ] Select and record the minimum Luanti version supported on Android.
- [ ] Install the repository game on an Android device and launch a fresh world.
- [ ] Fix startup errors, missing dependencies and invalid registrations.
- [ ] Verify world creation, joining, leaving, relaunching and persistence.
- [ ] Check the three current biome registrations and crystal ore in generated terrain.
- [ ] Replace unknown texture placeholders with temporary project-owned icons so items are identifiable.

### 1.2 Touchscreen controls and HUD
- [ ] Map real Luanti touch controls available in the chosen Android version.
- [ ] Design a landscape two-thumb layout that avoids native joystick/action controls.
- [ ] Add three large active ability slots.
- [ ] Add a dedicated dodge/dash action reachable by the right thumb.
- [ ] Add contextual attack/interact behavior that does not require keyboard input.
- [ ] Add touch-friendly weapon switching / quick slots.
- [ ] Create touch-friendly inventory and equipment screens.
- [ ] Test on at least two screen sizes or aspect ratios if possible.
- [ ] Ensure buttons do not overlap and can be used while moving the camera.

### 1.3 Player combat foundations
- [ ] Add stamina with clear HUD feedback and regeneration.
- [ ] Implement dodge/dash with cooldown and stamina cost.
- [ ] Implement basic attack timing and weapon-specific attack values.
- [ ] Add hit feedback: sound, particles, short visual reaction and readable damage.
- [ ] Add basic damage, armor/resistance and invulnerability timing rules.
- [ ] Add player defeat/respawn handling that preserves intended progression.
- [ ] Verify all actions can be performed by touch only.

### 1.4 Starter weapons
- [ ] Keep two starter weapon archetypes: field pick and traveler's blade.
- [ ] Give each weapon a clear combat identity and readable stats.
- [ ] Add at least one active move per weapon, with touch-friendly activation.
- [ ] Verify crafting ingredients are obtainable in a fresh world.
- [ ] Balance durability, attack interval and damage through playtesting.

### 1.5 Enemies and first boss encounter
- [ ] Implement two ordinary enemies with distinct behavior and readable attack cues.
- [ ] Add bounded AI updates and distance-based activation for mobile performance.
- [ ] Implement one mini-boss with clearly telegraphed attacks and at least two behavior phases.
- [ ] Make attack warnings readable on a small screen.
- [ ] Add rewards and XP for defeating enemies/boss.
- [ ] Test combat performance and touch accuracy on Android.

### 1.6 Starter dungeon and completion gate
- [ ] Build one small handcrafted dungeon with entrance, combat rooms, reward room and boss arena.
- [ ] Add basic loot/reward placement and a reason to return.
- [ ] Verify the dungeon can be completed using only touchscreen controls.
- [ ] Test fresh-world progression from spawn to dungeon completion.
- [ ] Record known bugs and measured performance.

**Stage 1 is complete only when** a player can install/run ETERNA on Android, move and fight entirely by touch, defeat two enemy types and the mini-boss, complete the starter dungeon, and retain progress after restarting.

---

## Stage 2 — Exploration and Progression
Goal: expand the world and give exploration long-term rewards.
- [ ] Add asynchronous map generation only after profiling shows synchronous generation is a real bottleneck; verify exact APIs in the chosen Luanti version.
- [ ] Evaluate VoxelManip and IPC for heavy generation; do not assume API names or behavior without a test.
- [ ] Expand to 4–5 distinctive biomes.
- [ ] Add modular ruins and a reusable dungeon-room/jigsaw generator.
- [ ] Add equipment slots and equipment screen.
- [ ] Add modular weapon crafting: blade/material, handle and rune slot.
- [ ] Add runes with distinct effects.
- [ ] Add alchemy and elemental consumables.
- [ ] Add Constellation progression: Smith (armor/durability/carry/building), Storm (critical/movement/stamina/dodge), Astral (mana/cooldowns/elements), Crown (settlement income/guards/discounts/companions).
- [ ] Add elemental interactions: oil/resin + fire; water + lightning; water + ice; poison + fire.
- [ ] Add the Eternal Rings world layout:
  - Awakening Lands, radius 0–1,200 blocks: safe start, ruined fort, first faction and first story boss.
  - Story Ring, radius 1,200–5,500 blocks: guaranteed directional story regions and navigation clues.
  - Outer Wilds, beyond 5,500 blocks: procedural endgame, stronger enemies, rare resources and roaming world bosses.
- [ ] Add region navigation through quest compass / ancient maps so story areas are discoverable.
- [ ] Plan layered world regions (surface, deep underground, sky and abyss) only after vertical-world performance and navigation are tested.

### Candidate story regions
- [ ] Mirror Salt Flats / Chrono Desert: chrono-obelisks restore nearby ruins temporarily.
- [ ] Crown of the Giant Tree: elevated settlements and canopy traversal.
- [ ] Frozen Armada: frozen sea and multi-level ship dungeons.
- [ ] Ash-Kar Forges: industrial volcanic canyons, repaired rail routes and factory citadel.

### Candidate biome backlog
- [ ] Glassgrass Steppes.
- [ ] Phosphorescent Mire.
- [ ] Leviathan Graveyard.
- [ ] Boiling Geyser Terraces.
- [ ] Magnetic Chasm.
- [ ] Ashen Fields of Oblivion.

---

## Stage 3 — Settlements and NPCs
Goal: make building useful and create the first living settlement.
- [ ] Add settlement heart/banner with a defined claim radius and upgrade path.
- [ ] Add building marker/blueprint registration.
- [ ] Detect four basic building types: House, Farm, Forge, Storage.
- [ ] Keep building scans bounded and event-driven; avoid constant large-area scans.
- [ ] Add five initial resident roles with simple daily schedules.
- [ ] Add a settlement storage/inventory abstraction.
- [ ] Add the first AI faction and reputation.
- [ ] Add an accessible quest board and NPC dialogue UI.
- [ ] Add abstract simulation for distant settlements and caravans; materialize NPC entities only near the player.
- [ ] Add architect blueprints and optional NPC construction as a later sub-feature.
- [ ] Add structures: Adventurers' Tavern, Aether Beacon, Trade Office/Caravan Stables, Watchtowers, Survey Astrolabe, Academy/Alchemy Garden.

---

## Stage 4 — Empires, Story Regions and World Bosses
Goal: turn settlements into a reactive world with factions, diplomacy and major story arcs.
- [ ] Add Salt Coast Trade League.
- [ ] Add Deep Anvil Brotherhood.
- [ ] Add Living Crown Circle.
- [ ] Add Ash Legion.
- [ ] Add diplomacy, reputation, alliances, tribute and faction conflict.
- [ ] Add regional supply/demand and trade-route pricing.
- [ ] Add caravans and route threats that affect settlement stock and quests.
- [ ] Add dynamic world events and a persistent Chronicle of Eterna.
- [ ] Add 3–4 major story regions with unique bosses.
- [ ] Add world bosses, including Kragul, the Walking Bastion, only after entity and performance systems are robust.
- [ ] Add Sky Astral and Rift Abyss vertical layers.
- [ ] Add persistent named NPC/companion/boss identity only after verifying GUID API availability in the chosen Luanti version.
- [ ] Add advanced procedural dungeons with modular rooms, traps and branching NPC quest outcomes.

### Creature and boss idea backlog
- [ ] Orecrab Mimic.
- [ ] Void Lantern-Bearer.
- [ ] Symbiont Shellback.
- [ ] Ash Pilgrims.
- [ ] Aether Ray mount/transport.
- [ ] Astral Mirror Double.
- [ ] Architect of Dust.
- [ ] Mother Mycelia.
- [ ] Seraph of the Rift.
- [ ] Kragul, the Walking Bastion.

## Technical and performance backlog
- [ ] Establish a reproducible Android test checklist and device profile.
- [ ] Keep block textures mostly 16×16 or 32×32 unless profiling supports larger assets.
- [ ] Use texture atlases / shared materials where practical.
- [ ] Cap active creature count and AI tick rate.
- [ ] Simulate distant settlements as data, not continuously loaded entities.
- [ ] Prefer node timers / targeted updates over broad global ABM loops where appropriate.
- [ ] Profile mapgen, entity updates, particles, HUD and formspecs on device.
- [ ] Use glTF and multi-track animation only after verifying Android renderer/version support.
- [ ] Keep a compatibility note for every newer Luanti API used.

## Workflow rules
1. Before coding a feature, add or update its checkbox here.
2. After coding, mark it implemented, not tested.
3. Only mark a task tested after an Android in-game check.
4. Record bugs and decisions in docs/PROGRESS.md.
5. Add a dated entry to CHANGELOG.md for meaningful repository changes.
6. Keep commits small and descriptive.
7. Update README when installation, controls or current capabilities change.