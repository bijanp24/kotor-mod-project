# Class Progression Guide

This guide outlines how to change classes and their progression in KOTOR 1 using 2DA edits. The repo does not yet automate 2DA changes, so edits are done with external tools and then packaged into the mod.

## High-Level Approach

1. Extract the relevant `*.2da` tables from the game.
2. Edit the tables with a 2DA editor.
3. Place modified tables in `Override/` for testing or package them via TSLPatcher for distribution.

## Core Files To Review

KOTOR class behavior is defined by multiple 2DA tables. The exact set depends on what you are changing, but common tables include:

- `classes.2da` for class definitions and base progression hooks
- `feat.2da` for feat definitions
- `featgain.2da` for per-level feat grants
- `powers.2da` and `classpowergain.2da` for Force power availability
- `skill.2da` for skill definitions and class skill flags

Use KotOR Tool or Holocron Toolset to confirm which tables are referenced by the class you are editing.

## Workflow

1. Use KotOR Tool to extract the 2DA files you plan to edit.
2. Open the 2DA files in a 2DA editor.
3. Make the changes.
4. Save the updated 2DAs and place them in `Override/` for quick testing.
5. If results look correct, add the 2DA files to your installer config (TSLPatcher) for distribution.

## Common Changes

Class definitions:

- Add a new class row in `classes.2da`.
- Assign a unique label and class index.
- Point the class to the correct feat and power progressions.

Feat progression:

- Add or adjust rows in `featgain.2da` for the class and level.
- Ensure the `feat.2da` entry exists for each feat you grant.

Force power progression:

- Update `classpowergain.2da` for the class and level.
- Ensure the `powers.2da` entry exists for each power you grant.

Class skills:

- Update `skill.2da` class flags to mark class skills.

## Testing Tips

- Make one change at a time and test in a fresh save.
- Use the console to level up quickly and validate gains.
- Keep a copy of the original 2DAs to roll back quickly.

## Notes

- 2DA changes are global and affect all modules.
- Conflicts with other mods are common; prefer TSLPatcher for distribution.
