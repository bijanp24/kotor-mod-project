#!/usr/bin/env python3
"""Open the Override or Modules folder in the system file manager."""
from __future__ import annotations

import os
import platform
import subprocess
import sys
from pathlib import Path

from kotor_env import get_active_profile, load_config, require_field, expand_path


def open_path(path: Path) -> None:
    system = platform.system().lower()
    if system == "darwin":
        subprocess.check_call(["open", str(path)])
    elif system == "windows":
        os.startfile(str(path))
    else:
        subprocess.check_call(["xdg-open", str(path)])


def main() -> None:
    target = "override"
    if len(sys.argv) > 1:
        target = sys.argv[1].strip().lower()

    config = load_config()
    _, profile = get_active_profile(config)

    if target == "modules":
        folder = require_field(profile, "modules_dir")
    else:
        folder = require_field(profile, "override_dir")

    path = Path(expand_path(folder))
    open_path(path)


if __name__ == "__main__":
    main()
