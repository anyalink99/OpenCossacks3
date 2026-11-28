"""Replay every complete affected NASM chunk after poisoning all selected fields."""
import argparse
import sys
from unittest.mock import patch

import physical


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    with patch.dict(sys.modules, {'producer': physical.producer, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(args.install)


if __name__ == '__main__':
    main()
