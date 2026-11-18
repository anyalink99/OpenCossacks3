"""Fresh proof for the remaining three TActionLink property predicates."""

import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import shutil
import sys
import tempfile

HERE = Path(__file__).resolve().parent
D = HERE.parents[1]
ROOT = D.parent
VCL = HERE.parent / 'fast-vcl-117'
spec = importlib.util.spec_from_file_location('_action_link_vcl', VCL / 'build.py')
vcl = importlib.util.module_from_spec(spec)
spec.loader.exec_module(vcl)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

METHODS = {
    'IsCheckedLinked': (0x47011C, 36),
    'IsHelpLinked': (0x47016C, 52),
    'IsShortCutLinked': (0x4701A8, 64),
}
MODULE = 'action-link-properties'
SIZE = 19
FINALLY = 0x404D1C
CLASS_HELPER = 'System.@IsClass'
CLASS_HELPER_VA = 0x40470C
CLASS_CELL = 0x46F624


def read(path):
    return json.loads(path.read_bytes())


def sha(data):
    return hashlib.sha256(data).hexdigest()


def pins(seed):
    paths = {HERE / 'verify.py', VCL / 'build.py', VCL / 'class-cells.json',
             D / 'reference/delphi_metadata.json', D / 'reference/library_matches.json'}
    paths.update(D / 'recovered' / row['path'] for row in seed['sources'])
    paths.add(D / 'recovered' / vcl.UNIT / 'upstream.json')
    paths.add(D / 'reference/delphi7/Source/Vcl/ActnList.pas')
    for module in tuple(sys.modules.values()):
        file = getattr(module, '__file__', None)
        if file:
            path = Path(file).resolve()
            if path.suffix == '.py' and path.is_relative_to(D):
                paths.add(path)
    # importlib-loaded historical helpers are also enumerated by the VCL proof.
    paths.update(D / path for path in read(VCL / 'inputs-sha256.json') if path.endswith('.py'))
    return {path.relative_to(D).as_posix(): sha(path.read_bytes()) for path in sorted(paths)}


def source_contract(seed):
    recovered = D / 'recovered'
    for row in seed['sources']:
        assert sha((recovered / row['path']).read_bytes()) == row['sha256'], row['path']
    source = recovered / vcl.UNIT / 'ActnList.pas'
    original = D / 'reference/delphi7/Source/Vcl/ActnList.pas'
    assert source.read_bytes() == original.read_bytes()
    upstream = read(source.with_name('upstream.json'))
    assert sha(source.read_bytes()) == upstream['sources'][source.name]['sha256']
    for method in METHODS:
        pattern = rf'function TActionLink\.{method}: Boolean;\s*begin\s*Result := Action is TCustomAction;\s*end;'
        assert re.search(pattern, source.read_text()), method


def ownership(index, manifest):
    selected = {va for va, _ in METHODS.values()}
    for va in selected:
        assert [(c['start'], c['end']) for c in index['ranges'][str(va)]['chunks']] == [(va, va + SIZE)]
    for owner, row in index['ranges'].items():
        if int(owner) not in selected:
            for chunk in row['chunks']:
                assert all(chunk['end'] <= va or chunk['start'] >= va + SIZE for va in selected)
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert all(row['va'] + row['size'] <= va or row['va'] >= va + SIZE
                       for row in layer.get('functions', []) for va in selected)
    report = HERE.relative_to(ROOT).as_posix() + '/proof.json'
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] in selected:
            assert report in row['proof_sources'] and row['ranges'] == [[row['va'], row['va'] + SIZE]]
        else:
            assert all(end <= va or start >= va + SIZE for start, end in row['ranges'] for va in selected)


def prove(native, compiled, map_text):
    ptr = vcl.prior.ptr
    metadata = {row['name']: row for row in read(D / 'reference/delphi_metadata.json')['classes']}
    link_c, link_n = vcl.prior.class_identity(compiled, native, 'TActionLink')
    base_c, base_n = vcl.prior.class_identity(compiled, native, 'TBasicActionLink')
    action_c, action_n = vcl.prior.class_identity(compiled, native, 'TCustomAction')
    for name, compiled_vmt, native_vmt in [
        ('TActionLink', link_c, link_n), ('TBasicActionLink', base_c, base_n),
        ('TCustomAction', action_c, action_n),
    ]:
        assert native_vmt == metadata[name]['vmt']
        assert ptr(compiled, compiled_vmt - 40) == ptr(native, native_vmt - 40) == metadata[name]['size']
    assert ptr(compiled, ptr(compiled, link_c - 36)) == base_c
    assert ptr(native, ptr(native, link_n - 36)) == base_n
    assert CLASS_CELL == action_n - 76
    assert ptr(compiled, action_c - 76) == action_c and ptr(native, CLASS_CELL) == action_n
    assert relocation_types(compiled).get(action_c - 76) == relocation_types(native).get(CLASS_CELL) == 3

    entries = vcl.base.b.b.b.map_entries(map_text, compiled)

    def address(symbol):
        at, = {q['address'] for q in entries if q['symbol'] == symbol and q['segment'] == 1}
        return at

    library = read(D / 'reference/library_matches.json')
    assert any(row['symbol'] == CLASS_HELPER and int(row['address'], 16) == CLASS_HELPER_VA
               for row in library['matches'] + library['identities'])
    bindings = {address(CLASS_HELPER): CLASS_HELPER_VA, action_c - 76: CLASS_CELL}
    end_finally = address('System.@HandleFinally')
    symbols = code_symbols(map_text, compiled, 'ActnList', allow_methods=True)
    slots = {row['offset']: row['address'] for row in metadata['TActionLink']['virtual_methods']}
    rows = []
    for method, (va, slot) in METHODS.items():
        symbol = f'ActnList.TActionLink.{method}'
        at = address(symbol)
        assert slots[slot] == va == ptr(native, link_n + slot)
        assert ptr(compiled, link_c + slot) == at
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], end_finally)
        raw, native_graph = vcl.prior.managed.bounded(native, va, va + SIZE, FINALLY)
        # Self enters in EAX; the inherited Action at +16 goes into EAX for IsClass.
        # The Boolean result returns in AL through the saved-EBX epilogue.
        assert len(code) == len(raw) == SIZE and code[:6] == raw[:6] == bytes.fromhex('538bd88b4310')
        assert code[-2:] == raw[-2:] == bytes.fromhex('5bc3')
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                        finally_handlers=(FINALLY,))
        row = dict(name=symbol.split('.', 1)[1], symbol=symbol, map_symbol=symbol, va=va,
                   compiled_va=at, size=SIZE, indexed_bytes=SIZE, outside_index_bytes=0,
                   native_chunks=[dict(start=va, end=va + SIZE)], vmt_slot=slot,
                   code=code.hex(), native=raw.hex(), compiled_sha256=sha(code),
                   native_sha256=sha(raw), graph=graph, native_graph=native_graph,
                   patches=patches, instruction_sizes=[q.size for q in decode(code, at)],
                   compiled_finally_handlers=[end_finally], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(row)) == raw
        rows.append(row)
    return dict(functions=rows, abi=dict(receiver='TActionLink', convention='Delphi register',
                result='Boolean in AL', borrowed_action_offset=16,
                action_link_size=metadata['TActionLink']['size'],
                basic_action_link_size=metadata['TBasicActionLink']['size'],
                custom_action_size=metadata['TCustomAction']['size'],
                native_class_cell=CLASS_CELL, native_class_helper=CLASS_HELPER_VA),
                schema=1, module=MODULE, matched_count=len(rows),
                indexed_bytes=len(rows) * SIZE, full_native_bytes=len(rows) * SIZE,
                outside_index_bytes=0, source_edit_completed=False, runtime_tested=False)


def layer_for(seed, native, manifest, rows):
    layer = dict(seed, module=MODULE,
                 claim='Three TActionLink property predicates, 57 exact indexed Pascal bytes')
    layer['functions'] = [
        dict(name=row['name'], map_symbol=row['symbol'], unit='ActnList', va=row['va'],
             size=row['size'], indexed_bytes=row['indexed_bytes'],
             file_offset=native.get_offset_from_rva(row['va'] - manifest['image_base']),
             baseline_sha256=row['native_sha256'], instructions=len(row['instruction_sizes']),
             link_proof=vcl.proof(row)) for row in rows
    ]
    return layer


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--freeze-install', action='store_true')
    phase.add_argument('--probe', action='store_true')
    args = parser.parse_args()
    native, index, manifest, _ = vcl.base.p.inputs()
    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == vcl.MODULE]
    before = pins(seed)
    if not (args.probe or args.freeze_install):
        assert before == read(HERE / 'inputs-sha256.json')
    source_contract(seed)
    ownership(index, manifest)
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    shutil.copytree(D / 'recovered' / vcl.UNIT, out / vcl.UNIT,
                    ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    compiled = vcl.base.carrier_compile.compile_carrier(out, vcl.settings(manifest))
    assert (out / vcl.UNIT / 'ActnList.dcu').stat().st_size > 1000
    map_text = (out / vcl.UNIT / 'build/RTLProbe117.map').read_text()
    report = prove(native, compiled, map_text)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert pins(seed) == before
    layer = json.loads(vcl.ENC(layer_for(seed, native, manifest, report['functions'])))
    installed = [row for row in manifest['pascal_layers'] if row.get('module') == MODULE]
    if args.freeze_install:
        assert not installed
        with (HERE / 'inputs-sha256.json').open('xb') as file:
            file.write(vcl.ENC(before))
        with (HERE / 'proof.json').open('xb') as file:
            file.write(encoded)
        manifest['pascal_layers'].append(layer)
        (D / 'recovered/project.json').write_bytes((json.dumps(manifest, indent=2) + '\n').encode())
    elif not args.probe:
        assert installed == [layer]
        assert (HERE / 'proof.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True, bodies=len(METHODS), bytes=len(METHODS) * SIZE,
                          archive=str(out), probe=args.probe)))


if __name__ == '__main__':
    main()
