"""Guarded physical inventory v8: inventory v7 with a byte-identical, memoised manifest encoder (PERF15).

    python decomp/experiments/source-inventory-v8-20261207/inventory.py --output DIR [--raw-ledger]

Inventory v7 (source-inventory-v7-20261205/inventory.py, SHA-256 pinned here and executed from its verified bytes,
unchanged) spends about 70 % of its time in tools/project_manifest.py's encode: the record's pre-revision views
re-encode the 0.4 GB legacy project.json (json.dumps with indent=2, pure Python in CPython 3.10) once per view and
every pre-revision layer file once per view (profile: .local/wave13/PERF15/profile.md). v8 replaces exactly one
binding before v7 runs: the module attribute ``project_manifest.encode`` (the encoder that record v3's
pre_revision_files and the absorption views call) by fast_encode.encode, which returns the same bytes for every
value (fast_encode.py's docstring; test_inventory.py compares both on synthetic data and on the real manifest and
layer files) and reuses, within this process only, the text of unchanged layers between views. No result of an
earlier process is read; every check of v7 and of the frozen inventory runs unchanged.

Every output file of v7 (summary.json, physical-ranges.csv, owners.json and the v4..v7 reports) is left exactly as
v7 writes it, so v7 and v8 outputs are byte-identical; v8's own inputs (this file, fast_encode.py, v7, the encoder
module) are pinned in DIR/source-inventory-v8.json with the encoder statistics.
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
FAST = HERE.relative_to(ROOT).as_posix() + '/fast_encode.py'
V7 = 'decomp/experiments/source-inventory-v7-20261205/inventory.py'
V7_SHA256 = '4c0f8e1da4054b8f47e13bd47c6d992d4ca503b7fe6cac66e62e061d7dcfa2d9'
STORAGE = 'tools/project_manifest.py'
STORAGE_SHA256 = 'd9343efa3a1f36bd2a7f5fe9580d76fd745094e0a02307bb3cc953ec71c6d206'
REPORT_V8 = 'source-inventory-v8.json'
if str(ROOT / 'tools') not in sys.path:
    sys.path.insert(0, str(ROOT / 'tools'))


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


import project_manifest as storage  # noqa: E402  (the module record v3 and the absorption views import)
require(hashlib.sha256((ROOT / STORAGE).read_bytes()).hexdigest() == STORAGE_SHA256
        and Path(storage.__file__).resolve() == (ROOT / STORAGE).resolve(), 'Pinned encoder module changed: ' + STORAGE)
fast = load_pinned(FAST, hashlib.sha256((ROOT / FAST).read_bytes()).hexdigest(), '_inventory_v8_fast_encode')
ORIGINAL_ENCODE = storage.encode
storage.encode = fast.encode  # the one rebinding (byte-identical encoder)

v7 = load_pinned(V7, V7_SHA256, '_inventory_v7_for_v8')


def run(output, raw_ledger=False):
    report, absorption = v7.run(output, raw_ledger)
    require(storage.encode is fast.encode, 'The encoder binding changed during the run')
    summary = json.loads((output / 'summary.json').read_bytes())
    require(summary['input_sha256'][V7] == V7_SHA256, 'The inventory ran another v7')
    pins = {p: hashlib.sha256((ROOT / p).read_bytes()).hexdigest() for p in (SELF, FAST, V7, STORAGE)}
    extra = dict(schema=1, inventory_v7=V7, input_sha256=pins, encoder=dict(fast.STATS),
                 primary_metric=report['primary_metric'])
    (output / REPORT_V8).write_text(json.dumps(extra, indent=1) + '\n', encoding='utf-8', newline='\n')
    return report, absorption


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--output', type=Path, default=ROOT / '.local/source-inventory-v8/physical')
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
                          current_view_adapters=len(report['current_view_adapters']),
                          encoder=dict(fast.STATS))), flush=True)


if __name__ == '__main__':
    main()
