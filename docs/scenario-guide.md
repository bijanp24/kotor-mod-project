# Scenario Guide: Creating a New Module

This guide describes a repeatable workflow for adding a new scenario to the project while preserving the IP/content split.

## Design Constraints

- Engine layer (`zz_e_*`) must remain IP-agnostic and MIT licensed.
- Content layer (`zz_sw_*`) contains Star Wars references and is not redistributable.
- Replacement layer (`zz_xx_*`) is the IP-safe version of content.
- All new resources use the `zz_` prefix and the layer tag.

## Scenario Checklist

1. Pick a short scenario code, for example `dera` for "Derelict".
2. Choose a module ResRef, for example `zz_m02ab`.
3. Define the quest global variable name, for example `ZZ_FOOBAR_STATE`.
4. Draft the quest state map (0, 10, 20, 30, 40, 50).
5. Decide which assets are engine vs content vs replacement.

## Create Quest Constants

1. Create a constants include file in `src/scripts/content/`.
2. Keep only constants and tags in this file.

Example:
```nss
// src/scripts/content/zz_e_const_foo.nss
string ZZ_QUEST_FOOBAR = "ZZ_FOOBAR_STATE";
```

## Add Scripts

1. Add engine utilities to `src/scripts/engine/` if they are reusable.
2. Add scenario-specific behavior to `src/scripts/content/`.
3. Use `zz_e_quest_state` for guarded quest progression.
4. Use `zz_e_util_*` helpers to avoid duplicated logic.

Script naming:
- Engine utilities: `zz_e_util_*`
- Engine actions/conditions: `zz_e_act_*`, `zz_e_cond_*`
- Content scripts: `zz_sw_*` and `zz_xx_*`

## Build Area Resources

The module set typically includes:

- `*.are` environment settings
- `*.git` instance placement (doors, creatures, triggers)
- `*.ifo` module info
- `*.lyt` room layout
- `*.vis` visibility set

Workflow:

1. Extract a vanilla module as a template (KotOR Tool or Holocron Toolset).
2. Duplicate and rename files to your new ResRef, for example `zz_m02ab`.
3. Update internal ResRefs to match the new module name.
4. Place new triggers, doors, and waypoints with the tags expected by your scripts.
5. Export as GFF and place in `src/areas/engine/` or `src/areas/content/` based on IP content.

## Add Creatures, Items, and Dialog

1. Create JSON blueprints under `src/creatures/`, `src/items/`, `src/dialogs/`.
2. Generate GFF resources from the JSON using your preferred toolchain.
3. Place the binary files into `build/` for packaging.
4. Keep SW-specific text in `zz_sw_*` dialogs and provide `zz_xx_*` replacements.

## Package and Test

1. Compile scripts to `build/` (`.nss` to `.ncs`).
2. Package the module into a `.mod` (ERFEdit or equivalent).
3. Sync to your game folders with:
```bash
python3 scripts/kotor_sync.py
```
4. In game, use console commands to jump to the module and test:
```text
warp zz_m02ab
```

## Minimal Validation

Before testing, verify:

- All script includes resolve.
- All referenced tags exist in `*.git`.
- Quest globals and journal tags match your dialog entries.
- `zz_sw_*` and `zz_xx_*` versions are both present for text content.

## QA Checklist

- `warp` into the module and confirm it loads without crashes.
- Walk all doors and transitions; verify they open/warp correctly.
- Trigger all encounter zones; verify only once where intended.
- Complete all dialog branches; confirm journal and globals update.
- Save, reload, and confirm quest state persists.
- Swap `zz_sw_*` to `zz_xx_*` and confirm no Star Wars terms remain.
