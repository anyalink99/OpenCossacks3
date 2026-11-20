"""Install three exact Delphi VCL overloads using their archived boundary witnesses."""

import argparse
from contextlib import ExitStack
import importlib.util
from pathlib import Path
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
SHARED = EXP / 'delphi-file-dialog-20261120'
SCOPE = {
    'fast-vcl-109': (
        ('Forms.KeyboardStateToShiftState', 0x4737CC,
         'function KeyboardStateToShiftState(const KeyboardState: TKeyboardState): TShiftState;'),
    ),
    'fast-vcl-120': (
        ('Grids.CalcAxis', 0x5EB2AC, 'procedure CalcAxis(var AxisInfo: TGridAxisDrawInfo; UseExtent: Integer);'),
        ('Grids.CalcAxis', 0x5EBFD4, 'function CalcAxis(const AxisInfo: TGridAxisDrawInfo;'),
    ),
}


def verify(home, install):
    spec = importlib.util.spec_from_file_location('_vcl_overload_shared', SHARED / 'verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    h = shared.load(shared.RTL, '_vcl_overload_abi')
    v, require, read = h.v, h.require, h.read
    from address_link import address_fields, closed_cfg

    native, index, manifest, pins = v.s.base.p.inputs()
    all_layers = [manifest['pascal'], *manifest['pascal_layers']]
    names = {f'{HERE.name}-{recipe[-3:]}' for recipe in SCOPE}
    occupied = [(f['va'], f['va'] + f['size']) for layer in all_layers if layer.get('module') not in names
                for f in layer['functions']]
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    report_path = HERE / 'proof.json'
    report_rel = report_path.relative_to(ROOT).as_posix()
    pin_path = HERE / 'inputs-sha256.json'
    hashes = {'decomp/' + path: digest for path, digest in h.inventory().items()}
    for path in (Path(__file__), SHARED / 'verify.py'):
        hashes[path.relative_to(ROOT).as_posix()] = h.digest(path)
    pending, proofs, sources = [], [], {}
    for recipe, functions in SCOPE.items():
        archive_path = EXP / recipe / 'proof.json'
        archive = read(archive_path)
        archive_pins = archive['pins']
        require(archive_pins['binary_sha256'] == pins['binary_sha256']
                and archive_pins['index_sha256'] == pins['index_sha256'], 'Frozen witness image or index changed')
        archive_pin_path = archive_path.with_name('inputs-sha256.json')
        for name, digest in read(archive_pin_path).items():
            path = v.D / name
            require(h.digest(path) == digest, 'Historical witness input changed: ' + name)
            hashes[path.relative_to(ROOT).as_posix()] = digest
        for path in (archive_path, archive_pin_path):
            hashes[path.relative_to(ROOT).as_posix()] = h.digest(path)

        seed, = [layer for layer in all_layers if layer.get('module') == recipe]
        layer = {key: val for key, val in seed.items() if key not in ('functions', 'module', 'claim', 'skipped')}
        compiled, text = shared.compile_owned(h, home / recipe, layer)
        entries = v.s.base.b.b.b.map_entries(text, compiled)
        mapped, idr = h.symbols(entries)
        for path in (*h.IDR, EXP / 'fast-vcl-120/native-identities.map'):
            hashes[path.relative_to(ROOT).as_posix()] = h.digest(path)
            for name, va in shared.IDR_LINE.findall(path.read_text()):
                idr[name.casefold()].add(int(va, 16))
        native_entries = {at for vas in idr.values() for at in vas}
        sources.update({row['path']: row['sha256'] for row in layer['sources']})
        installed = []
        for name, va, declaration in functions:
            unit, method = name.split('.', 1)
            witness, = [row for row in archive['zero_credit_dependencies'] if row['va'] == va and row['symbol'] == name]
            require(witness['status'] == 'zero_credit_dependency' and va in idr[name.casefold()],
                    'Previously observed native overload changed')
            choices = sorted(mapped[1, name.casefold()])
            ca = choices[witness['map_ordinal']]
            size = witness['size']
            end = va + size
            bounds = v.code_symbols(text, compiled, unit, allow_methods=True)
            top = bounds[ca]['upper_bound']
            chunk, = index['ranges'][str(va)]['chunks']
            require(len(choices) == 2 and ca == witness['compiled_va'] and ca+size <= top,
                    'Different overload addresses or MAP ownership')
            require(chunk == dict(start=va, end=end) and not any(va < at < end for at in native_entries),
                    'Native overload extent changed')
            require(not any(c['start'] < end and va < c['end'] for key, owner in index['ranges'].items()
                            if key != str(va) for c in owner['chunks']), 'Overload overlaps another native index owner')
            require(not any(lo < end and va < hi for lo, hi in occupied), 'Overload overlaps an installed Pascal/DCU body')
            for owner in ledger:
                if any(lo < end and va < hi for lo, hi in owner['ranges']):
                    require(owner['va'] == va and owner['ranges'] == [[va, end]] and report_rel in owner['proof_sources'],
                            'New overload overlaps ledger')
            source_root = home / recipe / layer['source_directory']
            source = h.source_check.source_owner(source_root, name, text, compiled, ca, size)
            require(source['declaration'].splitlines()[0] == declaration, 'Overload Pascal declaration differs')
            code = v.image_bytes(compiled, ca, size)
            raw = v.image_bytes(native, va, size)
            require(v.sha(code) == witness['compiled_sha256'] and v.sha(raw) == witness['native_sha256'],
                    'Fresh carrier or native witness bytes changed')
            pairs = {}
            for patch in witness['patches']:
                if patch['evidence'] == 'pinned_symbol_binding':
                    require(pairs.setdefault(patch['compiled_target'], patch['native_target']) == patch['native_target'],
                            'Conflicting archived address binding')
            ci = v.decode(code, ca)
            ni = v.decode(raw, va)
            closed_cfg(ci, ca, address_fields(ci, ca, compiled))
            closed_cfg(ni, va, address_fields(ni, va, native))
            patches = v.prove_body(code, ca, compiled, raw, va, native, pairs)
            require(patches == witness['patches'], 'Relocation proof differs from the archived witness')
            graph = dict(entry=ca, end=ca+size, upper_bound=top,
                         instructions=[[ins.address-ca, ins.size] for ins in ci])
            native_graph = dict(entry=va, end=end, upper_bound=end,
                                instructions=[[ins.address-va, ins.size] for ins in ni])
            body = dict(symbol=name, name=method, map_symbol=name, va=va, compiled_va=ca, size=size,
                        indexed_bytes=size, outside_index_bytes=0, native_chunks=[chunk], code=code.hex(),
                        native=raw.hex(), compiled_sha256=v.sha(code), native_sha256=v.sha(raw), patches=patches,
                        instruction_sizes=[ins.size for ins in ci], compiled_finally_handlers=[], status='full_pascal_exact',
                        graph=graph, native_graph=native_graph, profile='ordinary',
                        source=dict(source, path=f'{layer["source_directory"]}/{unit}.pas'),
                        archived_operand_witness=archive_path.relative_to(ROOT).as_posix())
            link = v.proof(body)
            require(v.replay_link(code, ca, compiled, va, link) == raw, 'Fresh VCL replay differs')
            installed.append(dict(unit=unit, name=method, va=va, size=size, indexed_bytes=size,
                                  instructions=len(ci), baseline_sha256=v.sha(raw), link_proof=link,
                                  file_offset=native.get_offset_from_rva(va-manifest['image_base'])))
            proofs.append(body)
            occupied.append((va, end))
        layer.update(module=f'{HERE.name}-{recipe[-3:]}', claim='Pinned overload MAP and fresh Delphi VCL replay.',
                     functions=installed)
        pending.append(layer)

    total = sum(body['size'] for body in proofs)
    report = dict(module=HERE.name, functions=proofs, accepted_count=len(proofs), full_native_bytes=total,
                  indexed_bytes=total, outside_index_bytes=0, sources=sources,
                  pins={key: value for key, value in pins.items() if key != 'manifest_sha256'},
                  source_edit_completed=False, runtime_tested=False)
    existing = [layer for layer in all_layers if layer.get('module') in names]
    if install:
        require(not existing and not report_path.exists() and not pin_path.exists(), 'Overloads already installed')
        manifest['pascal_layers'].extend(pending)
        (v.D / 'recovered/project.json').write_bytes(v.ENC(manifest))
        report_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
    else:
        require(existing == pending and report_path.read_bytes() == v.ENC(report), 'Fresh VCL overload proof differs')
        require(read(pin_path) == hashes, 'VCL overload proof inputs differ')
    print(f'{len(proofs)} VCL overloads / {total} bytes')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--work', type=Path, help='Directory for the fresh DLL/MAP builds')
    args = parser.parse_args()
    with ExitStack() as stack:
        home = args.work or Path(stack.enter_context(tempfile.TemporaryDirectory(prefix='d7vclover-')))
        verify(home.resolve(), args.install)


if __name__ == '__main__':
    main()
