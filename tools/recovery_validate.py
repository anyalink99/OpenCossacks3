#!/usr/bin/env python3
"""Guarded validation with immutable historical execution and current proofs."""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1]/'decomp/experiments/validation-policy-80'))
from policy import main
if __name__ == '__main__':
    main()
