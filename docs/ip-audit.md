# IP Audit Log

This document tracks every file in the project and classifies it for IP separation.

## Classification Key

| Tag | Meaning | Redistributable? |
|-----|---------|-------------------|
| **ENGINE** | IP-agnostic code/assets, no SW references | Yes (MIT) |
| **CONTENT-SW** | Contains Star Wars names, lore, faction refs | No |
| **CONTENT-XX** | Replacement IP content (non-SW) | Yes (MIT) |
| **VANILLA** | Extracted from KOTOR game files | No |
| **TOOL** | Build tooling, configs | Yes (MIT) |

## Audit Checklist

For each file, verify:
- [ ] No Star Wars character names (Revan, Malak, Bastila, etc.)
- [ ] No Star Wars faction names (Sith, Jedi, Republic, Mandalorian, etc.)
- [ ] No Star Wars planet names (Coruscant, Taris, Dantooine, Korriban, etc.)
- [ ] No Star Wars species names (Twi'lek, Wookiee, Rodian, etc.)
- [ ] No Star Wars technology names (lightsaber, hyperdrive, kolto, etc.)
- [ ] No Star Wars organization names (Jedi Council, Exchange, Czerka, etc.)
- [ ] No references to Star Wars events (Mandalorian Wars, Jedi Civil War, etc.)
- [ ] No use of vanilla KOTOR textures, models, or sounds

## File Registry

### Scripts - Engine Layer (MIT)

| File | Classification | SW References | Notes |
|------|---------------|---------------|-------|
| `zz_e_util_spawn.nss` | ENGINE | None | Generic creature spawning |
| `zz_e_util_door.nss` | ENGINE | None | Door lock/unlock utilities |
| `zz_e_util_journal.nss` | ENGINE | None | Journal entry wrappers |
| `zz_e_util_give.nss` | ENGINE | None | Item grant with checks |
| `zz_e_util_check.nss` | ENGINE | None | Condition checks (level, alignment, stat) |
| `zz_e_util_globals.nss` | ENGINE | None | Global variable wrappers |
| `zz_e_trig_hello.nss` | ENGINE | None | Hello world trigger test |
| `zz_e_spawn_hostile.nss` | ENGINE | None | Hostile creature spawn script |
| `zz_e_cond_*.nss` | ENGINE | None | Dialog conditional scripts |
| `zz_e_act_*.nss` | ENGINE | None | Dialog action scripts |
| `zz_e_quest_state.nss` | ENGINE | None | Quest state machine logic |
| `zz_e_merchant.nss` | ENGINE | None | Merchant system logic |
| `zz_e_ambush.nss` | ENGINE | None | Ambush encounter logic |

### Scripts - Content Layer (Non-redistributable)

| File | Classification | SW References | Notes |
|------|---------------|---------------|-------|
| `zz_sw_derelict_*.nss` | CONTENT-SW | Republic, war droid lore | Scenario-specific hooks |

### Items - Engine Layer (MIT)

| File | Classification | SW References | Notes |
|------|---------------|---------------|-------|
| `zz_e_sword_01.uti` | ENGINE | None | "Reinforced Dueling Blade" |
| `zz_e_armor_01.uti` | ENGINE | None | Generic medium armor |
| `zz_e_shield_01.uti` | ENGINE | None | Generic energy shield |
| `zz_e_medpac_01.uti` | ENGINE | None | Generic healing item |
| `zz_e_implant_01.uti` | ENGINE | None | Generic stat implant |

### Items - Content Layer (Non-redistributable)

| File | Classification | SW References | Notes |
|------|---------------|---------------|-------|
| `zz_sw_sithdark_01.uti` | CONTENT-SW | "Sith Warmaster's Edge" | SW lore name |
| `zz_sw_rngsalv_01.uti` | CONTENT-SW | "Republic Naval Salvage" | SW faction ref |

### Items - Replacement IP (MIT)

| File | Classification | SW References | Notes |
|------|---------------|---------------|-------|
| `zz_xx_sword_01.uti` | CONTENT-XX | None | Replaces zz_sw_sithdark_01 |
| `zz_xx_rngsalv_01.uti` | CONTENT-XX | None | Replaces zz_sw_rngsalv_01 |

### Areas - Engine Layer (MIT)

| File | Classification | SW References | Notes |
|------|---------------|---------------|-------|
| `zz_m01aa.lyt` | ENGINE | None | Room layout definition |
| `zz_m01aa.vis` | ENGINE | None | Room visibility graph |

### Creatures - Engine Layer (MIT)

| File | Classification | SW References | Notes |
|------|---------------|---------------|-------|
| `zz_e_guardian.utc` | ENGINE | None | Guardian NPC stat block |
| `zz_e_pirate_01.utc` | ENGINE | None | Pirate enemy stat block |
| `zz_e_pirate_02.utc` | ENGINE | None | Pirate leader stat block |

### Creatures - Content Layer (Non-redistributable)

| File | Classification | SW References | Notes |
|------|---------------|---------------|-------|
| `zz_sw_guardian.utc` | CONTENT-SW | "Republic War Droid" | SW appearance/name |
| `zz_sw_pirate_01.utc` | CONTENT-SW | Faction-specific names | SW faction refs |

### Dialogs

| File | Classification | SW References | Notes |
|------|---------------|---------------|-------|
| `zz_e_dlg_guardian.dlg` | ENGINE | None | Dialog tree structure |
| `zz_sw_dlg_guardian.dlg` | CONTENT-SW | SW lore text | SW dialog text |

### Quests

| File | Classification | SW References | Notes |
|------|---------------|---------------|-------|
| `zz_e_quest_derelict` | ENGINE | None | Quest state machine |
| `zz_sw_jrl_derelict` | CONTENT-SW | SW narrative text | Journal entries |

### Build/Distribution (MIT)

| File | Classification | SW References | Notes |
|------|---------------|---------------|-------|
| `dist/tslpatchdata/changes.ini` | TOOL | None | TSLPatcher config |
| `dist/tslpatchdata/info.rtf` | TOOL | None | Installer description |

## Phase 7 Swap Checklist

For every CONTENT-SW file, a CONTENT-XX replacement must exist:

| SW File | XX Replacement | Status |
|---------|---------------|--------|
| `zz_sw_sithdark_01.uti` | `zz_xx_sword_01.uti` | Pending |
| `zz_sw_guardian.utc` | `zz_xx_guardian.utc` | Pending |
| `zz_sw_pirate_01.utc` | `zz_xx_pirate_01.utc` | Pending |
| `zz_sw_dlg_guardian.dlg` | `zz_xx_dlg_guardian.dlg` | Pending |
| `zz_sw_jrl_derelict` | `zz_xx_jrl_derelict` | Pending |
| All dialog.tlk SW strings | XX replacement strings | Pending |
