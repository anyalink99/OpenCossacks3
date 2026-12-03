"""Data checks v5: source-revision-views-20261201/check_data.py (v4, SHA-pinned, unchanged) on inventory v5 and record v3.

    python decomp/experiments/source-revision-record-v3-20261204/check_data.py --batch BATCH.json [--inventory DIR]

Data checks v4 executes v3, which executes the v2 sequence (source-revision-views-20261130/check_data.py) with two
names of that v2 module rebound: HERE (the directory of the inventory it runs as a subprocess and whose Views assign
each data layer its pre-revision manifest) and `history` (the record tool that loads and ties the record before the
layer checks). v5 executes v4 from its verified bytes and rebinds the same two names once more: HERE is this
directory (inventory v5) and `history` is tools/recovery_source_revision_history_v3.py (record v2's tool with the
original proof located through the ledger and the symbol read as symbol|map_symbol|name, owner decision Q-ANONF-3).
The sequence of layer checks, the manifest views, peeling and the byte-exact restore of project.json are v2's code
unchanged. A publication route calls main(batch, inventory) as it called v4's.
"""
import argparse
import hashlib
from pathlib import Path
import sys
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
V4 = 'decomp/experiments/source-revision-views-20261201/check_data.py'
V4_SHA256 = 'efd3598a016f74818d70174cd4cc52d97f0b58f21c962c8d960498dfa9bf705b'
if str(ROOT / 'tools') not in sys.path:
    sys.path.insert(0, str(ROOT / 'tools'))
import recovery_source_revision_history_v3 as history  # noqa: E402


def load_v4():
    data = (ROOT / V4).read_bytes()
    if hashlib.sha256(data).hexdigest() != V4_SHA256:
        raise ValueError('Pinned module changed: ' + V4)
    module = types.ModuleType('_check_data_v4_for_record_v3')
    module.__file__ = str(ROOT / V4)
    exec(compile(data, str(ROOT / V4), 'exec'), module.__dict__)
    sequence = module.v3.v2
    sequence.HERE = HERE  # inventory v5 (this directory) instead of inventory v4
    sequence.history = history  # record v3's check on the joined record v1 + v2
    return module


v4 = load_v4()
require = v4.require


def main(batch_path, inventory=None):
    return v4.main(batch_path, inventory)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--batch', type=Path, required=True,
                        help='batch.json with data_overlays, layer_checks and the expected source_bytes of this tree')
    parser.add_argument('--inventory', type=Path)
    args = parser.parse_args()
    main(args.batch, args.inventory)
