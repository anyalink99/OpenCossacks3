"""Replay each complete affected image chunk with all newly owned bytes inverted."""
import argparse
import sys
from unittest.mock import patch

import physical

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    with patch.dict(sys.modules, {'producer': physical.producer, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(args.install)
