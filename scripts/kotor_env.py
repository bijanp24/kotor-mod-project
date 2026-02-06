#!/usr/bin/env python3
"""Shared helpers for KOTOR repo scripts."""
from __future__ import annotations

import json
import os
from pathlib import Path


REPO_ROOT = Path(__file__).resolve().parents[1]
CONFIG_PATH = REPO_ROOT / "scripts" / "kotor_config.json"
CONFIG_EXAMPLE_PATH = REPO_ROOT / "scripts" / "kotor_config.example.json"


def load_config() -> dict:
    if not CONFIG_PATH.exists():
        raise SystemExit(
            f"Missing config: {CONFIG_PATH}. "
            "Copy scripts/kotor_config.example.json to scripts/kotor_config.json and edit paths."
        )
    data = json.loads(CONFIG_PATH.read_text())
    data["_config_path"] = str(CONFIG_PATH)
    return data


def expand_path(path_value: str) -> str:
    return os.path.expandvars(os.path.expanduser(path_value))


def get_active_profile(config: dict) -> tuple[str, dict]:
    profile_name = config.get("active_profile", "macos")
    profiles = config.get("profiles", {})
    profile = profiles.get(profile_name, {})
    return profile_name, profile


def require_field(profile: dict, field: str) -> str:
    value = profile.get(field, "").strip()
    if not value:
        raise SystemExit(f"Missing required field '{field}' in active profile.")
    return expand_path(value)


def ensure_dir(path_value: str) -> Path:
    path = Path(expand_path(path_value))
    path.mkdir(parents=True, exist_ok=True)
    return path
