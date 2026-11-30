"""Check the published-property accessor (TPropInfo GetProc/SetProc/StoredProc) bindings and replay each complete affected image chunk."""
import argparse
import sys
from unittest.mock import patch

import physical


def main(install):
    physical.declared.verify(physical.producer.read)
    with patch.dict(sys.modules, {"producer": physical.producer, "physical": physical}):
        verifier = physical.load("verify")
    verifier.main(install)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--install", action="store_true")
    main(parser.parse_args().install)
