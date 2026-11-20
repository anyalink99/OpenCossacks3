"""Verify and install six stock VCL constructor bodies."""
import argparse
from copy import deepcopy
import importlib.util
from pathlib import Path
import tempfile

from constructor_bindings import extra

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SHARED = HERE.parent / 'delphi-file-dialog-20261120'
MODULE = HERE.name
SCOPE = (
    ('ComCtrls.TListColumns.Create', 0x4547E4),
    ('ComCtrls.TCustomListView.Create', 0x455FB8),
    ('StdCtrls.TCustomCombo.Create', 0x469A50),
    ('StdCtrls.TCustomListBox.Create', 0x46C714),
    ('Dialogs.TCommonDialog.Create', 0x43EA7C),
    ('Dialogs.TFindDialog.Create', 0x43FA00),
)


def verify(home, install, reuse):
    spec = importlib.util.spec_from_file_location('_vcl_stock_proof', SHARED / 'verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    shared.load(shared.RTL, '_vcl_ctor_runtime_slots')
    helper = shared.load(shared.VCL, '_vcl_ctor_carrier')
    v, require, read = helper.v, helper.require, helper.read

    native, index, manifest, pins = v.s.base.p.inputs()
    layer = deepcopy(helper.layer_seed(manifest))
    for key in ('functions', 'module', 'claim', 'skipped'):
        layer.pop(key, None)
    compiled, text = helper.carrier(home, layer, fresh=not reuse)
    entries = v.s.base.b.b.b.map_entries(text, compiled)
    mapped, idr = helper.symbols(entries)
    for path in helper.IDR:
        for name, address in shared.IDR_LINE.findall(path.read_text()):
            idr[name.casefold()].add(int(address, 16))
    runtime = v.ctor.runtime_pairs(text, compiled, native, v.D)
    compiled_runtime, native_runtime = tuple(zip(*(runtime[name] for name in
                                                         ('System.@ClassCreate', 'System.@AfterConstruction'))))
    bounds = {}
    for unit in sorted({name.split('.')[0] for name, _ in SCOPE}):
        bounds.update(v.code_symbols(text, compiled, unit, allow_methods=True))
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    report = HERE / 'proof.json'
    inputs = HERE / 'inputs-sha256.json'
    report_name = report.relative_to(ROOT).as_posix()
    occupied = [(f['va'], f['va'] + f['size']) for s in layers if s.get('module') != MODULE for f in s['functions']]
    native_entries = {at for addresses in idr.values() for at in addresses}
    bodies, graphs, sources = {}, {}, {}
    for name, va in SCOPE:
        require(idr[name.casefold()] == {va}, 'Native entry changed: ' + name)
        ca, = mapped[1, name.casefold()]
        extent, = index['ranges'][str(va)]['chunks']
        end = extent['end']
        size = end - va
        require(extent['start'] == va and not any(va < at < end for at in native_entries), 'Different native owner')
        require(not any(p['start'] < end and va < p['end'] for key, row in index['ranges'].items()
                        if key != str(va) for p in row['chunks']), 'Native index owner overlaps')
        require(not any(lo < end and va < hi for lo, hi in occupied), 'Installed code overlaps constructor')
        for owner in ledger:
            if any(lo < end and va < hi for lo, hi in owner['ranges']):
                require(owner['va'] == va and owner['ranges'] == [[va, end]]
                        and report_name in owner['proof_sources'], 'Ledger owner overlaps constructor')
        left, cg = v.ctor.constructor_body(compiled, ca, bounds[ca]['upper_bound'], compiled_runtime)
        right, ng = v.ctor.constructor_body(native, va, end, native_runtime)
        require(len(left) == len(right) == size, 'Constructor CFG size differs: ' + name)
        source = helper.source_check.source_owner(home / helper.CARRIER, name, text, compiled, ca, size)
        require(source['declaration'].startswith('constructor '), 'Not a Delphi constructor body')
        sources[name] = dict(source, path=f'{helper.CARRIER}/{name.split(".")[0]}.pas')
        bodies[name] = ca, left, va, right
        graphs[name] = cg, ng

    pairs, evidence = {}, {}
    for a, b, detail in shared.named_calls(helper, entries, mapped, idr, compiled, native, bodies):
        require(pairs.setdefault(a, b) == b, 'Conflicting constructor call')
        evidence[a] = dict(detail, compiled=a, native=b)
    for a, b, detail in extra(helper, compiled, native, index, manifest, ledger, mapped, idr, bodies):
        require(pairs.setdefault(a, b) == b, 'Conflicting constructor operand')
        evidence[a] = dict(detail, compiled=a, native=b)

    rows, functions = [], []
    for name, (ca, code, va, raw) in bodies.items():
        unit, method = name.split('.', 1)
        cg, ng = graphs[name]
        size = len(raw)
        patches = v.prove_body(code, ca, compiled, raw, va, native, pairs)
        proof = dict(va=va, compiled_va=ca, symbol=name, map_symbol=name, name=method, size=size,
                     compiled_sha256=v.sha(code), native_sha256=v.sha(raw), code=code.hex(), native=raw.hex(),
                     native_chunks=index['ranges'][str(va)]['chunks'], indexed_bytes=size, outside_index_bytes=0,
                     instruction_sizes=[i.size for i in v.decode(code, ca)], patches=patches,
                     compiled_finally_handlers=[], graph=cg, native_graph=ng, source=sources[name],
                     profile='constructor', status='full_pascal_exact')
        link = v.proof(proof)
        require(v.replay_link(code, ca, compiled, va, link) == raw, 'Constructor exact replay differs')
        rows.append(proof)
        functions.append(dict(unit=unit, name=method, map_symbol=name, va=va, size=size, indexed_bytes=size,
                              instructions=len(proof['instruction_sizes']), baseline_sha256=proof['native_sha256'],
                              link_proof=link, file_offset=native.get_offset_from_rva(va - manifest['image_base'])))
    layer.update(module=MODULE, claim='Stock Delphi VCL list control and file dialog constructors.', functions=functions)
    used = {p['compiled_target'] for row in rows for p in row['patches'] if p['evidence'] == 'pinned_symbol_binding'}
    total = sum(row['size'] for row in rows)
    proof_report = dict(module=MODULE, functions=rows, bindings={a: evidence[a] for a in sorted(used)},
                        accepted_count=len(rows), sources={q['path']: q['sha256'] for q in layer['sources']},
                        pins={k: digest for k, digest in pins.items() if k != 'manifest_sha256'},
                        full_native_bytes=total, indexed_bytes=total, outside_index_bytes=0,
                        source_edit_completed=False, runtime_tested=False)
    paths = (HERE / 'verify.py', HERE / 'constructor_bindings.py', SHARED / 'verify.py',
             shared.RTL / 'inputs-sha256.json', shared.RTL / 'verify.py', shared.VCL / 'inputs-sha256.json',
             *(v.D / 'recovered' / q['path'] for q in layer['sources']))
    hashes = {'decomp/' + name: digest for name, digest in helper.inventory().items()}
    hashes.update({p.relative_to(ROOT).as_posix(): helper.digest(p) for p in paths})
    existing = [q for q in layers if q.get('module') == MODULE]
    if install:
        require(not existing and not report.exists() and not inputs.exists(), 'Constructors already installed')
        manifest['pascal_layers'].append(layer)
        (v.D / 'recovered/project.json').write_bytes(v.ENC(manifest))
        report.write_bytes(v.ENC(proof_report))
        inputs.write_bytes(v.ENC(hashes))
    else:
        require(existing == [layer] and report.read_bytes() == v.ENC(proof_report), 'Fresh constructor proof differs')
        require(read(inputs) == hashes, 'Frozen input hashes differ')
    print(f'{len(rows)} VCL constructors / {total} exact bytes')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--install', type=Path, help='Install from an authenticated fresh VCLProbe142 build')
    mode.add_argument('--work', type=Path, help='New directory for a fresh proof and DLL/MAP')
    args = parser.parse_args()
    if args.work or args.install:
        verify((args.work or args.install).resolve(), bool(args.install), bool(args.install))
    else:
        with tempfile.TemporaryDirectory(prefix='d7ctor-') as work:
            verify(Path(work) / 'p', False, False)


if __name__ == '__main__':
    main()
