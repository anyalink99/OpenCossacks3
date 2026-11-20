"""Verify and install Delphi 7 TThread priority read and method synchronization."""
import argparse
import importlib.util
from pathlib import Path
import tempfile

from thread_methods import CHECKS, PRIORITY, SYNC, THREADS, priority_bindings, sync_overloads

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
MODULE = HERE.name
GET_PRIORITY = 'Classes.TThread.GetPriority'
SCOPE = ((GET_PRIORITY, 0x42E098, 58), (SYNC, 0x42E240, 37))


def verify(home, install):
    shared_path = EXP / 'delphi-file-dialog-20261120/verify.py'
    spec = importlib.util.spec_from_file_location('_stock_thread_carrier', shared_path)
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    helper = shared.load(shared.RTL, '_thread_rtl_dependencies')
    v, require, read = helper.v, helper.require, helper.read
    native, index, manifest, pins = v.s.base.p.inputs()
    layer = shared.configuration(helper, manifest, 'rtl-thread', 'RTLThreadProbe.dpr')
    compiled, text = shared.compile_owned(helper, home, layer)
    entries = v.s.base.b.b.b.map_entries(text, compiled)
    mapped, idr = helper.symbols(entries)
    for path in helper.IDR:
        for name, va in shared.IDR_LINE.findall(path.read_text()):
            idr[name.casefold()].add(int(va, 16))
    bounds = v.code_symbols(text, compiled, 'Classes', allow_methods=True)
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    occupied = [(fn['va'], fn['va'] + fn['size']) for s in layers if s.get('module') != MODULE for fn in s['functions']]
    report_path = HERE / 'proof.json'
    pin_path = HERE / 'inputs-sha256.json'
    report_rel = report_path.relative_to(ROOT).as_posix()

    sync_ca, sync_pair = sync_overloads(helper, home, compiled, native, text, mapped, idr, index, ROOT, ledger)
    priority_ca, = mapped[1, GET_PRIORITY.casefold()]
    require(idr[GET_PRIORITY.casefold()] == {0x42E098}, 'Different native priority getter')
    compiled_entries = {GET_PRIORITY: priority_ca, SYNC: sync_ca}
    consumers = {}
    for name, va, size in SCOPE:
        end = va + size
        require(not any(a < end and va < b for a, b in occupied), 'Prior Pascal/DCU layer overlaps ' + name)
        for row in ledger:
            if any(a < end and va < b for a, b in row['ranges']):
                require(row['va'] == va and row['ranges'] == [[va, end]] and report_rel in row['proof_sources'],
                        'Conflicting ledger range')
        ca = compiled_entries[name]
        consumers[name] = ca, v.image_bytes(compiled, ca, size), va, v.image_bytes(native, va, size)
    pairs, evidence = {}, {}
    named = list(shared.named_calls(helper, entries, mapped, idr, compiled, native, consumers))
    named.extend(priority_bindings(helper, ROOT, native, compiled, mapped, idr, ledger))
    named.append(sync_pair)
    for ca, va, basis in named:
        require(pairs.setdefault(ca, va) == va, 'Conflicting ABI binding')
        evidence[ca] = dict(basis, compiled=ca, native=va)

    rows, functions = [], []
    for name, va, size in SCOPE:
        item = dict(symbol=name, va=va, size=size, native_chunks=[dict(start=va, end=va + size)],
                    native_bound=va + size)
        ca = compiled_entries[name]
        proof = helper.reg.prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs)
        source = helper.source_check.source_owner(home / helper.CARRIER, name, text, compiled, ca, size)
        proof['source'] = dict(source, path=f'{helper.CARRIER}/Classes.pas')
        rows.append(proof)
        functions.append(dict(unit='Classes', name=proof['name'], map_symbol=name, va=va, size=size,
                              indexed_bytes=size, instructions=len(proof['instruction_sizes']),
                              baseline_sha256=proof['native_sha256'], link_proof=v.proof(proof),
                              file_offset=native.get_offset_from_rva(va - manifest['image_base'])))

    total = sum(row['size'] for row in rows)
    used = {p['compiled_target'] for row in rows for p in row['patches'] if p['evidence'] == 'pinned_symbol_binding'}
    report = dict(module=MODULE, functions=rows, bindings={a: evidence[a] for a in sorted(used)},
                  pins={k: digest for k, digest in pins.items() if k != 'manifest_sha256'},
                  sources={entry['path']: entry['sha256'] for entry in layer['sources']},
                  accepted_count=len(rows), full_native_bytes=total, indexed_bytes=total, outside_index_bytes=0,
                  source_edit_completed=False, runtime_tested=False)
    layer.update(module=MODULE, claim='Delphi TThread priority read and method overload of Synchronize.',
                 functions=functions)
    paths = (HERE / 'verify.py', HERE / 'thread_methods.py', shared_path, shared.RTL / 'inputs-sha256.json',
             *(ROOT / path for path in (CHECKS, PRIORITY, THREADS)),
             *(v.D / 'recovered' / q['path'] for q in layer['sources']))
    hashes = {'decomp/' + name: digest for name, digest in helper.inventory().items()}
    hashes.update({p.relative_to(ROOT).as_posix(): helper.digest(p) for p in paths})
    existing = [q for q in layers if q.get('module') == MODULE]
    if install:
        require(not existing and not report_path.exists() and not pin_path.exists(), 'TThread methods already installed')
        manifest['pascal_layers'].append(layer)
        (v.D / 'recovered/project.json').write_bytes(v.ENC(manifest))
        report_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
    else:
        require(existing == [layer] and report_path.read_bytes() == v.ENC(report), 'Fresh TThread proof differs')
        require(read(pin_path) == hashes, 'Frozen TThread inputs differ')
    print(f'{len(rows)} TThread methods / {total} exact bytes')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--work', type=Path, help='New directory for the DLL/MAP and compiler log')
    args = parser.parse_args()
    if args.work:
        verify(args.work.resolve(), args.install)
    else:
        with tempfile.TemporaryDirectory(prefix='d7thr-') as temp:
            verify(Path(temp) / 'p', args.install)


if __name__ == '__main__':
    main()
