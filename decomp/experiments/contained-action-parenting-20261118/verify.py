"""Exact Delphi 7 proof of three TContainedAction parenting overrides."""

import argparse
import importlib.util
import json
from pathlib import Path
import shutil
import struct
import tempfile

HERE = Path(__file__).resolve().parent
STREAMING = HERE.parent / 'contained-action-streaming-20261118'
spec = importlib.util.spec_from_file_location('_action_streaming_proof', STREAMING / 'verify.py')
streaming = importlib.util.module_from_spec(spec)
spec.loader.exec_module(streaming)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

shared = streaming.shared
vcl = shared.vcl
D = shared.D
ROOT = shared.ROOT
sha = shared.sha
read = shared.read
MODULE = 'contained-action-parenting'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
METHODS = {
    'GetParentComponent': (0x46FB54, 16, -14),
    'HasParent': (0x46FB64, 15, -15),
    'SetParentComponent': (0x46FC44, 41, -8),
}


def metadata(image):
    path = D / 'reference/delphi_metadata.json'
    report = read(path)
    assert report['input_sha256'] == sha(bytes(image.__data__))
    return {row['name']: row for row in report['classes']}


def dynamic_slots(image, vmt):
    table = vcl.prior.ptr(image, vmt - 48)
    count, = struct.unpack('<H', image_bytes(image, table, 2))
    selectors = struct.unpack(f'<{count}h', image_bytes(image, table + 2, count * 2))
    targets = struct.unpack(f'<{count}I', image_bytes(image, table + 2 + count * 2, count * 4))
    assert len(set(selectors)) == count
    return dict(zip(selectors, targets))


def native_ownership(image, index, manifest, classes):
    spans = {va: va + size for va, size, _ in METHODS.values()}

    def overlaps(lo, hi):
        return any(lo < end and va < hi for va, end in spans.items())

    for row in index['ranges'].values():
        assert not any(overlaps(c['start'], c['end']) for c in row['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(overlaps(row['va'], row['va'] + row['size']) for row in layer.get('functions', []))
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] in spans:
            assert REPORT in row['proof_sources'] and row['ranges'] == [[row['va'], spans[row['va']]]]
        else:
            assert not any(overlaps(start, end) for start, end in row['ranges'])
    assert all(a <= b for a, b in zip(list(spans.values()), list(spans)[1:]))
    for cls in classes.values():
        for item in cls['virtual_methods'] + cls['dynamic_methods']:
            assert all(not va < item['address'] < end for va, end in spans.items()), item

    audit_path = D / 'experiments/native-index-completion-20261116/entries/report.json'
    audit = {row['va']: row for row in read(audit_path)['entries'] if row['va'] in spans}
    receiver = classes['TContainedAction']
    slots = dynamic_slots(image, receiver['vmt'])
    metadata_slots = {r['index']: r['address'] for r in receiver['dynamic_methods']}
    rows = {}
    for method, (va, size, selector) in METHODS.items():
        assert slots[selector] == metadata_slots[selector] == va
        code, graph = vcl.prior.managed.bounded(image, va, va + size, shared.FINALLY)
        assert len(code) == size
        evidence = audit[va]['evidence']
        assert audit[va]['candidate_ranges'] == [[va, va + size]]
        assert sha(code) == evidence['code_sha256']
        assert not any(evidence.get(key) for key in ['known_extent_conflicts', 'new_candidate_conflicts',
                                                     'external_or_indirect_jumps'])
        assert not any(item['interior'] for item in evidence.get('indexed_incoming', []))
        rows[method] = dict(va=va, size=size, selector=selector, native_graph=graph,
                            native=code.hex(), sha256=sha(code), receiver_vmt=receiver['vmt'])
    return rows


def prove(native, compiled, map_text, classes, native_rows, manifest):
    ptr = vcl.prior.ptr
    vmts = {}
    for name in ['TContainedAction', 'TBasicAction', 'TComponent', 'TCustomActionList']:
        cv, nv = vcl.prior.class_identity(compiled, native, name)
        assert nv == classes[name]['vmt']
        assert ptr(compiled, cv - 40) == ptr(native, nv - 40) == classes[name]['size']
        vmts[name] = (cv, nv)
    for column, image in enumerate((compiled, native)):
        leaf, base, component = [vmts[name][column] for name in ('TContainedAction', 'TBasicAction', 'TComponent')]
        assert ptr(image, ptr(image, leaf - 36)) == base
        assert ptr(image, ptr(image, base - 36)) == component

    entries = vcl.base.b.b.b.map_entries(map_text, compiled)

    def address(symbol):
        at, = {q['address'] for q in entries if q['symbol'] == symbol and q['segment'] == 1}
        return at

    slot_c = dynamic_slots(compiled, vmts['TContainedAction'][0])
    fallback_c = dynamic_slots(compiled, vmts['TComponent'][0])
    fallback_n = dynamic_slots(native, vmts['TComponent'][1])
    bindings = {}
    for method, selector, va in [('GetParentComponent', -14, 0x42E7F0), ('HasParent', -15, 0x42E7C0)]:
        symbol = f'Classes.TComponent.{method}'
        assert fallback_c[selector] == address(symbol) and fallback_n[selector] == va
        bindings[address(symbol)] = va

    list_c, list_n = vmts['TCustomActionList']
    cell_c, cell_n = list_c - 76, list_n - 76
    assert cell_n == 0x46F264 and ptr(compiled, cell_c) == list_c and ptr(native, cell_n) == list_n
    assert relocation_types(compiled).get(cell_c) == relocation_types(native).get(cell_n) == 3
    bindings[cell_c] = cell_n
    helper, helper_va = shared.CLASS_HELPER, shared.CLASS_HELPER_VA
    library = read(D / 'reference/library_matches.json')
    assert any(row['symbol'] == helper and int(row['address'], 16) == helper_va
               for row in library['matches'] + library['identities'])
    bindings[address(helper)] = helper_va
    setter = 'ActnList.TContainedAction.SetActionList'
    va = streaming.SET_ACTION_LIST
    installed, = [row for layer in manifest['pascal_layers'] for row in layer.get('functions', [])
                  if row['va'] == va and row['map_symbol'] == setter]
    assert sha(image_bytes(native, va, installed['size'])) == installed['baseline_sha256']
    bindings[address(setter)] = va

    end_finally = address('System.@HandleFinally')
    symbols = code_symbols(map_text, compiled, 'ActnList', allow_methods=True)
    functions = []
    prefixes = {'GetParentComponent': '8b505c', 'HasParent': '83785c00',
                'SetParentComponent': '53568bf28bd8f6431c01'}
    for method, row in native_rows.items():
        symbol = f'ActnList.TContainedAction.{method}'
        at = address(symbol)
        assert slot_c[row['selector']] == at
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], end_finally)
        raw = bytes.fromhex(row['native'])
        prefix = bytes.fromhex(prefixes[method])
        assert len(code) == len(raw) == row['size'] and code.startswith(prefix) and raw.startswith(prefix)
        va = row['va']
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                       finally_handlers=(shared.FINALLY,))
        function = dict(row, name=symbol.split('.', 1)[1], symbol=symbol, map_symbol=symbol,
                        compiled_va=at, compiled_sha256=sha(code), native_sha256=sha(raw),
                        code=code.hex(), graph=graph, indexed_bytes=0, outside_index_bytes=row['size'],
                        loaded_native_intervals=[[va, va + row['size']]], native_chunks=[], patches=patches,
                        instruction_sizes=[ins.size for ins in decode(code, at)],
                        compiled_finally_handlers=[end_finally], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(function)) == raw
        functions.append(function)
    return dict(schema=1, module=MODULE, functions=functions, matched_count=len(functions),
                full_native_bytes=sum(r['size'] for r in functions), indexed_bytes=0,
                outside_index_bytes=sum(r['size'] for r in functions),
                abi=dict(convention='Delphi register', action_list_offset=92,
                         component_state_offset=28, loading_mask=1, class_vmts=vmts),
                source_edit_completed=False, runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, _ = vcl.base.p.inputs()
    classes = metadata(native)
    native_rows = native_ownership(native, index, manifest, classes)
    if args.native_evidence:
        with args.native_evidence.open('xb') as file:
            file.write(vcl.ENC(native_rows))
        return
    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == vcl.MODULE]
    paths = [HERE / 'verify.py', STREAMING / 'inputs-sha256.json',
             D / 'experiments/native-index-completion-20261116/entries/report.json']

    def inputs():
        return {**streaming.inputs(seed), **{p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in paths}}

    before = inputs()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    shared.source_contract(seed)
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    shutil.copytree(D / 'recovered' / vcl.UNIT, out / vcl.UNIT,
                    ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    compiled = vcl.base.carrier_compile.compile_carrier(out, vcl.settings(manifest))
    assert (out / vcl.UNIT / 'ActnList.dcu').stat().st_size > 1000
    map_text = (out / vcl.UNIT / 'build/RTLProbe117.map').read_text()
    report = prove(native, compiled, map_text, classes, native_rows, manifest)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert inputs() == before
    layer = shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim='Three exact TContainedAction parenting overrides, 72 outside-index bytes')
    installed = [row for row in manifest['pascal_layers'] if row.get('module') == MODULE]
    if args.freeze_install:
        assert not installed
        with (HERE / 'inputs-sha256.json').open('xb') as file:
            file.write(vcl.ENC(before))
        with (HERE / 'proof.json').open('xb') as file:
            file.write(encoded)
        manifest['pascal_layers'].append(layer)
        (D / 'recovered/project.json').write_bytes((json.dumps(manifest, indent=2) + '\n').encode())
    else:
        assert installed == [json.loads(vcl.ENC(layer))]
        assert (HERE / 'proof.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True, bodies=report['matched_count'], bytes=report['full_native_bytes'],
                          archive=str(out))))


if __name__ == '__main__':
    main()
