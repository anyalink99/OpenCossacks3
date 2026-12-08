"""Select the import cells of bound resourcestring descriptors that rule.py accepts (linked-resource-descriptors-4).

python discover.py INVENTORY_DIR     write selection.json and recovery-targets.json
python discover.py --check           re-derive (no inventory) and require the committed selection

Descriptors: the records of linked-resource-descriptors-2-20261204 (selection.json `site`) and the records of
linked-resource-descriptors-20261128 whose import cell version 1 left unbound (cell 0). A cell is selected when
rule.import_cell accepts it and its 4 bytes are free: outside every manifest chunk row, installed Pascal body,
excluded reservation and (with an inventory) inside `no_accepted_pascal` bytes of the guarded inventory.
"""
import argparse
import csv
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + '/'
V1 = 'decomp/experiments/linked-resource-descriptors-20261128/'
V2 = 'decomp/experiments/linked-resource-descriptors-2-20261204/'
TAILS = ROOT / 'decomp/experiments/compiled-typeinfo-tails-20261130'
sys.path.insert(0, str(HERE))
import rule  # noqa: E402


def _load(name, path):
    spec = spec_from_file_location('lrd4_' + name, path)
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


dsc = _load('describe', TAILS / 'describe.py')
dt = _load('data', ROOT / 'decomp/experiments/initialized-globals-27-20261207/data.py')


def read(path):
    return (ROOT / path).read_bytes()


class Native:
    def __init__(self, blob):
        self.image = dsc.Image(blob)
        self.relocs = set(dt.relocations(self.image))
        self.sections = self.image.sections

    def secname(self, va):
        for start, size, raw, name in self.sections:
            if start <= va < start + size:
                return name
        return None

    def u32(self, va):
        return self.image.u(va)

    def read(self, va, n):
        return self.image.bytes(va, n)

    def off(self, va):
        return self.image.off(va, 1)


def descriptors(reader=read):
    """[(descriptor VA, identifier, label)] of the bound descriptors without an owned import cell."""
    out = []
    for r in json.loads(reader(V2 + 'selection.json'))['records']:
        out.append((r['site'], r['identifier'], '%s.%s' % (r['unit'], r['name'])))
    for ident, site, cell, _ in json.loads(reader(V1 + 'selection.json'))['records']:
        if not cell:
            out.append((site, ident, 'id%d' % ident))
    return sorted(set(out))


def functions(manifest, ledger):
    acc = {f['va'] for f in ledger['functions']}
    out, lrs = [], []
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('origin') != 'recovered_pascal':
            continue
        for f in layer['functions']:
            if f['va'] not in acc or not f.get('link_proof'):
                continue
            out.append((f['va'], f['size'], f['link_proof'].get('patches', [])))
            if f['name'] == 'LoadResString' and (f.get('map_symbol') or '').endswith('.LoadResString'):
                lrs.append(f['va'])
    return out, lrs


def taken(manifest):
    spans = [(c['file_offset'], c['file_offset'] + c['size']) for c in manifest['chunks']]
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        spans += [(f['file_offset'], f['file_offset'] + f['size']) for f in layer['functions']]
    return spans


def derive(native, manifest, ledger, reservations, free=None, own=()):
    """(selection rows, refusals {descriptor: reason})."""
    funcs, lrs = functions(manifest, ledger)
    rule_ok = len(lrs) == 1
    if not rule_ok:
        raise ValueError('System.LoadResString is not one installed accepted body')
    spans = [s for s in taken(manifest) if tuple(s) not in {tuple(x) for x in own}]
    rows, refused = [], {}
    for site, ident, label in descriptors():
        got = rule.import_cell(native, site, funcs, lrs[0])
        if isinstance(got, str):
            refused['%08x' % site] = got
            continue
        cell, reader = got
        off = native.off(cell)
        if any(a < off + 4 and off < b for a, b in spans) or any(a < cell + 4 and cell < b for a, b in reservations):
            refused['%08x' % site] = 'cell_already_produced_or_reserved'
            continue
        if free is not None and not all(free[off:off + 4]):
            refused['%08x' % site] = 'cell_owned_in_inventory'
            continue
        rows.append(dict(cell=cell, descriptor=site, identifier=ident, label=label, file_offset=off, **reader))
    return rows, refused


def inputs():
    manifest = json.loads(read('decomp/recovered/project.json'))
    ledger = json.loads(read('recovery/accepted.json'))
    reservations = [tuple(r) for r in json.loads(read(EXP + 'excluded-reservations.json'))]
    return Native(read('decomp/game/cossacks.exe')), manifest, ledger, reservations


def main(inventory, check):
    native, manifest, ledger, reservations = inputs()
    if check:
        own = [(r['file_offset'], r['file_offset'] + r['size']) for r in
               json.loads(read(EXP + 'proof.json')).get('added_chunks', [])] if (HERE / 'proof.json').exists() else []
        rows, refused = derive(native, manifest, ledger, reservations, own=own)
        if rows != json.loads(read(EXP + 'selection.json')):
            raise SystemExit('Different selection')
    else:
        free = bytearray(len(native.image.data))
        for r in csv.DictReader(open(Path(inventory) / 'physical-ranges.csv', encoding='utf-8')):
            if r['source_availability'] == 'no_accepted_pascal':
                a, b = int(r['file_start'], 16), int(r['file_end'], 16)
                free[a:b] = b'\1' * (b - a)
        rows, refused = derive(native, manifest, ledger, reservations, free)
        (HERE / 'selection.json').write_bytes((json.dumps(rows, indent=1) + '\n').encode())
        spans = [[r['cell'], r['cell'] + 4] for r in rows]
        (HERE / 'recovery-targets.json').write_bytes(
            (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)] if spans else []), separators=(',', ':')) + '\n').encode())
    reasons = {}
    for why in refused.values():
        reasons[why] = reasons.get(why, 0) + 1
    print(json.dumps(dict(selected=len(rows), bytes=4 * len(rows), refused=reasons)))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory', nargs='?')
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    main(a.inventory, a.check)
