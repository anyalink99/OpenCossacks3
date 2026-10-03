#!/usr/bin/env python3
"""Windows-friendly entry point for the Cossacks reconstruction project."""
import os
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / 'toolchain' / 'c3'))


def main():
    os.chdir(ROOT)
    if len(sys.argv) < 2:
        sys.exit('Usage: python decomp.py setup|inventory|index|fingerprint|disasm|metadata|facts|supplement|seh|rtl|progress|check|build|match|verify|mixed')
    command, args = sys.argv[1], sys.argv[2:]
    if command == 'mixed':
        from fixed_image import main as mixed
        return mixed(args)
    if command == 'reviewed':
        from reviewed import main as reviewed
        return reviewed()
    if command == 'seh':
        from seh_supplement import main as seh
        return seh()
    if command == 'progress':
        from progress import main as progress
        return progress(args)
    if command == 'supplement':
        from supplement import main as supplement
        return supplement(args)
    if command == 'rtl':
        from rtl_catalog import main as rtl
        return rtl()
    if command == 'facts':
        from metadata_links import main as facts
        return facts()
    if command == 'setup':
        from setup_compiler import main as setup
        return setup(args)
    if command in ('inventory', 'index', 'fingerprint', 'disasm'):
        from inventory import main as inventory
        return inventory([command, *args])
    native = ROOT / 'target' / 'release' / ('decomp.exe' if os.name == 'nt' else 'decomp')
    if not native.is_file():
        sys.exit('Matching tool missing. Run cargo build --locked --release --bin decomp first.')
    return subprocess.call([str(native), *sys.argv[1:]], cwd=ROOT)


if __name__ == '__main__':
    try:
        sys.exit(main() or 0)
    except (OSError, ValueError, RuntimeError) as error:
        sys.exit(str(error))
