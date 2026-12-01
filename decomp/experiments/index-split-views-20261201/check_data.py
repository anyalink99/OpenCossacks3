"""Data checks v3: source-revision-views-20261130/check_data.py (SHA-pinned, unchanged) on the guarded inventory v3.

    python decomp/experiments/index-split-views-20261201/check_data.py --batch BATCH.json [--inventory DIR]

The v2 module is executed from its verified bytes with one name rebound: its HERE is this directory, so both places
where it names `HERE / 'inventory.py'` (the inventory it runs as a subprocess and the module whose Views assign each
listed data layer its pre-revision manifest) are inventory v3 of this directory. Its views.json, record checks,
sequence of layer checks, manifest views, peeling and the byte-exact restore of project.json are v2's code
unchanged. A publication route calls main(batch, inventory) as it called v2's.
"""
import argparse
import hashlib
from pathlib import Path
import sys
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
V2 = 'decomp/experiments/source-revision-views-20261130/check_data.py'
V2_SHA256 = 'c491df468fbbb113acd0d9297728036bb5dbc227f862893b576c7a2ab5202855'


def load_v2():
    data = (ROOT / V2).read_bytes()
    if hashlib.sha256(data).hexdigest() != V2_SHA256:
        raise ValueError('Pinned module changed: ' + V2)
    module = types.ModuleType('_check_data_v2_for_index_split')
    module.__file__ = str(ROOT / V2)
    exec(compile(data, str(ROOT / V2), 'exec'), module.__dict__)
    module.HERE = HERE  # inventory v3 (this directory) instead of inventory v2; nothing else is rebound
    return module


v2 = load_v2()
require = v2.require


def main(batch_path, inventory=None):
    return v2.main(batch_path, inventory)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--batch', type=Path, required=True,
                        help='batch.json with data_overlays, layer_checks and the expected source_bytes of this tree')
    parser.add_argument('--inventory', type=Path)
    args = parser.parse_args()
    main(args.batch, args.inventory)
