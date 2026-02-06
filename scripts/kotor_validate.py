#!/usr/bin/env python3
"""Validate local KOTOR mod project configuration and paths."""
from __future__ import annotations

from pathlib import Path

from kotor_env import get_active_profile, load_config, require_field


REPO_ROOT = Path(__file__).resolve().parents[1]
BUILD_DIR = REPO_ROOT / "build"


def main() -> None:
    config = load_config()
    profile_name, profile = get_active_profile(config)

    game_dir = Path(require_field(profile, "game_dir"))
    override_dir = Path(require_field(profile, "override_dir"))
    modules_dir = Path(require_field(profile, "modules_dir"))

    errors: list[str] = []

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

    if errors:
        print("status: FAIL")
        for err in errors:
            print(f"- {err}")
        raise SystemExit(1)

    print("status: OK")


if __name__ == "__main__":
    main()
