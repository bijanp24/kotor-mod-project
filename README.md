# KOTOR Mod Project

A modding framework for **Star Wars: Knights of the Old Republic** (KOTOR 1) with strict IP/content separation, designed to produce a DLC-style scenario mod and eventually pivot the engine-layer code into a standalone MIT-licensed open-source project.

## Project Status

**Current Phase:** Design complete, ready for build phase

- ✅ 40 NWScript source files (engine utilities + content scripts)
- ✅ JSON blueprints for all items, creatures, dialogs, and areas
- ✅ Comprehensive documentation and guides
- ✅ Build automation scripts
- ⏳ Script compilation (requires nwnnsscomp installation)
- ⏳ Binary GFF asset generation (.uti, .utc, .dlg files)
- ⏳ Module packaging (zz_m01aa.mod)
- ⏳ 3D assets (using vanilla geometry as placeholder)
- ⏳ TSLPatcher installer configuration

**Next Step:** Install nwnnsscomp compiler and run `python scripts/kotor_compile.py`

## Quick Start

### Prerequisites

- **KOTOR 1** installed (Steam or GOG)
- **Git LFS** installed (`git lfs install`)
- Modding tools installed to `C:\KotOR-Tools\` (see [Tool Setup](#tool-setup))

### Clone & Setup

```bash
git clone https://github.com/bijanp24/kotor-mod-project.git
cd kotor-mod-project
git lfs pull
```

### Console Access

The project expects cheats enabled in your KOTOR installation. Add to `swkotor.ini` under `[Game Options]`:

```ini
EnableCheats=1
```

Key console commands (open console with `` ` `` key):

| Command | Purpose |
|---------|---------|
| `warp zz_m01aa` | Load the custom module |
| `giveitem zz_e_sword_01` | Give yourself a custom item |
| `setglobalnumber ZZ_DERA_STATE 10` | Set quest state |
| `whereami` | Show current module/coordinates |
| `heal` | Full heal party |
| `invulnerability` | Toggle god mode |

## Architecture: IP/Content Separation

Every file uses a `zz_` prefix with a layer tag:

| Prefix | Layer | License | Description |
|--------|-------|---------|-------------|
| `zz_e_*` | **Engine** | MIT | IP-agnostic: combat logic, spawn utilities, quest state machines, walkmeshes |
| `zz_sw_*` | **Star Wars Content** | Non-redistributable | IP-encumbered: dialogue text, lore names, SW-themed textures, faction references |
| `zz_xx_*` | **Replacement IP** | MIT | Non-SW content that swaps in for `zz_sw_*` files |

This separation is enforced from day one so that all engine-layer code can be MIT-licensed and the Star Wars content can be cleanly swapped out for original fiction.

## Project Structure

```
kotor-mod-project/
  src/
    scripts/engine/       # IP-agnostic NWScript utilities (zz_e_*)
    scripts/content/      # SW + replacement IP script hooks (zz_sw_*, zz_xx_*)
    dialogs/engine/       # Dialog tree structures
    dialogs/content/      # Dialog text (SW and replacement versions)
    items/engine/         # Generic stat blocks (JSON blueprints)
    items/content/        # SW-themed / replacement items
    areas/engine/         # Layouts, walkmeshes, module definitions
    areas/content/        # SW textures, ambient sounds
    creatures/engine/     # AI scripts, stat blocks
    creatures/content/    # SW / replacement appearances and names
    quests/engine/        # State machines, reward logic
    quests/content/       # SW / replacement narrative and journal text
  build/                  # Compiled .ncs, packaged .mod files
  dist/tslpatchdata/      # TSLPatcher distribution configs
  tools/                  # Local tool installs (gitignored)
  docs/                   # Architecture docs, IP audit, setting bible
  assets/blender/         # Blender projects (Phase 6+)
```

## Docs

- `docs/getting-started.md` -- End-to-end setup + first item/script
- `docs/writer-campaign-guide.md` -- Verbose writer-first guide (D20/campaign design framing, minimal coding assumptions)
- `docs/architecture.md` -- System overview and IP/content separation
- `docs/scenario-guide.md` -- How to build a new scenario module
- `docs/class-progression.md` -- How to change classes and level progression
- `docs/2da-editing.md` -- How to edit and distribute 2DA tables

## Tool Setup

Install these to `C:\KotOR-Tools\`:

| Tool | Purpose | Source |
|------|---------|--------|
| KotOR Tool | Asset browser/extractor, 2DA editor | deadlystream.com |
| Holocron Toolset | Modern all-in-one alternative | deadlystream.com |
| K-GFF | GFF resource editor (.utc, .uti, .utp, .dlg, .are, .git, .ifo) | deadlystream.com |
| DLG Editor | Visual dialog tree editor | deadlystream.com |
| KotOR Scripting Tool | NWScript IDE with compiler (nwnnsscomp) | deadlystream.com / GitHub |
| ERFEdit | ERF/RIM/MOD packer/unpacker | deadlystream.com |
| TSLPatcher + TLKEd | Mod installer framework + string table editor | deadlystream.com |
| JRLEdit | Quest journal editor | deadlystream.com |

## The Scenario: "The Derelict"

A complete DLC-style side quest in the style of KOTOR's Yavin Station:

- **Premise:** A drifting frigate with an old guardian droid protecting its cargo. Trade, persuade, or fight for salvage. Pirate ambush mid-game.
- **Module:** `zz_m01aa` -- 3 rooms (airlock, cargo bay, hidden chamber)
- **Quest:** 5-state progression (Discovery → Met Guardian → Gained Access → Pirate Ambush → Complete)
- **Multiple paths:** Trade (500 credits), haggle (300 credits with Persuade 5), persuade (Persuade 8), help the guardian (light side), or fight (dark side)
- **Skill checks:** Persuade, Security (DC 25), Computer Use (10+), Demolitions

### Quest Flow

```
Board derelict (state 10)
    └─> Meet guardian droid (state 20)
        ├─> Trade for access ──────────┐
        ├─> Persuade for access ───────┤
        ├─> Help guardian (light side) ─┤
        └─> Fight guardian (dark side) ─┤
                                        └─> Cargo access (state 30)
                                            └─> Pirate ambush (state 40)
                                                └─> Clear pirates (state 50)
```

## NWScript Utility Library

The engine layer includes a reusable script library:

| File | Purpose |
|------|---------|
| `zz_e_util_globals.nss` | Global/local variable get/set wrappers |
| `zz_e_util_spawn.nss` | Creature spawning at waypoints (single, group, one-shot, facing) |
| `zz_e_util_door.nss` | Door lock/unlock/seal/transition utilities |
| `zz_e_util_journal.nss` | Journal entry management with state guards |
| `zz_e_util_give.nss` | Item/credit/XP grants with one-shot guards |
| `zz_e_util_check.nss` | Condition checks (skills, alignment, inventory, stats) |
| `zz_e_quest_state.nss` | Quest state machine (advance, get, force) |

### Include Dependency Graph

```
zz_e_util_globals
  ├── zz_e_util_spawn
  ├── zz_e_util_journal
  ├── zz_e_util_give
  └── zz_e_quest_state (also includes zz_e_util_journal)

zz_e_util_door       (standalone)
zz_e_util_check      (standalone)
```

## Custom Items

| ResRef | Name | Type | Layer |
|--------|------|------|-------|
| `zz_e_sword_01` | Reinforced Dueling Blade | Long Sword | Engine |
| `zz_e_armor_01` | Salvaged Composite Plating | Medium Armor | Engine |
| `zz_e_shield_01` | Prototype Deflector Unit | Energy Shield | Engine |
| `zz_e_medpac_01` | Military-Grade Medpac | Consumable | Engine |
| `zz_e_implant_01` | Neural Interface Mk II | Implant | Engine |
| `zz_e_keycard_01` | Security Bypass Card | Quest Item | Engine |
| `zz_sw_sithdark_01` | Sith Warmaster's Edge | Long Sword | SW Content |

Items are defined as JSON blueprints in `src/items/`. Use K-GFF or Holocron Toolset to build the actual `.uti` binary files from these specs.

## Build Pipeline

### Quick Start

```bash
# 1. Compile all scripts
python scripts/kotor_compile.py

# 2. Sync to game (requires kotor_config.json)
python scripts/kotor_sync.py
```

### Full Pipeline

1. Write `.nss` scripts in `src/scripts/`
2. Compile to `.ncs` with `python scripts/kotor_compile.py` → output to `build/`
3. Create/edit GFF resources (`.uti`, `.utc`, `.dlg`, etc.) with K-GFF or Holocron Toolset using JSON blueprints as reference
4. Package module with ERFEdit → `build/zz_m01aa.mod`
5. Build TSLPatcher installer in `dist/tslpatchdata/`
6. Test: copy to KOTOR `Override/modules` folder, launch game

See `docs/build-guide.md` for detailed instructions.

## Testing

| Phase | Test Method |
|-------|-------------|
| 0 | Extract → edit → Override → `giveitem` → verify item appears |
| 1 | `giveitem zz_e_sword_01` → check stats in inventory |
| 2 | Walk into trigger → floating text / item grant fires |
| 3 | `warp zz_m01aa` → module loads, transition doors work |
| 4 | Talk to NPC → all dialog branches work, journal updates |
| 5 | Full playthrough: Ebon Hawk → derelict → quest → return |
| 6 | Custom geometry renders, walkmesh allows movement |
| 7 | Full playthrough with zero Star Wars references |

## IP Swap: "The Drift"

The replacement IP layer uses an original sci-fi setting called **The Drift**:

| Star Wars | The Drift |
|-----------|-----------|
| Republic | The Old Compact |
| Sith | The Reclaimers |
| Jedi | The Wardens |
| Mandalorians | The Iron Bands |
| Lightsaber | Resonance Blade |
| The Force | The Resonance |
| "The Derelict" | "The Wreck" |

See `docs/setting-bible.md` for the full setting reference.

## File Inventory

| Layer | Files | License |
|-------|-------|---------|
| Engine (`zz_e_*`) | 36 | MIT |
| SW Content (`zz_sw_*`) | 12 | Non-redistributable |
| Replacement IP (`zz_xx_*`) | 12 | MIT |
| Docs, configs, infra | 14 | MIT |
| **Total** | **74** | |

## License

Engine layer (`zz_e_*`) and replacement IP layer (`zz_xx_*`) files are MIT licensed. See [LICENSE](LICENSE) for details.

Star Wars content layer (`zz_sw_*`) files are not redistributable and require a licensed copy of KOTOR.

## Future: Standalone

Open-source engine reimplementations that could run these module files without KOTOR:

- [reone](https://github.com/seedhartha/reone) -- active development
- [xoreos](https://xoreos.org/) -- GPL, more mature
- [KotOR.js](https://github.com/KobaltBlu/KotOR.js) -- TypeScript, web deployment
