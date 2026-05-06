# Build Guide

## Script Compilation

### Compilable Scripts

These scripts contain `main()` or `StartingConditional()` and must be compiled to `.ncs` bytecode:

**Engine Layer:**
- `zz_e_trig_hello.nss` - Test trigger with floating text
- `zz_e_trans_dera.nss` - Transition script
- `zz_e_spawn_hostile.nss` - Hostile creature spawn
- `zz_e_merchant.nss` - Merchant interaction
- `zz_e_ambush.nss` - Pirate ambush trigger
- `zz_e_pirate_death.nss` - OnDeath handler for pirates
- `zz_e_act_quest_adv.nss` - Dialog action: advance quest
- `zz_e_act_hostile.nss` - Dialog action: turn hostile
- `zz_e_act_openstore.nss` - Dialog action: open merchant
- `zz_e_act_trade.nss` - Dialog action: trade for access
- `zz_e_act_trade_disc.nss` - Dialog action: discounted trade
- `zz_e_act_quest30.nss` - Dialog action: advance to state 30
- `zz_e_act_give_keycard.nss` - Dialog action: give keycard
- `zz_e_cond_persuade5.nss` - Dialog condition: Persuade 5+
- `zz_e_cond_persuade8.nss` - Dialog condition: Persuade 8+
- `zz_e_cond_credits300.nss` - Dialog condition: has 300 credits
- `zz_e_cond_credits500.nss` - Dialog condition: has 500 credits
- `zz_e_cond_quest.nss` - Dialog condition: quest state check

**Content Layer (Star Wars):**
- `zz_sw_enter_dera.nss` - Module OnEnter for derelict
- `zz_sw_guardian_ai.nss` - Guardian NPC OnNotice
- `zz_sw_pirate_ambush.nss` - Pirate spawn trigger
- `zz_sw_dera_locked.nss` - Locked door message
- `zz_sw_computer.nss` - Computer terminal interaction
- `zz_sw_dera_complete.nss` - Quest completion handler
- `zz_sw_dera_exit.nss` - Exit transition

**Content Layer (Replacement IP):**
- `zz_xx_enter_dera.nss` - Module OnEnter (non-SW)
- `zz_xx_guardian_ai.nss` - Guardian NPC OnNotice (non-SW)
- `zz_xx_pirate_ambush.nss` - Pirate spawn (non-SW)
- `zz_xx_dera_locked.nss` - Locked door message (non-SW)
- `zz_xx_computer.nss` - Computer terminal (non-SW)
- `zz_xx_dera_complete.nss` - Quest completion (non-SW)
- `zz_xx_dera_exit.nss` - Exit transition (non-SW)

### Include-Only Files

These are libraries included by other scripts. **DO NOT compile directly:**

- `zz_e_util_globals.nss` - Global variable wrappers
- `zz_e_util_spawn.nss` - Creature spawning utilities
- `zz_e_util_door.nss` - Door control utilities
- `zz_e_util_journal.nss` - Journal entry utilities
- `zz_e_util_give.nss` - Item/credit/XP grant utilities
- `zz_e_util_check.nss` - Condition check utilities
- `zz_e_quest_state.nss` - Quest state machine
- `zz_e_const_dera.nss` - Constants for Derelict scenario

### Compilation Commands

**Using the automation script:**
```bash
python3 scripts/kotor_compile.py
```

**Manual compilation (single script):**
```bash
nwnnsscomp -c -i src/scripts/engine -i src/scripts/content -o build/ src/scripts/engine/zz_e_trig_hello.nss
```

**Manual compilation (all scripts):**
```bash
# From project root
for script in src/scripts/engine/zz_e_*.nss src/scripts/content/zz_*.nss; do
  if [[ ! $script =~ util|quest_state|const ]]; then
    nwnnsscomp -c -i src/scripts/engine -i src/scripts/content -o build/ "$script"
  fi
done
```

## Build Pipeline Overview

```
1. Write .nss source → src/scripts/engine/ or src/scripts/content/
2. Compile to .ncs    → python3 scripts/kotor_compile.py
3. Create GFF assets  → Use K-GFF, Holocron, or xml2gff (from JSON blueprints)
4. Package module     → ERFEdit or equivalent (.mod file)
5. Install to game    → python3 scripts/kotor_sync.py
6. Test in-game       → Load save, use console commands
```

## Testing Workflow

### Phase 1: Item Test
```bash
# Compile scripts (if item has onUse script)
python3 scripts/kotor_compile.py

# Create .uti file from JSON blueprint (manual for now)
# Copy to Override/

# In-game:
giveitem zz_e_sword_01
```

### Phase 2: Script Test
```bash
# Compile all scripts
python3 scripts/kotor_compile.py

# Copy .ncs to Override
python3 scripts/kotor_sync.py

# In-game: test trigger or dialog
```

### Phase 3: Module Test
```bash
# Compile scripts
python3 scripts/kotor_compile.py

# Build module (requires GFF files and .mod packaging - manual for now)
# Copy module to modules/

# In-game:
warp zz_m01aa
```

## Directory Structure

```
kotor-mod-project/
  src/
    scripts/
      engine/        - IP-agnostic .nss source
      content/       - IP-specific .nss source
    items/           - JSON blueprints → .uti files
    creatures/       - JSON blueprints → .utc files
    dialogs/         - JSON specs → .dlg files
    areas/           - JSON specs → .are/.git/.ifo files
    quests/          - JSON specs → journal entries

  build/             - Compiled .ncs files
                     - Generated .uti/.utc/.dlg files
                     - Packaged .mod files

  scripts/           - Python automation tools
    kotor_compile.py - Script compiler
    kotor_sync.py    - Sync to game directories
    kotor_validate.py- Validate references
```

## Next Steps

1. **Get nwnnsscomp installed** (from xoreos-tools or KotOR Scripting Tool)
2. **Run `python3 scripts/kotor_compile.py`** to compile all scripts
3. **Create first .uti file** from `src/items/engine/zz_e_sword_01.json`
4. **Test in-game** with `giveitem zz_e_sword_01`

Once items work, move to building creatures, then dialogs, then the full module.
