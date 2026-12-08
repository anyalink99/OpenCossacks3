"""Guarded physical inventory v10: inventory v9 with source revisions and absorptions undone in their recorded order.

    python decomp/experiments/source-inventory-v10-20261208/inventory.py --output DIR [--raw-ledger]

A storage adapter frozen before both a source absorption and later source revisions receives a view in which the
absorbing layers from its absorption group onwards (source-absorption-views-20261204) and the recorded revisions from
its revision group onwards (views.json, views v2) are undone. Inventory v6 composes the two by undoing every
absorption first and every revision after that, which is the reverse of their history only while every revision
newer than an undone absorption leaves the absorbed layers alone. The frmDWSDebugger revision (wave 14 THUNK16,
recorded after round 355's absorption, cc9d41903) retires rows of round 151, a layer round 355 absorbed from, so its
recorded row positions refer to the post-absorption layer: absorption-first rebuilt round 151's file as d04e9dc4 and
initialized-globals-2-20261130, which pins the original (1aa7d547), stopped with 'Changed input'.

v10 executes inventory v9 (SHA-256 pinned, which executes v8, v7 and v6 the same way) unchanged and replaces one class:
the Views class v6's composition installs (v5-absorption's AbsorptionViews on v4) is subclassed by ChronologicalViews,
whose view() undoes the adapter's revisions and absorptions newest first by chronology.json (for each absorbing layer,
how many recorded revisions precede its absorption commit; check_chronology.py verifies it against Git):
revision steps with the record's own pre_revision_manifest / pre_revision_files on the record cut to the revisions not
yet undone, absorption steps with v5-absorption's pre_absorption_files, each step reading the previous step's files.
Each step keeps all checks of the functions it calls (layer ties, row identities, positions, bundle hashes).

Only when an undone revision is newer than an undone absorption does v10 differ from v6: otherwise view() is
AbsorptionViews.view itself (absorption first, then v4's revision view), so a tree without such an adapter gets
exactly v9's inventory. v10 adds no acceptance rule: every adapter still checks its own pins, so a view is used only if
the rebuilt files hash to what the adapter froze (here round 151 at 1aa7d547). An absorbing layer without a
chronology.json entry is refused when an adapter needs the order. This file and chronology.json are read through the
inventory's reader (pinned in input_sha256); DIR/source-inventory-v10.json names them and the adapters that got the
chronological view.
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
CHRONOLOGY = HERE.relative_to(ROOT).as_posix() + '/chronology.json'
V9 = 'decomp/experiments/source-inventory-v9-20261207/inventory.py'
V9_SHA256 = 'bebb873cc28130df4afa02f279e55e472ddd7c437b570a997e30af80738fcf9e'
REPORT_V10 = 'source-inventory-v10.json'
if str(ROOT / 'tools') not in sys.path:
    sys.path.insert(0, str(ROOT / 'tools'))
import recovery_source_revision_history as revisions_v1  # noqa: E402  (the pre-revision views views v2 applies)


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


def check_chronology(value):
    """layer -> recorded_revisions_before, from a schema-1 chronology.json."""
    require(isinstance(value, dict) and set(value) == {'schema', 'meaning', 'absorptions'} and value['schema'] == 1
            and isinstance(value['absorptions'], list), 'Invalid chronology.json')
    out = {}
    for item in value['absorptions']:
        require(isinstance(item, dict) and set(item) == {'layer', 'commit', 'recorded_revisions_before'}
                and isinstance(item['layer'], str) and item['layer'] not in out
                and isinstance(item['recorded_revisions_before'], int) and item['recorded_revisions_before'] >= 0,
                'Invalid chronology entry')
        out[item['layer']] = item['recorded_revisions_before']
    return out


def plan(first, total, start, before):
    """Undo steps newest first: [('revision', lo, hi) | ('absorption', lo, hi)] for revisions[first:total] and the
    absorbing layers [start:len(before)], where absorption j follows revisions[:before[j]] and precedes the rest.
    None when the order is v6's (every undone absorption newer than every undone revision)."""
    require(all(a <= b for a, b in zip(before, before[1:])), 'Absorptions out of their recorded order')
    require(all(0 <= b <= total for b in before), 'Absorption chronology beyond the record')
    undone = range(start, len(before))
    if first == total or not undone or before[start] >= total:
        return None
    events = [((i, 1, 0), 'revision', i) for i in range(first, total)] + \
             [((before[j], 0, j), 'absorption', j) for j in undone]
    steps = []
    for _, kind, index in sorted(events, reverse=True):
        if steps and steps[-1][0] == kind and steps[-1][1] == index + 1:
            steps[-1][1] = index
        else:
            steps.append([kind, index, index + 1])
    return [tuple(s) for s in steps]


def apply(steps, reader, manifest, record, absorption):
    """(manifest view, [files of each step]) for `steps` applied to `manifest` read through `reader`."""
    chain = []
    for kind, lo, hi in steps:
        if kind == 'revision':
            cut = dict(record, revisions=record['revisions'][:hi])
            files = revisions_v1.pre_revision_files(reader, manifest, cut, lo)
            manifest = revisions_v1.pre_revision_manifest(manifest, cut, lo)
            reader = revisions_v1.overlay(reader, files)
        else:
            require(len(absorption.absorbing_layers(manifest)) == hi, 'Absorbing layers out of their recorded order')
            layers, files = absorption.pre_absorption_files(reader, manifest, lo)
            manifest = dict(manifest, pascal_layers=layers)
            reader = absorption.overlay(reader, files)
        chain.append((kind, files))
    return manifest, chain


def install(base, absorption):
    """ChronologicalViews: `base` (v6's AbsorptionViews) with view() undoing in the recorded order."""

    class ChronologicalViews(base):
        chronological = {}

        def chronology(self, reader):
            if not hasattr(self, '_chronology'):
                reader(SELF)
                self._chronology = check_chronology(json.loads(reader(CHRONOLOGY)))
            return self._chronology

        def view(self, name, reader, manifest):
            self.load(reader, manifest)
            self.absorption_load(reader, manifest)
            first, start = self.first(name), self.absorption_first(name)
            total = len(self.record['revisions'])
            chronology = self.chronology(reader)
            if start == len(self.absorbing) or first == total:
                return super().view(name, reader, manifest)
            missing = [m for m in self.absorbing if m not in chronology]
            require(not missing, 'Absorbing layer without a chronology.json entry: ' + ', '.join(missing))
            steps = plan(first, total, start, [chronology[m] for m in self.absorbing])
            if steps is None:
                return super().view(name, reader, manifest)
            self.applied[name] = total - first
            self.absorption_applied[name] = len(self.absorbing) - start
            ChronologicalViews.chronological[name] = steps
            layers = manifest['pascal_layers']
            key = (id(layers), first, start)
            cache = self.__dict__.setdefault('_chronological_cache', {})
            if key not in cache:
                # keep `layers` referenced so its id cannot be reused by another list while cached
                cache[key] = (layers, *apply(steps, reader, manifest, self.record, absorption))
            _, view, chain = cache[key]
            for kind, files in chain:
                reader = (revisions_v1 if kind == 'revision' else absorption).overlay(reader, files)
            # as v2's and v5-absorption's views: only the layers come from the cache; every other field (the chunks
            # the composed adapters peel) is this call's own
            return dict(manifest, pascal_layers=view['pascal_layers']), reader

    return ChronologicalViews


v9 = load_pinned(V9, V9_SHA256, '_inventory_v9_for_v10')
v6 = v9.v8.v7.v6
_compose = v6.compose
INSTALLED = []


def compose():
    """v6's composition (as v7 and v9 bound it), then ChronologicalViews where v6 installed the absorption views."""
    v5, v5a, v4, views_class = _compose()
    require(v4.v3.Views is views_class, 'Inventory v6 did not install the absorption views')
    chronological = install(views_class, v5a)
    v4.v3.Views = chronological
    v4.PINNED = (*v4.PINNED, SELF, CHRONOLOGY, V9)
    v5.PINNED = v4.PINNED
    INSTALLED.append(chronological)
    return v5, v5a, v4, views_class  # v6's post-checks read views_class.instances (subclass instances included)


v6.compose = compose


def run(output, raw_ledger=False):
    report, absorption = v9.run(output, raw_ledger)
    require(len(INSTALLED) == 1, 'The inventory composed twice')
    summary = json.loads((output / 'summary.json').read_bytes())
    files = (SELF, CHRONOLOGY, V9)
    for path in files:
        require(path in summary['input_sha256'], 'Unpinned inventory v10 input ' + path)
    require(summary['input_sha256'][V9] == V9_SHA256, 'The inventory ran another v9')
    steps = INSTALLED[0].chronological
    extra = dict(schema=1, inventory_v9=V9, chronology=CHRONOLOGY,
                 input_sha256={p: summary['input_sha256'][p] for p in files},
                 chronological_adapters={n: [list(s) for s in steps[n]] for n in sorted(steps)},
                 primary_metric=report['primary_metric'])
    (output / REPORT_V10).write_text(json.dumps(extra, indent=1) + '\n', encoding='utf-8', newline='\n')
    return report, absorption


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--output', type=Path, default=ROOT / '.local/source-inventory-v10/physical')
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
                          chronological_adapters=sorted(INSTALLED[0].chronological))), flush=True)


if __name__ == '__main__':
    main()
