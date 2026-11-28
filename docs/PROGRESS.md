# ETERNA — Development Log

This file records what actually changed and what still needs verification. Dates use YYYY-MM-DD.

## 2026-11-28 — Project direction and repository baseline

### Product decisions
- Target platform narrowed to **Android only**. Desktop is not a supported target.
- Touchscreen-first design is mandatory; two-thumb use is the default assumption.
- Luanti remains the engine and Lua remains the main development language.
- Master roadmap has four stages: Combat Core, Exploration & Progression, Settlements & NPCs, Empires & Story Regions.

### Existing code found in the repository
- Standalone game metadata in game.conf.
- Core mod entry point and modules: nodes, items, player progression and world generation.
- Initial terrain nodes, three biome definitions and glow-crystal ore registration.
- Starter pick, blade, wooden rods and crafting recipes.
- First-join starter inventory grant.
- Basic XP/level progression; mining blocks grants XP.
- Two-line HUD positioned near the upper-left.

### Changes made in this update
- [x] Documented Android-only product scope.
- [x] Added the master roadmap and stage acceptance criteria.
- [x] Added this development log.
- [x] Added a changelog.
- [x] Updated README to remove desktop as a target and describe actual current state.
- [x] Updated game metadata to say Android-only.
- [x] Created GitHub Issues #1–#4 to track the four roadmap stages.
- [x] Added acceptance criteria to Stage 1 so it cannot be marked complete before Android touch-only play is verified.

### Not yet verified
- [ ] Launches successfully on Android.
- [ ] All node/item/biome/ore registrations work in selected Luanti version.
- [ ] Recipes are craftable in a fresh world.
- [ ] Starter inventory and XP persist correctly.
- [ ] HUD is readable and does not overlap native touch controls on target device.
- [ ] Performance is acceptable on a real Android device.

### Current honest status
The repository contains an early code scaffold. It is **not yet a completed playable combat vertical slice**. The first roadmap stage remains in progress and its acceptance gate is not met.

## Update template

### YYYY-MM-DD — Short change title
- Implemented:
- Tested on Android:
- Not tested / known issues:
- Next: