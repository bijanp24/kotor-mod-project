# 2DA Editing Guide

This guide walks through editing 2DA tables for KOTOR 1 using common tools.

## Tools

- KotOR Tool (extract 2DAs from the game)
- Holocron Toolset or any 2DA editor (edit)
- TSLPatcher (distribute safely)

## Extract 2DA Files

1. Open KotOR Tool.
2. Navigate to `BIFs -> 2DA BIF -> 2DA`.
3. Find the 2DA file you need and extract it.

## Edit

1. Open the 2DA in your editor.
2. Make changes (add rows, update columns).
3. Save the file.

## Test Locally

1. Drop the edited 2DA into `Override/`.
2. Launch the game and validate behavior.

## Distribute

1. Add the 2DA to your TSLPatcher config.
2. Use row-append or column-modify operations to avoid conflicts.
3. Test installation with a clean override folder.

## Notes

- 2DA edits are global; they affect every module.
- Avoid reordering existing rows; append where possible.
- Keep backups of the original 2DAs for quick rollback.
