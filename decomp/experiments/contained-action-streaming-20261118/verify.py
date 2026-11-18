"""Fresh proof for the ActnList streaming entry point."""

import argparse
from copy import deepcopy
import importlib.util
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / 'action-link-20261118'
spec = importlib.util.spec_from_file_location('_actnlist_proof', BASE / 'verify.py')
shared = importlib.util.module_from_spec(spec)
spec.loader.exec_module(shared)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D = shared.D
ROOT = shared.ROOT
vcl = shared.vcl
read = shared.read
sha = shared.sha
MODULE = 'contained-action-streaming'
SYMBOL = 'ActnList.TContainedAction.ReadState'
VA = 0x46FB74
SIZE = 49
SLOT = 20
INHERITED = 0x42E820
SET_ACTION_LIST = 0x46FC1C
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'


def inputs(seed):
    pins = shared.pins(seed)
    for path in [HERE / 'verify.py', BASE / 'inputs-sha256.json']:
        pins[path.relative_to(D).as_posix()] = sha(path.read_bytes())
    return pins


def ownership(index, manifest):
    def overlaps(lo, hi):
        return lo < VA + SIZE and VA < hi

    assert [(c['start'], c['end']) for c in index['ranges'][str(VA)]['chunks']] == [(VA, VA + SIZE)]
    assert not any(overlaps(c['start'], c['end']) for start, row in index['ranges'].items()
                   if int(start) != VA for c in row['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(overlaps(row['va'], row['va'] + row['size']) for row in layer.get('functions', []))
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] == VA:
            assert row['ranges'] == [[VA, VA + SIZE]] and REPORT in row['proof_sources']
        else:
            assert not any(overlaps(start, end) for start, end in row['ranges'])


def prove(native, compiled, map_text, manifest):
    ptr = vcl.prior.ptr
    metadata = {row['name']: row for row in read(D / 'reference/delphi_metadata.json')['classes']}
    classes = {}
    for name in ['TContainedAction', 'TBasicAction', 'TReader', 'TComponent', 'TCustomActionList']:
        cv, nv = vcl.prior.class_identity(compiled, native, name)
        assert nv == metadata[name]['vmt']
        extent = metadata[name]['size']
        assert ptr(compiled, cv - 40) == ptr(native, nv - 40) == extent
        classes[name] = dict(compiled_vmt=cv, native_vmt=nv, instance_size=extent)

    def vmt(name):
        return classes[name]['compiled_vmt'], classes[name]['native_vmt']

    receiver_c, receiver_n = vmt('TContainedAction')
    base_c, base_n = vmt('TBasicAction')
    assert ptr(compiled, ptr(compiled, receiver_c - 36)) == base_c
    assert ptr(native, ptr(native, receiver_n - 36)) == base_n
    list_c, list_n = vmt('TCustomActionList')
    cell_c, cell_n = list_c - 76, list_n - 76
    assert cell_n == 0x46F264
    assert ptr(compiled, cell_c) == list_c and ptr(native, cell_n) == list_n
    assert relocation_types(compiled).get(cell_c) == relocation_types(native).get(cell_n) == 3

    entries = vcl.base.b.b.b.map_entries(map_text, compiled)

    def address(symbol):
        at, = {q['address'] for q in entries if q['symbol'] == symbol and q['segment'] == 1}
        return at

    at = address(SYMBOL)
    component_read = address('Classes.TComponent.ReadState')
    assert ptr(compiled, receiver_c + SLOT) == at and ptr(native, receiver_n + SLOT) == VA
    assert ptr(compiled, base_c + SLOT) == component_read and ptr(native, base_n + SLOT) == INHERITED
    component_c, component_n = vmt('TComponent')
    assert ptr(compiled, component_c + SLOT) == component_read and ptr(native, component_n + SLOT) == INHERITED

    accepted = {row['va']: row for layer in [manifest['pascal'], *manifest['pascal_layers']]
                for row in layer.get('functions', []) if row['va'] in (INHERITED, SET_ACTION_LIST)}
    targets = [('Classes.TComponent.ReadState', INHERITED),
               ('ActnList.TContainedAction.SetActionList', SET_ACTION_LIST)]
    bindings = {cell_c: cell_n}
    for symbol, va in targets:
        row = accepted[va]
        assert row['map_symbol'] == symbol
        assert sha(image_bytes(native, va, row['size'])) == row['baseline_sha256']
        bindings[address(symbol)] = va
    library = read(D / 'reference/library_matches.json')
    helper = shared.CLASS_HELPER
    helper_va = shared.CLASS_HELPER_VA
    assert any(row['symbol'] == helper and int(row['address'], 16) == helper_va
               for row in library['matches'] + library['identities'])
    bindings[address(helper)] = helper_va

    end_finally = address('System.@HandleFinally')
    symbols = code_symbols(map_text, compiled, 'ActnList', allow_methods=True)
    code, graph = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], end_finally)
    raw, native_graph = vcl.prior.managed.bounded(native, VA, VA + SIZE, shared.FINALLY)
    assert len(code) == len(raw) == SIZE
    # EAX is Self; EDX is TReader. The inherited routine runs before Parent is
    # loaded from Reader+44, and the guarded setter receives that same pointer.
    assert code[:11] == raw[:11] == bytes.fromhex('5356578bf28bd88bd68bc3')
    assert code[16:21] == raw[16:21] == bytes.fromhex('8b7e2c8bc7')
    assert code[-4:] == raw[-4:] == bytes.fromhex('5f5e5bc3')
    patches = vcl.base.p.prove_body(code, at, compiled, raw, VA, native, bindings,
                                   finally_handlers=(shared.FINALLY,))
    row = dict(name=SYMBOL.split('.', 1)[1], symbol=SYMBOL, map_symbol=SYMBOL, va=VA,
               compiled_va=at, size=SIZE, indexed_bytes=SIZE, outside_index_bytes=0,
               native_chunks=[dict(start=VA, end=VA + SIZE)], vmt_slot=SLOT,
               code=code.hex(), native=raw.hex(), compiled_sha256=sha(code),
               native_sha256=sha(raw), graph=graph, native_graph=native_graph,
               patches=patches, instruction_sizes=[op.size for op in decode(code, at)],
               compiled_finally_handlers=[end_finally], status='full_pascal_exact')
    assert replay_link(code, at, compiled, VA, vcl.proof(row)) == raw
    return dict(schema=1, module=MODULE, functions=[row], indexed_bytes=SIZE,
                full_native_bytes=SIZE, outside_index_bytes=0, matched_count=1,
                abi=dict(convention='Delphi register', receiver='TContainedAction in EAX',
                         argument='Borrowed TReader in EDX', reader_parent_offset=44,
                         classes=classes, accepted_calls=dict(targets), native_class_cell=cell_n),
                source_edit_completed=False, runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, _ = vcl.base.p.inputs()
    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == vcl.MODULE]
    before = inputs(seed)
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    shared.source_contract(seed)
    unit = D / 'recovered' / vcl.UNIT
    assert re.search(r'(?s)procedure TContainedAction\.ReadState\(Reader: TReader\);\s*begin\s*'
                     r'inherited ReadState\(Reader\);\s*if Reader.Parent is TCustomActionList then\s*'
                     r'ActionList := TCustomActionList\(Reader.Parent\);\s*end;', (unit / 'ActnList.pas').read_text())
    ownership(index, manifest)
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    shutil.copytree(unit, out / vcl.UNIT, ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    compiled = vcl.base.carrier_compile.compile_carrier(out, vcl.settings(manifest))
    assert (out / vcl.UNIT / 'ActnList.dcu').stat().st_size > 1000
    map_text = (out / vcl.UNIT / 'build/RTLProbe117.map').read_text()
    report = prove(native, compiled, map_text, manifest)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert inputs(seed) == before
    layer = shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim='Delphi 7 TContainedAction streaming override, 49 indexed Pascal bytes')
    installed = [row for row in manifest['pascal_layers'] if row.get('module') == MODULE]
    if args.freeze_install:
        assert not installed
        with (HERE / 'inputs-sha256.json').open('xb') as file:
            file.write(vcl.ENC(before))
        with (HERE / 'proof.json').open('xb') as file:
            file.write(encoded)
        result = deepcopy(manifest)
        result['pascal_layers'].append(layer)
        (D / 'recovered/project.json').write_bytes((shared.json.dumps(result, indent=2) + '\n').encode())
    else:
        assert installed == [shared.json.loads(vcl.ENC(layer))]
        assert (HERE / 'proof.json').read_bytes() == encoded
    print(shared.json.dumps(dict(passed=True, bodies=1, bytes=SIZE, archive=str(out))))


if __name__ == '__main__':
    main()
