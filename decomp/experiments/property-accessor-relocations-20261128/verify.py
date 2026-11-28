"""Check field declarations, build the affected section with poisoned input, and compare all bytes."""
import argparse
import sys
from unittest.mock import patch

import physical as p
from witness import main as check_declarations

if __name__ == "__main__":
    cli = argparse.ArgumentParser()
    cli.add_argument("--install", action="store_true")
    args = cli.parse_args()
    check_declarations(None)
    with patch.dict(sys.modules, {"producer": p.producer, "physical": p}):
        verifier = p.load(p.OLD / "verify.py")
    verifier.main(args.install)
