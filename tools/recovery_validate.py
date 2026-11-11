#!/usr/bin/env python3
"""Guarded validation with immutable historical execution and current proofs."""
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
if __name__ == '__main__':
    config = ROOT/'.local/recovery-config.json'
    core = json.loads(config.read_bytes()).get('core_python') if config.exists() else None
    if core and Path(core).resolve() != Path(sys.executable).resolve():
        if not Path(core).is_file():
            raise SystemExit('Configured core Python is missing; rerun tools/recovery.py setup')
        raise SystemExit(subprocess.run([core,str(Path(__file__).resolve()),*sys.argv[1:]]).returncode)
    sys.path.insert(0, str(ROOT/'decomp/experiments/validation-checkpoint-87'))
    from runner import main
    main()
