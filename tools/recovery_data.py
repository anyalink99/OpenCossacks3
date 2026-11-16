#!/usr/bin/env python3
"""Build the recovered mixed EXE with source-owned math data."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'decomp/toolchain/c3'))
from source_data import main

if __name__ == '__main__':
    from project_manifest import ensure
    ensure(Path(__file__).resolve().parents[1] / 'decomp/recovered')
    main()
