"""Exact Pascal proofs for action-list callbacks and action routing."""

import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
PARENT = HERE.parent / 'contained-action-parenting-20261118'
spec = importlib.util.spec_from_file_location('_parenting_proof', PARENT / 'verify.py')
parent = importlib.util.module_from_spec(spec)
spec.loader.exec_module(parent)
from address_link import decode, image_bytes, replay_link
from graph_link import code_symbols

D, ROOT, vcl, shared = parent.D, parent.ROOT, parent.vcl, parent.shared
read, sha = parent.read, parent.sha
MODULE = 'action-routing'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
VCL = HERE.parent / 'fast-vcl-117'
GLOBAL = VCL / 'global_contracts.py'

# Method, native VA, complete size, DMT selector or VMT byte offset, ABI prefix.
METHODS = [
    ('TCustomActionList.ExecuteAction', 0x470028, 29, -13, '5351c60424006683784a00'),
    ('TCustomActionList.UpdateAction', 0x470048, 29, -16, '5351c60424006683785200'),
    ('TContainedAction.Execute', 0x46FC70, 85, -17, '5356578bd88b7b5c'),
    ('TContainedAction.Update', 0x46FCC8, 85, 68, '5356578bd88b7b5c'),
    ('TCustomAction.Execute', 0x4708F4, 96, -17, '538bd833c08b535c'),
]


def dispatch(image, class_vmt, slot):
    if slot < 0:
        return parent.dynamic_slots(image, class_vmt)[slot]
    return vcl.prior.ptr(image, class_vmt + slot)


def native_contract(image, index, manifest, classes):
    spans = {va: va + size for _, va, size, _, _ in METHODS}

    def collides(lo, hi):
        return any(lo < end and start < hi for start, end in spans.items())

    ordered = sorted(spans.items())
    assert all(end <= start for (_, end), (start, _) in zip(ordered, ordered[1:]))
    assert not any(collides(c['start'], c['end']) for row in index['ranges'].values() for c in row['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(collides(row['va'], row['va'] + row['size']) for row in layer.get('functions', []))
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        if row['va'] in spans:
            assert row['ranges'] == [[row['va'], spans[row['va']]]] and REPORT in row['proof_sources']
        else:
            assert not any(collides(lo, hi) for lo, hi in row['ranges'])
    for cls in classes.values():
        for item in cls['virtual_methods'] + cls['dynamic_methods']:
            assert all(not start < item['address'] < end for start, end in spans.items()), item

    result = {}
    for method, va, size, slot, prefix in METHODS:
        cls = classes[method.split('.')[0]]
        field = 'dynamic_methods' if slot < 0 else 'virtual_methods'
        key = 'index' if slot < 0 else 'offset'
        witness, = [entry['address'] for entry in cls[field] if entry[key] == slot]
        assert dispatch(image, cls['vmt'], slot) == witness == va
        raw, graph = vcl.prior.managed.bounded(image, va, va + size, shared.FINALLY)
        assert len(raw) == size and raw.startswith(bytes.fromhex(prefix))
        result[method] = dict(va=va, size=size, native=raw.hex(), native_graph=graph,
                              native_vmt=cls['vmt'], slot=slot, native_sha256=sha(raw))
    return result


def prove(native, compiled, index, map_text, manifest, classes, native_rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)
    names = {entry['symbol']: entry['address'] for entry in entries}

    def address(symbol):
        at, = {entry['address'] for entry in entries if entry['symbol'] == symbol and entry['segment'] == 1}
        return at

    vmts = {}
    required_classes = ['TCustomActionList', 'TContainedAction', 'TCustomAction', 'TBasicAction']
    for name in required_classes:
        cv, nv = vcl.prior.class_identity(compiled, native, name)
        assert nv == classes[name]['vmt']
        assert vcl.prior.ptr(compiled, cv - 40) == classes[name]['size']
        vmts[name] = dict(compiled=cv, native=nv, size=classes[name]['size'])

    bindings = {}
    terminal_specs = [
        ('Forms.TApplication.ExecuteAction', 0x47DD44),
        ('Forms.TApplication.UpdateAction', 0x47DD6C),
        ('Controls.SendAppMessage', 0x4889F4),
        ('Classes.TBasicAction.Execute', 0x42EDAC),
        ('Classes.TBasicAction.Update', 0x42EDC8),
        ('ActnList.TCustomAction.SetChecked', 0x470410),
    ]
    wanted = {va for _, va in terminal_specs}
    installed = {row['va']: row for layer in [manifest['pascal'], *manifest['pascal_layers']]
                 for row in layer.get('functions', []) if row['va'] in wanted}
    for symbol, va in terminal_specs:
        row = installed[va]
        assert row['map_symbol'] == symbol and sha(image_bytes(native, va, row['size'])) == row['baseline_sha256']
        bindings[address(symbol)] = va
    helper = 'System.@CallDynaInst'
    boundary = read(VCL / 'historical-boundaries.json')[helper]
    assert boundary['va'] == 0x40477C and vcl.historical_pair(boundary['file'], helper, boundary['va'])
    bindings[address(helper)] = boundary['va']

    globals_helper = vcl.load('_actnlist_global_contracts', GLOBAL)
    cell_bindings, global_reports = globals_helper.pin(compiled, native, names, index, vcl.prior)
    application, = [row for row in global_reports if row['symbol'] == 'Forms.Application']
    cell_n, = application['native_cells']
    cell_c, = application['compiled_cells']
    assert cell_n == 0x8FC6AC and cell_bindings[cell_c] == cell_n
    bindings[cell_c] = cell_n

    end_finally = address('System.@HandleFinally')
    symbols = code_symbols(map_text, compiled, 'ActnList', allow_methods=True)
    functions = []
    for method, va, size, slot, prefix in METHODS:
        symbol = 'ActnList.' + method
        at = address(symbol)
        row = native_rows[method]
        cv = vmts[method.split('.')[0]]['compiled']
        assert dispatch(compiled, cv, slot) == at
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], end_finally)
        assert len(code) == size and code.startswith(bytes.fromhex(prefix)), method
        raw = bytes.fromhex(row['native'])
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, bindings,
                                       finally_handlers=(shared.FINALLY,))
        function = dict(row, name=method, symbol=symbol, map_symbol=symbol, compiled_va=at,
                        compiled_sha256=sha(code), code=code.hex(), graph=graph, patches=patches,
                        indexed_bytes=0, outside_index_bytes=size, native_chunks=[],
                        instruction_sizes=[ins.size for ins in decode(code, at)],
                        compiled_finally_handlers=[end_finally], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(function)) == raw
        bindings[at] = va
        functions.append(function)

    count = sum(r['size'] for r in functions)
    return dict(schema=1, module=MODULE, functions=functions, matched_count=len(functions),
                full_native_bytes=count, indexed_bytes=0, outside_index_bytes=count,
                application_boundary=application, terminal_symbols=dict(terminal_specs),
                abi=dict(convention='Delphi register', class_vmts=vmts,
                         list_callback_code_data=[[72, 76], [80, 84]],
                         list_callback_arguments=['Receiver in EAX', 'Action in EDX', 'Handled var in ECX'],
                         action_list_offset=92, action_list_state_offset=88),
                source_edit_completed=False, runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, _ = vcl.base.p.inputs()
    classes = parent.metadata(native)
    native_rows = native_contract(native, index, manifest, classes)
    if args.native_evidence:
        with args.native_evidence.open('xb') as file:
            file.write(vcl.ENC(native_rows))
        return
    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == vcl.MODULE]
    helper_evidence = read(VCL / 'historical-boundaries.json')['System.@CallDynaInst']['file']
    paths = [HERE / 'verify.py', PARENT / 'verify.py', PARENT / 'inputs-sha256.json',
             VCL / 'historical-boundaries.json', ROOT / helper_evidence, GLOBAL,
             D / 'recovered/pascal-vcl-107/Controls.pas']

    def pins():
        return {**parent.streaming.inputs(seed),
                **{path.relative_to(D).as_posix(): sha(path.read_bytes()) for path in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    shared.source_contract(seed)
    unit = D / 'recovered' / vcl.UNIT
    source = (unit / 'ActnList.pas').read_text().split('implementation', 1)[1]
    for method, *_ in METHODS:
        match = re.search(rf'(?ms)^function {re.escape(method)}\b.*?(?=^end;)', source)
        assert match and not re.search(r'\b(?:asm|assembler)\b', match[0], re.I), method
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    shutil.copytree(unit, out / vcl.UNIT, ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
    compiled = vcl.base.carrier_compile.compile_carrier(out, vcl.settings(manifest))
    assert (out / vcl.UNIT / 'ActnList.dcu').stat().st_size > 1000
    map_text = (out / vcl.UNIT / 'build/RTLProbe117.map').read_text()
    report = prove(native, compiled, index, map_text, manifest, classes, native_rows)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert pins() == before
    layer = shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim='Five exact ActnList routing methods, 324 outside-index Pascal bytes')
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
    print(json.dumps(dict(passed=True, bodies=len(METHODS), bytes=report['full_native_bytes'], archive=str(out))))


if __name__ == '__main__':
    main()
