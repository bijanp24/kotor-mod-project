# Repo Agent Instructions (KOTOR Mod Project)

These instructions apply to agents working in `kotor-mod-project/`.

## Defaults
- Primary host OS: macOS
- Target tooling: Windows-only mod tools (via VM/Parallels/Wine as needed)
- Game data paths are configured in `scripts/kotor_config.json`.

## Safety
- Do not run destructive commands (`rm -rf`, `git reset --hard`) without explicit approval.
- Treat the `Override/` folder as mutable user data; do not delete or bulk-replace without confirmation.

## Scripts
- Repo scripts live in `scripts/` and are preferred over ad-hoc commands.
- Use `python3` for cross-platform logic.
- Use `bash` for thin wrappers only.

## Mod Flow (Local)
1. Edit sources in `src/`
2. Compile scripts to `build/` (external toolchain)
3. Sync to game folders using `scripts/kotor_sync.py`

## Config
- Copy `scripts/kotor_config.example.json` to `scripts/kotor_config.json` and edit paths.
- Use the `active_profile` value to switch between `windows`, `macos`, and `linux`.
