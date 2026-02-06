#!/usr/bin/env python3
"""Sync build outputs to Override/Modules based on the active profile."""
from __future__ import annotations

import shutil
from pathlib import Path

from kotor_env import get_active_profile, load_config, require_field, ensure_dir


REPO_ROOT = Path(__file__).resolve().parents[1]
BUILD_DIR = REPO_ROOT / "build"


def copy_glob(src_dir: Path, pattern: str, dest_dir: Path) -> int:
    count = 0
    for src in src_dir.glob(pattern):
        if not src.is_file():
            continue
        dest = dest_dir / src.name
        shutil.copy2(src, dest)
        count += 1
    return count


def main() -> None:
    config = load_config()
    profile_name, profile = get_active_profile(config)

    override_dir = ensure_dir(require_field(profile, "override_dir"))
    modules_dir = ensure_dir(require_field(profile, "modules_dir"))

    if not BUILD_DIR.exists():
        raise SystemExit(f"Missing build directory: {BUILD_DIR}")

    ncs_count = copy_glob(BUILD_DIR, "*.ncs", override_dir)
    mod_count = copy_glob(BUILD_DIR, "*.mod", modules_dir)
    erf_count = copy_glob(BUILD_DIR, "*.erf", modules_dir)

    print(f"profile: {profile_name}")
    print(f"override: {override_dir}")
    print(f"modules: {modules_dir}")
    print(f"synced .ncs: {ncs_count}")
    print(f"synced .mod: {mod_count}")
    print(f"synced .erf: {erf_count}")


if __name__ == "__main__":
    main()
