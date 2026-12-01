"""Whole-EXE build of route 15: route 14's build.py, unchanged.

    python decomp/experiments/run-20261201-publication-15/build.py --cache PATH --workers 1 --nonce N

Route 15 carries no rounds, data layers or toolchain changes, so it runs exactly route 14's build entry
(decomp/experiments/run-20261201-publication-14/build.py, SHA-pinned in this route's inputs-sha256.json together with
route 14's cache_inputs.py): route 13's build.py with route 14's chain pins (route 14's inputs-sha256.json, frozen by
the audit since route 14 was published) and route 14's cache_inputs.py as iteration-149's TRANSPORT entry. The cache
context is therefore route 14's, entry for entry, and the canonical cache that route 14's validation warmed answers it.
This file only checks the two pins and calls route 14's main() in-process.
"""
import hashlib
import importlib.util
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
ROUTE14 = HERE.parent / 'run-20261201-publication-14'
REUSED = (ROUTE14 / 'build.py', ROUTE14 / 'cache_inputs.py')


def require(condition, message):
    if not condition:
        raise ValueError(message)


def check_reused(pins=None):
    if pins is None:
        pins = json.loads((HERE / 'inputs-sha256.json').read_bytes())
    for path in REUSED:
        name = path.relative_to(ROOT).as_posix()
        require(pins.get(name) == hashlib.sha256(path.read_bytes()).hexdigest(),
                'Reused route 14 module differs from the route pin: ' + name)


check_reused()
_spec = importlib.util.spec_from_file_location('_route15_route14_build', ROUTE14 / 'build.py')
build14 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(build14)
build13, CHAIN, TRANSPORT, check_pins = build14.build13, build14.CHAIN, build14.TRANSPORT, build14.check_pins


def main():
    check_reused()
    build14.main()


if __name__ == '__main__':
    main()
