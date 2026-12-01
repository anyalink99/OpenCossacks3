"""Data checks v4: index-split-views-20261201/check_data.py (SHA-pinned, unchanged) on the inventory v4 and record v2.

    python decomp/experiments/source-revision-views-20261201/check_data.py --batch BATCH.json [--inventory DIR]

Data checks v3 executes the v2 sequence (source-revision-views-20261130/check_data.py, SHA-pinned there) with its HERE
rebound to the inventory v3. v4 executes v3 from its verified bytes and rebinds two names of that v2 module: HERE is
this directory, so the inventory it runs as a subprocess and the module whose Views assign each listed data layer its
pre-revision manifest are inventory v4 (joined views v1 + v2); `history` is
tools/recovery_source_revision_history_v2.py, so the record it loads and ties to the frozen proofs before the layer
checks is the joined record v1 + v2 (v1's view functions, re-exported). The sequence of layer checks, the manifest
views, peeling and the byte-exact restore of project.json are v2's code unchanged. A publication route calls
main(batch, inventory) as it called v3's.
"""
import argparse
import hashlib
from pathlib import Path
import sys
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
V3 = 'decomp/experiments/index-split-views-20261201/check_data.py'
V3_SHA256 = '48d5eded7a906fc76020af244731b6ecd9ccddbde785a7ba391ee08041354011'
if str(ROOT / 'tools') not in sys.path:
    sys.path.insert(0, str(ROOT / 'tools'))
import recovery_source_revision_history_v2 as history  # noqa: E402


def load_v3():
    data = (ROOT / V3).read_bytes()
    if hashlib.sha256(data).hexdigest() != V3_SHA256:
        raise ValueError('Pinned module changed: ' + V3)
    module = types.ModuleType('_check_data_v3_for_revision_views_2')
    module.__file__ = str(ROOT / V3)
    exec(compile(data, str(ROOT / V3), 'exec'), module.__dict__)
    module.v2.HERE = HERE  # inventory v4 (this directory) instead of inventory v3
    module.v2.history = history  # record v1 + v2 joined; v1's view functions
    return module


v3 = load_v3()
require = v3.require


def main(batch_path, inventory=None):
    return v3.main(batch_path, inventory)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--batch', type=Path, required=True,
                        help='batch.json with data_overlays, layer_checks and the expected source_bytes of this tree')
    parser.add_argument('--inventory', type=Path)
    args = parser.parse_args()
    main(args.batch, args.inventory)
