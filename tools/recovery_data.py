#!/usr/bin/env python3
"""Build the recovered mixed EXE with source-owned math data."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'decomp/toolchain/c3'))
import source_data

if __name__ == '__main__':
    from project_manifest import ensure
    ensure(Path(__file__).resolve().parents[1] / 'decomp/recovered')
    sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'decomp/experiments/fixed-map-bindings-127'))
    import install as binder
    from d7_unit_lifecycle_install import source_data_backend

    source_data.backend = source_data_backend(source_data.backend, binder)
    source_data.main()
