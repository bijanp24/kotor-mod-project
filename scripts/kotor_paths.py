#!/usr/bin/env python3
"""Print resolved KOTOR paths for the active profile."""
from __future__ import annotations

from kotor_env import get_active_profile, load_config, expand_path


def main() -> None:
    config = load_config()
    profile_name, profile = get_active_profile(config)
    print(f"config: {config['_config_path']}")
    print(f"active_profile: {profile_name}")

    for key in ("game_dir", "override_dir", "modules_dir", "tools_dir"):
        value = profile.get(key, "")
        value = expand_path(value) if value else ""
        print(f"{key}: {value}")


if __name__ == "__main__":
    main()
