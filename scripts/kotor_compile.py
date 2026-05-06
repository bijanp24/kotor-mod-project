#!/usr/bin/env python3
"""
kotor_compile.py - Script compilation automation for KOTOR mod project

Compiles all standalone NWScript files (.nss) to bytecode (.ncs) using nwnnsscomp.
Include files (libraries) are not compiled directly - they're inlined during compilation.

Requires:
- nwnnsscomp (from xoreos-tools, KotOR Scripting Tool, or standalone)
- Compiler must be in PATH or specified via --compiler flag
"""

import os
import subprocess
import sys
from pathlib import Path

# Include files that should NOT be compiled (no main() or StartingConditional())
INCLUDE_ONLY = {
    'zz_e_util_globals.nss',
    'zz_e_util_spawn.nss',
    'zz_e_util_door.nss',
    'zz_e_util_journal.nss',
    'zz_e_util_give.nss',
    'zz_e_util_check.nss',
    'zz_e_quest_state.nss',
    'zz_e_const_dera.nss',
}

def find_compiler():
    """Try to find nwnnsscomp in common locations."""
    # Check PATH first
    from shutil import which
    if which('nwnnsscomp'):
        return 'nwnnsscomp'

    # Common Windows locations
    win_paths = [
        'C:\\KotOR-Tools\\nwnnsscomp.exe',
        'C:\\Program Files (x86)\\KotOR Scripting Tool\\nwnnsscomp.exe',
    ]
    for path in win_paths:
        if os.path.exists(path):
            return path

    return None

def compile_script(script_path, output_dir, include_dirs, compiler='nwnnsscomp'):
    """Compile a single NWScript file to bytecode."""
    script_name = os.path.basename(script_path)

    # Build include path arguments
    include_args = []
    for inc_dir in include_dirs:
        include_args.extend(['-i', inc_dir])

    cmd = [
        compiler,
        '-c',  # Compile
        '-o', output_dir,  # Output directory
        *include_args,
        script_path
    ]

    try:
        result = subprocess.run(cmd, capture_output=True, text=True, check=True)
        return True, script_name
    except subprocess.CalledProcessError as e:
        return False, f"{script_name}: {e.stderr}"
    except FileNotFoundError:
        return False, f"Compiler not found: {compiler}"

def main():
    # Project paths
    project_root = Path(__file__).parent.parent
    src_scripts = project_root / 'src' / 'scripts'
    engine_dir = src_scripts / 'engine'
    content_dir = src_scripts / 'content'
    build_dir = project_root / 'build'

    # Ensure build directory exists
    build_dir.mkdir(exist_ok=True)

    # Find compiler
    compiler = find_compiler()
    if not compiler:
        print("ERROR: nwnnsscomp not found!")
        print("Install xoreos-tools or KotOR Scripting Tool, or add to PATH")
        return 1

    print(f"Using compiler: {compiler}")
    print(f"Output directory: {build_dir}")
    print()

    # Collect all .nss files
    all_scripts = []
    for directory in [engine_dir, content_dir]:
        if directory.exists():
            all_scripts.extend(directory.glob('*.nss'))

    # Filter out include-only files
    compilable = [s for s in all_scripts if s.name not in INCLUDE_ONLY]

    print(f"Found {len(all_scripts)} total scripts")
    print(f"Skipping {len(INCLUDE_ONLY)} include files")
    print(f"Compiling {len(compilable)} standalone scripts")
    print()

    # Compile each script
    include_dirs = [str(engine_dir), str(content_dir)]
    success_count = 0
    failed = []

    for script in sorted(compilable):
        success, message = compile_script(
            str(script),
            str(build_dir),
            include_dirs,
            compiler
        )

        if success:
            success_count += 1
            print(f"✓ {message}")
        else:
            failed.append(message)
            print(f"✗ {message}")

    # Summary
    print()
    print(f"Compilation complete: {success_count}/{len(compilable)} succeeded")

    if failed:
        print()
        print("FAILED:")
        for err in failed:
            print(f"  - {err}")
        return 1

    return 0

if __name__ == '__main__':
    sys.exit(main())
