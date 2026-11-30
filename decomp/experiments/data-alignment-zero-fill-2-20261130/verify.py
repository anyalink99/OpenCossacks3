"""Check the zero alignment fill selection and replay each complete affected image chunk."""
import argparse
import sys
from unittest.mock import patch

import physical


def main(install):
    physical.declared.emit(physical.producer.read)  # native zeros, 4-byte boundary, CODE
    with patch.dict(sys.modules, {"producer": physical.producer, "physical": physical}):
        verifier = physical.load("verify")
    verifier.main(install)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--install", action="store_true")
    main(parser.parse_args().install)
