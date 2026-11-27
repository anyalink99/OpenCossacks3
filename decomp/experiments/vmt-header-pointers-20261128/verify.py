"""Check the VMT header pointer selection and replay each complete affected image chunk."""
import argparse
import sys
from unittest.mock import patch

import physical


def main(install):
    physical.declared.emit(physical.producer.read)  # class identity, HIGHLOW, selected targets
    with patch.dict(sys.modules, {"producer": physical.producer, "physical": physical}):
        verifier = physical.load("verify")
    verifier.main(install)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--install", action="store_true")
    main(parser.parse_args().install)
