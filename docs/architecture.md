# KOTOR Mod Project Architecture

## IP/Content Separation Model

This project enforces a strict separation between engine-layer (IP-agnostic) and content-layer (IP-specific) assets from day one. This enables:

1. **MIT licensing** of all engine-layer code and assets
2. **IP swapping** -- replacing Star Wars content with original fiction
3. **Clean legal boundaries** for open-source distribution

## File Naming Convention

Every file uses the `zz_` prefix with a layer tag:

| Prefix | Layer | License | Description |
|--------|-------|---------|-------------|
| `zz_e_*` | Engine | MIT | IP-agnostic: combat logic, spawn utils, quest state machines, walkmeshes, generic geometry |
| `zz_sw_*` | Star Wars Content | Non-redistributable | IP-encumbered: dialogue text, lore names, SW-themed textures, faction references |
| `zz_xx_*` | Replacement IP | MIT | Non-SW content that swaps in for `zz_sw_*` files |

## Project Structure

```
kotor-mod-project/
  src/
    scripts/engine/       # IP-agnostic NWScript utilities (zz_e_*)
    scripts/content/      # SW-specific script hooks (zz_sw_*)
    dialogs/engine/       # Dialog tree structures (zz_e_*)
    dialogs/content/      # SW dialog text (zz_sw_*)
    items/engine/         # Generic stat blocks (zz_e_*)
    items/content/        # SW-themed items (zz_sw_*)
    areas/engine/         # Layouts, walkmeshes (zz_e_*)
    areas/content/        # SW textures, ambient sounds (zz_sw_*)
    creatures/engine/     # AI scripts, stat blocks (zz_e_*)
    creatures/content/    # SW appearances, names (zz_sw_*)
    quests/engine/        # State machines, reward logic (zz_e_*)
    quests/content/       # SW narrative, journal text (zz_sw_*)
  build/                  # Compiled .ncs, packaged .mod files
  dist/tslpatchdata/      # TSLPatcher distribution configs
  tools/                  # Local tool installs (gitignored)
  docs/                   # Documentation
  assets/blender/         # Blender projects (Phase 6+)
```

## Key KOTOR File Formats

### Binary (GFF-based, tracked via Git LFS)
- `.uti` -- Item blueprints (BaseItem, ModelVariation, Cost, PropertiesList)
- `.utc` -- Creature blueprints (appearance, stats, scripts, equipment)
- `.utp` -- Placeable blueprints (containers, terminals, decorations)
- `.utm` -- Merchant/store inventories
- `.dlg` -- Dialog trees (EntryList/ReplyList graph with conditional scripts)
- `.are` -- Area properties (lighting, fog, ambient sound)
- `.git` -- Placed instances (creatures, doors, triggers, waypoints, placeables)
- `.ifo` -- Module metadata (entry position, area list)
- `.wok` -- Walkmesh (collision/pathfinding data)
- `.mdl/.mdx` -- 3D model data
- `.mod/.erf/.rim` -- Module/resource archive packages
- `.tga` -- Textures
- `.ncs` -- Compiled NWScript bytecode

### Text (tracked normally in Git)
- `.nss` -- NWScript source code
- `.2da` -- Two-dimensional array data (tab-separated tables)
- `.lyt` -- Room layout (room model names + positions)
- `.vis` -- Room visibility graph

## Module File Anatomy

A KOTOR module (`.mod` or `.rim`) contains:
- `.ifo` -- Module metadata: entry position, area list, script references
- `.are` -- Area properties: lighting color/intensity, fog, ambient sound scheme
- `.git` -- All placed objects: creatures, doors, triggers, waypoints, placeables, sounds
- `.lyt` -- Room layout: text file listing room model names and their XYZ positions
- `.vis` -- Room visibility: text file defining which rooms can see which other rooms
- `.wok` -- Walkmesh: binary pathfinding/collision mesh (material 7 = walkable floor)

## NWScript Architecture

- C-like language, no structs/pointers/classes
- Event-driven: `main()` for actions, `StartingConditional()` for dialog conditions
- State stored as named key-value pairs: `GetGlobalNumber`/`SetGlobalNumber` (persistent), `GetLocalBoolean`/`SetLocalBoolean` (per-object)
- Types: `int`, `float`, `string`, `object`, `vector`, `effect`, `location`
- Compilation: `.nss` -> `.ncs` via `nwnnsscomp`

## DLG (Dialog) Structure

```
EntryList[] -- NPC speech nodes
  -> RepliesList[] links (with Active conditional script per link)
ReplyList[] -- PC speech nodes
  -> EntriesList[] links (with Active conditional script per link)
Each node: Text (StrRef or inline), Script (fires on activation), Listener, Speaker
```

A directed graph with conditional edge activation. Condition scripts return TRUE/FALSE via `StartingConditional()` to show/hide dialog options.

## Build Pipeline

1. Write `.nss` scripts in `src/scripts/`
2. Compile to `.ncs` with `nwnnsscomp` -> output to `build/`
3. Create/edit GFF resources with K-GFF or Holocron Toolset
4. Package module with ERFEdit -> `build/zz_m01aa.mod`
5. Build TSLPatcher installer in `dist/tslpatchdata/`
6. Test: copy to KOTOR Override/modules folder, launch game

## TSLPatcher Distribution

The mod is distributed via TSLPatcher, which:
- Patches `dialog.tlk` to add custom string entries (non-destructive)
- Merges rows into `.2da` files (non-destructive)
- Merges entries into `global.jrl` (journal)
- Copies `.mod` files to `modules/`
- Copies Override files to `Override/`
- Generates `changes.ini` config to drive all operations

## Testing Strategy

| Phase | Test Method |
|-------|-------------|
| 0 | Extract -> edit -> Override -> `giveitem` -> verify |
| 1 | `giveitem zz_e_sword_01` -> check stats |
| 2 | Walk into trigger -> floating text / item grant |
| 3 | `warp zz_m01aa` -> module loads, doors work |
| 4 | Talk to NPC -> all branches work, journal updates |
| 5 | Full playthrough: Ebon Hawk -> derelict -> quest -> return |
| 6 | Custom geometry renders, walkmesh works |
| 7 | Full playthrough with zero SW references |
