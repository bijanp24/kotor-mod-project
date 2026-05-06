#!/usr/bin/env python3
"""Validate local KOTOR mod project configuration, paths, and script references."""
from __future__ import annotations

import re
from pathlib import Path

from kotor_env import get_active_profile, load_config, require_field


REPO_ROOT = Path(__file__).resolve().parents[1]
BUILD_DIR = REPO_ROOT / "build"
SRC_DIR = REPO_ROOT / "src"


def check_script_includes() -> list[str]:
    """Check that all #include references resolve to existing files."""
    scripts_dir = SRC_DIR / "scripts"
    errors = []

    include_pattern = re.compile(r'#include\s+"([^"]+)"')

    for script_file in scripts_dir.rglob("*.nss"):
        with open(script_file, 'r', encoding='utf-8', errors='ignore') as f:
            content = f.read()

        for match in include_pattern.finditer(content):
            include_name = match.group(1)

            # Check in both engine and content directories
            found = False
            for search_dir in [scripts_dir / "engine", scripts_dir / "content"]:
                if (search_dir / include_name).exists():
                    found = True
                    break

            if not found:
                errors.append(f"{script_file.name}: references missing include '{include_name}'")

    return errors


def check_compiled_scripts() -> list[str]:
    """Check if compiled .ncs files exist for standalone scripts."""
    scripts_dir = SRC_DIR / "scripts"
    errors = []

    # Include-only files that shouldn't be compiled
    include_only = {
        'zz_e_util_globals.nss',
        'zz_e_util_spawn.nss',
        'zz_e_util_door.nss',
        'zz_e_util_journal.nss',
        'zz_e_util_give.nss',
        'zz_e_util_check.nss',
        'zz_e_quest_state.nss',
        'zz_e_const_dera.nss',
    }

    for script_file in scripts_dir.rglob("*.nss"):
        if script_file.name in include_only:
            continue

        # Check if compiled version exists
        ncs_name = script_file.stem + ".ncs"
        ncs_path = BUILD_DIR / ncs_name

        if not ncs_path.exists():
            errors.append(f"Missing compiled script: {ncs_name} (run kotor_compile.py)")

    return errors


def main() -> None:
    config = load_config()
    profile_name, profile = get_active_profile(config)

    game_dir = Path(require_field(profile, "game_dir"))
    override_dir = Path(require_field(profile, "override_dir"))
    modules_dir = Path(require_field(profile, "modules_dir"))

    errors: list[str] = []

    # Check paths
    if not game_dir.exists():
        errors.append(f"game_dir does not exist: {game_dir}")
    if not override_dir.exists():
        errors.append(f"override_dir does not exist: {override_dir}")
    if not modules_dir.exists():
        errors.append(f"modules_dir does not exist: {modules_dir}")
    if not BUILD_DIR.exists():
        errors.append(f"build directory missing: {BUILD_DIR}")

    print(f"config: {config['_config_path']}")
    print(f"active_profile: {profile_name}")
    print(f"game_dir: {game_dir}")
    print(f"override_dir: {override_dir}")
    print(f"modules_dir: {modules_dir}")
    print(f"build_dir: {BUILD_DIR}")
    print()

    # Check script includes
    print("Checking script #include references...")
    include_errors = check_script_includes()
    if include_errors:
        errors.extend(include_errors)
        print(f"✗ Found {len(include_errors)} broken includes")
    else:
        print("✓ All includes resolve correctly")

    # Check compiled scripts
    print("Checking compiled scripts...")
    compile_errors = check_compiled_scripts()
    if compile_errors:
        print(f"⚠ {len(compile_errors)} scripts not yet compiled")
        # Don't treat as fatal error
    else:
        print("✓ All scripts compiled")

    print()
    if errors:
        print("status: FAIL")
        for err in errors:
            print(f"- {err}")
        raise SystemExit(1)

    print("status: OK")


if __name__ == "__main__":
    main()
