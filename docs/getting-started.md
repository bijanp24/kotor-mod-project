# Getting Started: From Zero to Working KOTOR Mod

A practical, step-by-step strategy guide for turning this framework into a playable mod.

## Reality Check: What Exists vs What You Need

This repo is a **design scaffold** -- NWScript source code and JSON blueprints. None of it is playable yet. To get a working mod, you need to:

1. Compile `.nss` source files into `.ncs` bytecode
2. Build binary GFF assets (`.uti`, `.utc`, `.dlg`, `.utp`, `.utm`) from the JSON blueprints
3. Build 3D room models or borrow vanilla ones
4. Package everything into a `.mod` file
5. Install it into your KOTOR game folder

Historically, the modding tools were all Windows-only. But there are now **cross-platform options** that let you do significant work natively on macOS, with a Windows VM needed only for certain GUI tools and testing.

---

## Phase 0: Environment Setup

### Install KOTOR 1

You likely have this already. Your config points to:
```
~/Library/Application Support/Knights of the Old Republic/
```

Enable the cheat console by editing the game's config. On macOS, find `swkotor.ini` inside the app support folder and add under `[Game Options]`:
```ini
EnableCheats=1
```

Open the console in-game with the backtick (`` ` ``) key.

### macOS-Native Tools (Install These First)

Several tools now work natively on macOS, reducing your dependence on a Windows VM:

**1. xoreos-tools** -- Cross-platform CLI tools for KOTOR file formats.
- GitHub: https://github.com/xoreos/xoreos-tools
- Install from source: `brew install cmake boost && git clone ... && cmake . && make`
- Gives you native macOS binaries for:
  - `nwnnsscomp` -- NWScript compiler (`.nss` -> `.ncs`)
  - `gff2xml` / `xml2gff` -- Convert GFF files to/from editable XML
  - `tlk2xml` / `xml2tlk` -- Convert TLK string tables to/from XML
  - `unerf` -- Unpack `.erf`/`.rim`/`.mod` archives
- **This is the single most impactful install.** With `xml2gff`, you can author GFF files (items, creatures, etc.) from XML on macOS instead of needing K-GFF on Windows.

**2. PyKotor** -- Python library for KOTOR file formats.
- GitHub: https://github.com/NickHuber/PyKotor
- Install: `pip install pykotor`
- Lets you programmatically create/edit GFF, 2DA, TLK, ERF files from Python scripts
- Useful for build automation: turn the JSON blueprints into real `.uti`/`.utc` files via script

**3. Holocron Toolset** -- Modern all-in-one GUI tool (experimental macOS support).
- GitHub: https://github.com/NickHuber/Holocron-Toolset
- Built on Python/PyQt, so it can potentially run on macOS with the right Python environment
- Not officially supported on macOS; may need troubleshooting
- If it works, you get a visual module editor, GFF editor, dialog editor, and 2DA editor natively

**4. VS Code + NWScript extension** -- Edit scripts with syntax highlighting.
- Install a NWScript syntax extension from the VS Code marketplace
- Pair with xoreos-tools' `nwnnsscomp` for compile-on-save

### Windows VM (Still Needed For)

You'll still want a Windows environment for:
- **KotOR Tool** (Fred Tetra) -- browsing/extracting vanilla game assets
- **TSLPatcher** -- building the mod installer for distribution
- **Testing** -- running the game with your mod on Windows (faster iteration than macOS KOTOR)

Your options:

| Option | Best For | Notes |
|--------|----------|-------|
| **Parallels Desktop** | Daily use, fastest | Paid, runs Windows alongside macOS |
| **UTM** (free) | Budget option | Free VM, slower on Apple Silicon |
| **CrossOver / Wine** | Some tools only | K-GFF and DLG Editor usually work; KotOR Tool is hit-or-miss |

**Recommendation:** Parallels or UTM with a shared folder pointing to your repo.

### Install Windows-Side Tools

On Windows, create `C:\KotOR-Tools\` and install from [Deadly Stream](https://deadlystream.com/) (free account required):

| Tool | What It Does | Priority |
|------|-------------|----------|
| **KotOR Tool** (Fred Tetra) | Browse and extract vanilla game assets. Needed to pull base templates. | **Install first** |
| **Holocron Toolset** | Full GUI: module editor, GFF editor, dialog editor, 2DA editor. | High (if macOS version doesn't work) |
| **K-GFF** | Lightweight GFF editor. Faster than Holocron for quick edits. | Medium (xoreos `xml2gff` is the CLI alternative) |
| **ERFEdit** | Pack/unpack `.mod`/`.erf`/`.rim` archives. | Medium (xoreos `unerf` handles unpacking) |
| **KotOR Scripting Tool (KST)** | NWScript IDE with compiler. | Medium (VS Code + xoreos `nwnnsscomp` is the macOS alternative) |
| **TSLPatcher + TLKEd** | Mod installer builder + string table editor. | Low (only needed for distribution) |
| **DLG Editor** | Visual dialog tree editor. | Low (Holocron Toolset covers this) |

Also install **KOTOR 1** on the Windows side (Steam/GOG) for testing.

### Clone the Repo on Both Sides

On macOS (you already have this):
```bash
cd ~/kotor-mod-project
git lfs install
git lfs pull
```

On Windows, either:
- Use a shared folder from your VM so both OSes see the same files
- Or clone separately and use git to sync

### Verify Python Scripts Work

```bash
cd scripts
python3 kotor_paths.py
```

This should print your resolved game paths. If it errors about `kotor_config.json`, copy the example:
```bash
cp kotor_config.example.json kotor_config.json
```

Then edit the paths for your system. The macOS profile is already configured with your paths.

---

## Phase 1: Your First Item (The Smoke Test)

**Goal:** Get a custom item into the game to prove the toolchain works.

### Step 1: Extract a Vanilla Item as a Template

On Windows, open **KotOR Tool**:
1. Point it at your KOTOR 1 installation
2. Navigate to BIFs > templates.bif > Blueprint, Item
3. Find a long sword (e.g., `g_w_lghtsbr01` or `w_melee_01`)
4. Extract it as a `.uti` file to your desktop

### Step 2: Edit It in K-GFF

1. Open the extracted `.uti` in **K-GFF**
2. Change `TemplateResRef` to `zz_e_sword_01`
3. Change `Tag` to `zz_e_sword_01`
4. Change `LocalizedName` > `0` to "Reinforced Dueling Blade"
5. Refer to `src/items/engine/zz_e_sword_01.json` for the exact stats:
   - `BaseItem`: 1 (Long Sword)
   - `Cost`: 800
   - Add properties from `PropertiesList` (Attack Modifier +2, Damage Bonus +1-4, Enhancement +1)
6. Save as `zz_e_sword_01.uti`

### Step 3: Drop Into Override and Test

1. Copy `zz_e_sword_01.uti` to your KOTOR `Override/` folder
2. Launch KOTOR, load any save
3. Open console (`` ` ``), type: `giveitem zz_e_sword_01`
4. Check your inventory -- you should see "Reinforced Dueling Blade"

**If this works, your toolchain is functional.** Repeat for `zz_e_armor_01`, `zz_e_shield_01`, etc.

---

## Phase 2: Your First Script

**Goal:** Compile and test a trigger script.

### Step 1: Compile with KST

1. Open **KotOR Scripting Tool**
2. Point it at your KOTOR 1 installation (it needs `nwscript.nss` from the game)
3. Open `src/scripts/engine/zz_e_trig_hello.nss`
4. Hit Compile
5. It should produce `zz_e_trig_hello.ncs` with no errors

This script is standalone (no includes), so it's the simplest test.

### Step 2: Compile Scripts with Includes

Now try a script that uses the utility library:
1. Open `src/scripts/engine/zz_e_ambush.nss`
2. **Important:** The compiler needs to find include files. Set KST's include path to `src/scripts/engine/`
3. Compile -- it should find `zz_e_util_spawn.nss` and `zz_e_util_door.nss` automatically

If compilation succeeds, copy the `.ncs` files to `build/`.

### Step 3: Set Up Batch Compilation

For efficiency, compile all scripts at once. In KST or via command line:
```
nwnnsscomp -co src/scripts/engine/zz_e_trig_hello.nss -o build/
```

The `-c` flag compiles, `-o` sets the output directory. You'll need to compile every `.nss` that has a `main()` or `StartingConditional()` function. **Do NOT compile include files** (`zz_e_util_*.nss`, `zz_e_quest_state.nss`, `zz_e_const_dera.nss`) -- they get inlined by the compiler.

**Scripts to compile** (have `main()` or `StartingConditional()`):
```
Engine layer:
  zz_e_trig_hello.nss
  zz_e_trans_dera.nss
  zz_e_spawn_hostile.nss
  zz_e_merchant.nss
  zz_e_ambush.nss
  zz_e_pirate_death.nss
  zz_e_act_quest_adv.nss
  zz_e_act_hostile.nss
  zz_e_act_openstore.nss
  zz_e_act_trade.nss
  zz_e_act_trade_disc.nss
  zz_e_act_quest30.nss
  zz_e_act_give_keycard.nss
  zz_e_cond_persuade5.nss
  zz_e_cond_persuade8.nss
  zz_e_cond_credits300.nss
  zz_e_cond_credits500.nss
  zz_e_cond_quest.nss

Content layer (SW):
  zz_sw_enter_dera.nss
  zz_sw_guardian_ai.nss
  zz_sw_pirate_ambush.nss
  zz_sw_dera_locked.nss
  zz_sw_computer.nss
  zz_sw_dera_complete.nss
  zz_sw_dera_exit.nss
```

The include path must cover both `src/scripts/engine/` and `src/scripts/content/` since content scripts include files from both directories.

---

## Phase 3: Build the Module

**Goal:** Create a loadable module you can warp to.

### Step 1: Understand What a Module Needs

A `.mod` file is an archive containing:
- `.ifo` -- Module info (entry point, area list, scripts)
- `.are` -- Area properties (lighting, fog, sounds)
- `.git` -- Placed objects (creatures, doors, waypoints, triggers)
- `.lyt` -- Room layout (which 3D models go where)
- `.vis` -- Visibility (which rooms can see each other)
- Room models (`.mdl`/`.mdx`) and walkmeshes (`.wok`)

### Step 2: Start with Borrowed Vanilla Geometry

Building custom 3D rooms from scratch is Phase 6. For now, use vanilla room models:

1. Open **KotOR Tool**
2. Navigate to BIFs > models.bif > Aurora Model
3. Extract room models from a small vanilla module (e.g., `tar_m03aa` -- the Taris apartment). You need the `.mdl`, `.mdx`, and `.wok` files for each room
4. Rename them to match your layout file (or update `src/areas/engine/zz_m01aa.lyt` to use vanilla room names)

**Shortcut:** Use Holocron Toolset's module editor to clone a small vanilla module as your starting point, then rename and modify it.

### Step 3: Create GFF Files from JSON Blueprints

Use **Holocron Toolset** or **K-GFF** to create binary files from the JSON specs:

| JSON Blueprint | Create As | Notes |
|---------------|-----------|-------|
| `zz_m01aa_ifo.json` | `module.ifo` | Module metadata |
| `zz_m01aa_are.json` | `zz_m01aa.are` | Area properties |
| `zz_m01aa_git.json` | `zz_m01aa.git` | All placed objects -- this is the big one |
| `zz_e_guardian.json` | `zz_e_guardian.utc` | Guardian NPC blueprint |
| `zz_e_pirate_01.json` | `zz_e_pirate_01.utc` | Pirate blueprint |
| `zz_e_pirate_02.json` | `zz_e_pirate_02.utc` | Pirate leader blueprint |

For the `.git` file, you'll need to add each waypoint, door, creature, placeable, trigger, and store entry manually in the toolset. The JSON file has all the positions and properties.

### Step 4: Package the Module

1. Open **ERFEdit**
2. Create a new `.mod` file
3. Add all the module files: `.ifo`, `.are`, `.git`, `.lyt`, `.vis`, room models (`.mdl`/`.mdx`/`.wok`), creature blueprints (`.utc`), placeable blueprints (`.utp`), door blueprints (`.utd`), dialog files (`.dlg`), store files (`.utm`)
4. Also add any compiled scripts (`.ncs`) that are module-specific
5. Save as `build/zz_m01aa.mod`

### Step 5: Test

1. Copy `zz_m01aa.mod` to your KOTOR `modules/` folder
2. Copy all `.ncs` files from `build/` to `Override/`
3. Launch KOTOR, load a save, open console
4. Type: `warp zz_m01aa`
5. You should load into the module

Or use the sync script:
```bash
python3 scripts/kotor_sync.py
```

This copies `.ncs` to Override and `.mod` to modules automatically.

---

## Phase 4: Dialogs and NPCs

**Goal:** Get the guardian NPC talking.

### Step 1: Build the Dialog File

The dialog structure is defined in `src/dialogs/engine/zz_e_dlg_guardian.json` and the text is in `src/dialogs/content/zz_sw_dlg_guardian_text.json`.

Use **DLG Editor** or **Holocron Toolset**:
1. Create a new `.dlg` file
2. Build the node tree matching the JSON structure:
   - Entry nodes (NPC lines) link to Reply nodes (PC choices)
   - Reply nodes link back to Entry nodes
3. For each node, set:
   - **Text**: Copy from the text JSON file
   - **Script** (fires on node activation): e.g., `zz_e_act_quest_adv`
   - **Active** (conditional script): e.g., `zz_e_cond_persuade8`
4. Save as `zz_sw_dlg_guard.dlg`

### Step 2: Configure the Guardian NPC

The guardian creature (`.utc`) needs:
- `Conversation`: `zz_sw_dlg_guard` (the dialog file)
- `ScriptOnNotice`: `zz_sw_guardian_ai` (initiates conversation when PC is seen)
- Local variables set on the NPC for the quest advance script:
  - `LocalString 0`: `ZZ_DERA_STATE` (quest variable name)
  - `LocalString 1`: `zz_quest_dera` (quest tag for journal)
  - `LocalNumber 0`: `0` (expected current state)
  - `LocalNumber 1`: `20` (target state -- "met guardian")

### Step 3: Create the Journal

Use **JRLEdit** or Holocron Toolset to create a `global.jrl` entry:
- Quest tag: `zz_quest_dera`
- Entries at IDs 10, 20, 30, 40, 50
- Text from `src/quests/content/zz_sw_jrl_derelict.json`

---

## Phase 5: Full Integration Test

**Goal:** Play through the entire scenario.

### Test Checklist

1. **Warp in:** `warp zz_m01aa` -- module loads
2. **Entry trigger fires:** Floating text appears, quest journal updates to state 10
3. **Walk to cargo bay:** Guardian NPC initiates dialog
4. **Test all dialog paths:**
   - Trade (need 500 credits): `addcredits 500` via console if needed
   - Haggle (need Persuade 5): `setcharskill 9 5` (skill 9 = Persuade)
   - Persuade (need Persuade 8): `setcharskill 9 8`
   - Help (light side path)
   - Fight (threaten then attack)
5. **After gaining access:** Walk into ambush trigger zone
6. **Pirate ambush:** 3 pirates spawn, doors lock
7. **Kill all pirates:** Doors unlock, quest advances to 50
8. **Computer terminal:** Test with `setcharskill 4 10` (Computer Use)
9. **Exit:** Use transition door to return to Ebon Hawk

### Debug Commands

| Console Command | Purpose |
|----------------|---------|
| `warp zz_m01aa` | Load the module |
| `whereami` | Check current module and coordinates |
| `setglobalnumber ZZ_DERA_STATE 30` | Jump quest to a specific state |
| `giveitem zz_e_keycard_01` | Give yourself the keycard |
| `heal` | Full heal |
| `invulnerability` | Toggle god mode (useful for pirate fight) |
| `addcredits 1000` | Give yourself credits |
| `revealmap` | Reveal the map |

---

## Phase 6: Custom Geometry (Advanced)

**Goal:** Replace borrowed vanilla rooms with original 3D models.

This phase requires **Blender** and KOTOR model export tools:
1. Model rooms in Blender
2. Export as KOTOR `.mdl`/`.mdx` using the KotOR Blender addon
3. Create walkmesh (`.wok`) -- material 7 = walkable floor
4. Update `zz_m01aa.lyt` with your room names and positions
5. Update `zz_m01aa.vis` with visibility relationships
6. Repackage the module

This is the most time-intensive phase and entirely optional for a functional mod.

---

## Phase 7: IP Swap Test

**Goal:** Verify the mod works with zero Star Wars references.

1. Swap all `zz_sw_*` files for their `zz_xx_*` equivalents
2. Rebuild the module with replacement content
3. Play through -- no mention of Republic, Sith, Jedi, Mandalorians, etc.
4. Verify the `docs/ip-audit.md` checklist passes

---

## Workflow Summary

### Option A: Mostly macOS (with xoreos-tools + PyKotor)

```
macOS (primary)                        Windows VM (as needed)
===============                        ======================
Edit .nss in VS Code
Compile with nwnnsscomp (xoreos)
Convert JSON -> XML -> GFF            Extract vanilla assets with KotOR Tool
  via xml2gff or PyKotor scripts
Package .mod with PyKotor/ERFEdit      Build TSLPatcher installer
Run kotor_sync.py
Test on macOS KOTOR                    Test on Windows KOTOR
git commit/push
```

### Option B: macOS Edit / Windows Build (simpler setup, more VM use)

```
macOS (editor)                         Windows VM (build + test)
==============                         ========================
Edit .nss scripts in VS Code     -->   Compile with KST --> .ncs
Edit .json blueprints            -->   Build .uti/.utc/.dlg in K-GFF/Holocron
Run kotor_sync.py                <--   Package .mod with ERFEdit
Test on macOS KOTOR                    Test on Windows KOTOR
git commit/push
```

Option A requires more upfront setup (building xoreos-tools, learning CLI workflows) but gives you a faster day-to-day loop with less VM switching. Option B is easier to start with.

### Suggested Order of Work

1. Get the toolchain working (compile one script, create one item)
2. Build all items (`.uti` files from JSON blueprints)
3. Build all creatures (`.utc` files)
4. Compile all scripts
5. Build the dialog file
6. Build the journal
7. Assemble the module (borrow vanilla geometry)
8. Iterate on testing until the full quest works
9. Build custom geometry (optional)
10. Build TSLPatcher installer for distribution

---

## Common Pitfalls

- **Include files can't be compiled standalone.** Files like `zz_e_util_globals.nss`, `zz_e_quest_state.nss`, and `zz_e_const_dera.nss` are `#include` libraries. The compiler will error if you try to compile them directly. Only compile files with `void main()` or `int StartingConditional()`.

- **ResRef vs Tag.** ResRef is the filename (max 16 chars, used to load blueprints). Tag is a runtime identifier (used by `GetObjectByTag()`). They're often the same but don't have to be. When a script calls `GetObjectByTag("zz_door_cargo")`, the door's **Tag** must match, not its ResRef.

- **String references.** Many GFF fields use `StringRef` to point into `dialog.tlk`. Set `StringRef` to `-1` and use inline text for custom content. Only use TLK references if you're patching `dialog.tlk` via TSLPatcher.

- **Script compilation order doesn't matter.** The compiler resolves `#include` dependencies automatically. Just make sure all include files are in the include path.

- **The `build/` directory doesn't exist yet.** Create it before compiling:
  ```bash
  mkdir -p build
  ```

- **Module names are case-sensitive on some platforms.** Always use lowercase for module names (`zz_m01aa`, not `ZZ_M01AA`).

- **Test one thing at a time.** Don't try to build the entire mod at once. Follow the phases. Phase 1 proves items work. Phase 2 proves scripts compile. Phase 3 proves modules load. Each phase builds on the last.
