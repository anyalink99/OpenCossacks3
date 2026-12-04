"""Guarded physical inventory v6: inventory v5 (record v3) with the v5-absorption views; the two siblings composed.

    python decomp/experiments/source-inventory-v6-20261204/inventory.py --output DIR [--raw-ledger]

Inventory v5 (source-revision-record-v3-20261204/inventory.py, owner decision Q-ANONF-3) and inventory v5-absorption
(source-absorption-views-20261204/inventory.py, owner decision Q-XGLENUM-3 = A) both execute the SHA-pinned inventory
v4 unchanged and replace one object each: v5 rebinds v4's ``history`` (and v3's) to record v3; v5-absorption replaces
the Views class inventory v3's run() instantiates by v4's Views with view() extended (its install(base)). A tree with
a recorded C3-layer revision AND an absorbing layer needs both replacements; each sibling alone refuses it.

v6 executes both files from their verified bytes (SHA-256 pinned here), unchanged: v5's module (which loads and
rebinds the pinned v4) and then v5-absorption's install() applied to that same v4 module, exactly as v5-absorption's
run() applies it to its own copy. It runs v5's run() (v4's run, v5's pin checks and report) and afterwards
v5-absorption's post-checks (one Views instance, every listed adapter ran, its inputs pinned) and writes its report.
No check is added, removed or changed. This file and both wrappers are pinned in every inventory's input_sha256;
DIR/source-inventory-v6.json names them. On a tree with only one of the two features the result is that wrapper's.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SELF = Path(__file__).resolve().relative_to(ROOT).as_posix()
V5 = 'decomp/experiments/source-revision-record-v3-20261204/inventory.py'
V5_SHA256 = 'c12bca29d64a93012560b1b40615ca505b1f8f3b68b7019ff143d1148a50cfff'
V5A = 'decomp/experiments/source-absorption-views-20261204/inventory.py'
V5A_SHA256 = '2a2f6062c1a85f9f890029a53e8f9eb4313146cc5f1f835acdf0e7cffe8bc793'
REPORT_V6 = 'source-inventory-v6.json'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def load_pinned(path, digest, name):
    """The module at `path` executed from its verified bytes (refused unless SHA-256 `digest`)."""
    data = (ROOT / path).read_bytes()
    require(hashlib.sha256(data).hexdigest() == digest, 'Pinned module changed: ' + path)
    module = types.ModuleType(name)
    module.__file__ = str(ROOT / path)
    sys.modules[name] = module
    exec(compile(data, str(ROOT / path), 'exec'), module.__dict__)
    return module


def compose():
    """(v5, v5-absorption, v4, the Views class): both wrappers loaded, the views installed on v5's v4."""
    v5 = load_pinned(V5, V5_SHA256, '_inventory_v5_for_v6')
    v5a = load_pinned(V5A, V5A_SHA256, '_inventory_v5_absorption_for_v6')
    v4 = v5.v4
    require(v4.history is v5.history and v4.v3.history is v5.history, 'Inventory v5 did not bind record v3')
    require(v4.v3.Views is v4.Views, 'Inventory v4 views already replaced')
    views_class = v5a.install(v4)
    v4.v3.Views = views_class
    v4.PINNED = (*v4.PINNED, SELF, V5A)
    v5.PINNED = v4.PINNED
    return v5, v5a, v4, views_class


def run(output, raw_ledger=False):
    v5, v5a, v4, views_class = compose()
    report = v5.run(output, raw_ledger)  # v4's run + v5's record v3 pin checks and report
    # v5-absorption's post-checks of its run(), unchanged in substance
    require(len(views_class.instances) == 1, 'The inventory built other views')
    views = views_class.instances[0]
    require(views.absorbing is not None or not views.absorption_cut, 'No storage adapter ran')
    missing = sorted(set(views.absorption_cut) - set(views.absorption_applied))
    require(not missing, 'Listed adapters absent from the inventory chain: ' + ', '.join(missing))
    summary = json.loads((output / 'summary.json').read_bytes())
    files = (SELF, V5, V5A, v5a.ABSORPTION_VIEWS, v5a.TOOL, v5.V4, v5.TOOL)
    for path in files:
        require(path in summary['input_sha256'], 'Unpinned inventory v6 input ' + path)
    require(summary['input_sha256'][V5] == V5_SHA256 and summary['input_sha256'][V5A] == V5A_SHA256
            and summary['input_sha256'][v5.V4] == v5.V4_SHA256, 'The inventory ran other wrappers')
    absorption = dict(schema=1, inventory_v4=v5.V4, absorption_views=v5a.ABSORPTION_VIEWS,
                      input_sha256={p: summary['input_sha256'][p] for p in (V5A, v5a.ABSORPTION_VIEWS, v5a.TOOL, v5.V4)},
                      absorbing_layers=views.absorbing or [],
                      pre_absorption_adapters=sorted(n for n, k in views.absorption_applied.items() if k),
                      current_absorption_view_adapters=sorted(n for n, k in views.absorption_applied.items() if not k),
                      primary_metric=report['primary_metric'])
    (output / v5a.REPORT).write_text(json.dumps(absorption, indent=1) + '\n', encoding='utf-8', newline='\n')
    extra = dict(schema=1, inventory_v5=V5, inventory_v5_absorption=V5A,
                 input_sha256={p: summary['input_sha256'][p] for p in files},
                 recorded_revisions=report['record_check']['revisions'],
                 absorbing_layers=len(views.absorbing or []), primary_metric=report['primary_metric'])
    (output / REPORT_V6).write_text(json.dumps(extra, indent=1) + '\n', encoding='utf-8', newline='\n')
    return report, absorption


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--output', type=Path, default=ROOT / '.local/source-inventory-v6/physical')
    parser.add_argument('--raw-ledger', action='store_true', help='feed the ledger file itself to the frozen code')
    args = parser.parse_args()
    output = args.output.resolve()
    require(output != ROOT / 'decomp/experiments/native-index-audit-20261116/physical/report',
            'Refusing to overwrite the frozen tracked report')
    report, absorption = run(output, args.raw_ledger)
    print(json.dumps(dict(passed=True, primary_metric=report['primary_metric'], record_check=report['record_check'],
                          absorbing_layers=len(absorption['absorbing_layers']),
                          pre_absorption_adapters=len(absorption['pre_absorption_adapters']),
                          pre_revision_adapters=len(report['pre_revision_adapters']),
                          current_view_adapters=len(report['current_view_adapters']))), flush=True)


if __name__ == '__main__':
    main()
