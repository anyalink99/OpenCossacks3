"""Select unowned interface TypeInfo fields that a fresh compile of the declaration group reproduces.

python discover.py INVENTORY_DIR [--check]
Targets: native tkInterface records (named, not '.NN') with unowned bytes whose name is declared by a unit of the
group (declarations/ and the upstream units listed in UPSTREAM). The generated witness takes the TypeInfo of each.
A field is selected when its bytes are unowned in the inventory and lie inside one opaque read of the current mixed
assembly, and its encoded model equals the native bytes (differences are reported and never selected).
Writes spec.json, witness/InterfaceWitness.dpr, selection.json, placements.json and recovery-targets.json.
"""
import argparse
from bisect import bisect_right
import csv
import json
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import interfaces as I  # noqa: E402

dsc = I.dsc
ROOT = I.ROOT
PREFIX = 'compiled_interface_declarations_30/'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)
# official Delphi 7 units recompiled from the reference source (their IntfUnit in the native TypeInfo names them):
# ShlObj (IShellFolder, IAutoComplete), HelpIntfs (help manager interfaces), Classes (IStringsAdapter,
# IDesignerNotify). The witness links no library DCU that depends on them.
UPSTREAM = {'decomp/reference/delphi7/Source/Rtl/Win/ShlObj.pas': 'decomp/reference/delphi7/manifest.json',
            'decomp/reference/delphi7/Source/Rtl/Common/HelpIntfs.pas': 'decomp/reference/delphi7/manifest.json',
            'decomp/reference/delphi7/Source/Rtl/Common/Classes.pas': 'decomp/reference/delphi7/manifest.json'}


def read(path):
    return (ROOT / path).read_bytes()


def manifest_view():
    manifest = json.loads(read('decomp/recovered/project.json'))
    if any(c['source'].startswith(PREFIX) for c in manifest['chunks']):
        from importlib.util import module_from_spec, spec_from_file_location
        spec = spec_from_file_location('compiled_intf30_physical', HERE / 'physical.py')  # this family's adapter
        physical = module_from_spec(spec)
        spec.loader.exec_module(physical)
        manifest = physical.prior_manifest(read, manifest)
    return manifest


def main(inventory, check):
    manifest = manifest_view()
    exe = read('decomp/game/cossacks.exe')
    native = dsc.Image(exe)
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    delta = code['va'] - code['raw_offset']
    free = bytearray(len(exe))
    for r in csv.DictReader(open(Path(inventory) / 'physical-ranges.csv', encoding='utf-8-sig')):
        if r['source_availability'] == 'no_accepted_pascal':
            a, b = int(r['file_start'], 16), int(r['file_end'], 16)
            free[a:b] = b'\1' * (b - a)
    reads = sorted((int(m.group(2), 16), int(m.group(2), 16) + int(m.group(3), 16))
                   for c in manifest['chunks'] for m in OPAQUE.finditer(read('decomp/recovered/' + c['source'])))
    starts = [a for a, _ in reads]

    def usable(off, size):
        j = bisect_right(starts, off) - 1
        return all(free[off:off + size]) and j >= 0 and off + size <= reads[j][1]
    lo, hi = dsc.code_range(native)
    targets = {}
    for (kind, name), cells in dsc.named_cells(native, lo, hi).items():
        if kind != 'tkInterface' or name.startswith('.') or len(cells) != 1:
            continue
        cell = next(iter(cells))
        _, real, lay = dsc.layout(native, cell)
        if any(free[native.off(cell + rel, w):native.off(cell + rel, w) + w].count(1) for _, rel, _, _, w in lay):
            targets[real] = cell
    files = sorted(I.EXP + 'declarations/' + p.name for p in (HERE / 'declarations').glob('*.pas')) + sorted(UPSTREAM)
    provenance = {p: dict(kind='declared', pin=I.EXP + 'declarations.json') for p in files if p.startswith(I.EXP)}
    provenance.update({p: dict(kind='upstream', pin=m) for p, m in UPSTREAM.items()})
    units = []
    for path in files:
        names = sorted(n for n in I.declared(read, path) if n in targets)
        if names:
            units.append((Path(path).stem, names))
    files = [p for p in files if Path(p).stem in {u for u, _ in units}]
    spec = dict(compiler='decomp/recovered/tools/Delphi7/bin/DCC32.EXE', library='decomp/recovered/tools/Delphi7/lib',
                files=files, provenance={p: provenance[p] for p in files}, dpr='witness/InterfaceWitness.dpr',
                interfaces={u: names for u, names in units})
    dpr = I.witness_source(units)
    reader = lambda p: dpr if p == I.EXP + spec['dpr'] else read(p)
    image = I.compile_group(reader, spec)
    records, place = I.derive(exe, image, spec, reader)
    selection, mismatch, refused = [], [], {}
    for ncell, (name, ccell, rows, why) in sorted(records.items()):
        if why:
            refused[name] = why
        for role, va, width, m in rows:
            off = native.off(va, width)
            if not usable(off, width):
                continue
            data, _ = dsc.encode(m, place.cells, width)
            row = [off, 'tkInterface.%s@%08x.%s' % (name, ncell, role), role, width, m, 'declarations']
            (selection if exe[off:off + width] == data else mismatch).append(row)
    selection.sort()
    used = {r[4][1] for r in selection if r[4][0] in ('self', 'ref')}
    placements = {k: dict(cell=place.cells[k], via=place.via[k]) for k in sorted(used)}
    spans = []
    for off, *_rest in selection:
        a, w = off + delta, _rest[2]
        if spans and spans[-1][1] == a:
            spans[-1][1] = a + w
        else:
            spans.append([a, a + w])
    outputs = {'spec.json': (json.dumps(spec, indent=1, sort_keys=True) + '\n').encode(),
               spec['dpr']: dpr,
               'selection.json': (json.dumps(selection, indent=0) + '\n').encode(),
               'placements.json': (json.dumps(placements, indent=1, sort_keys=True) + '\n').encode(),
               'recovery-targets.json': (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)] if spans else []),
                                                    separators=(',', ':')) + '\n').encode()}
    for name, data in outputs.items():
        path = HERE / name
        if check:
            dsc.require(path.read_bytes() == data, 'Different ' + name)
        else:
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(data)
    print(json.dumps(dict(targets=len(targets), paired=len(records), fields=len(selection),
                          bytes=sum(r[3] for r in selection), interfaces=sorted(n for n, *_ in records.values()),
                          mismatches=[r[1] for r in mismatch], refused=refused,
                          unpaired=sorted(n for n in targets if n not in {v[0] for v in records.values()}))))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    main(a.inventory, a.check)
