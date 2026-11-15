"""Fresh original networking Pascal, complete CFG, ABI, replay and ownership proof.

The existing strict linkers and control-flow profiles are unchanged. Native
boundaries are independently named IDR entries, imports, VMTs, or previously
accepted source entries. Candidate operand pairs never establish code identity.
"""
import argparse
import copy
import importlib.util
import json
import re
import shutil
import sys
import tempfile
from collections import defaultdict
from pathlib import Path

if sys.flags.optimize:
    raise RuntimeError('Network proofs require enabled assertions')
EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
MODULE = 'network-sockets-20261115'
HANDLER = 0x404D1C
EXTERNAL_NAMES = {
    'system.tobject.create', 'system.tobject.classtype', 'system.@lstraddref',
    'system.@lstrfrompchar', 'sysutils.abort', 'sysutils.exception.createresfmt',
    'classes.deallocatehwnd', 'classes.allocatehwnd', 'classes.townedcollection.create',
    'classes.tthread.create', 'classes.tthread.destroy', 'classes.tthread.synchronize',
    'classes.tthread.setsuspended', 'classes.tthread.waitfor',
}


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


sys.path.insert(0, str(D / 'experiments/fast-script-98ab'))
indy = load('_network_indy', D / 'experiments/fast-script-98ab/verify.py')
vcl = load('_network_sckt', D / 'experiments/fast-vcl-120/build.py')
nested = load('_network_nested', D / 'experiments/save-replay-10/scalar_result_bounds.py')
from address_link import image_bytes, sha, decode, prove_body, address_fields, replay_link, relocation_types
from graph_link import code_symbols


def read(path):
    return json.loads(path.read_bytes())


def encode(value):
    return (json.dumps(value, indent=2, sort_keys=True) + '\n').encode()


def source_dir(kind):
    return D / 'recovered' / ('pascal-network-' + kind + '-20261115')


def source_hashes(kind):
    return {p.name: sha(p.read_bytes()) for p in sorted(source_dir(kind).iterdir())
            if p.suffix.lower() in ('.pas', '.dpr', '.res', '.inc')}


def inputs():
    paths = {D / p for p in indy.inputs()}
    paths.update(D / p for p in read(D / 'experiments/fast-vcl-120/inputs-sha256.json'))
    paths.update(EXP / p for p in ('verify.py', 'checkpoint.py', 'selection.json', 'reused.json',
                                  'deferred.json', 'native-identities.map', 'provenance.json', 'README.md', '.gitattributes'))
    for kind in ('sckt', 'indy'):
        paths.update(p for p in source_dir(kind).iterdir() if p.is_file())
    for module in tuple(sys.modules.values()):
        value = getattr(module, '__file__', None)
        if value:
            p = Path(value).resolve()
            if p.suffix == '.py' and p.is_relative_to(D):
                paths.add(p)
    return {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in sorted(paths)}


def source_owner(source, symbol, text, carrier, at, size):
    unit, name = symbol.split('.', 1)
    path = next(p for p in source.glob('*.pas') if p.stem.lower() == unit.lower())
    original = path.read_text(encoding='latin1')
    clean = re.sub(r'\{.*?\}|\(\*.*?\*\)|//[^\n]*',
                   lambda m: '\n' * m[0].count('\n'), original, flags=re.S)
    boundary = clean.lower().index('\nimplementation')
    heads = list(re.finditer(r'(?im)^([ \t]*)(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)', clean[boundary:]))
    lines = vcl.scene.line_table(text, carrier, unit)
    matches = []
    for i, h in enumerate(heads):
        if h[2].lower() != name.lower():
            continue
        start = boundary + h.start()
        end = next((boundary + following.start() for following in heads[i + 1:]
                    if len(following[1]) <= len(h[1])), len(clean))
        body = clean[start:end]
        assert re.search(r'\bbegin\b', body, re.I)
        assert not re.search(r'\b(?:asm|assembler|external)\b', body, re.I)
        assert not re.fullmatch(r'(?is).*?;\s*begin\s*(?:Result\s*:=\s*(?:nil|0|False|\x27\x27);\s*)?end;\s*', body)
        lo, hi = clean.count('\n', 0, start) + 1, clean.count('\n', 0, end) + 1
        if any(at <= address < at + size and lo <= line <= hi for address, line in lines):
            matches.append(dict(file=path.name, first_line=lo, end_line=hi,
                                declaration=body.split('begin', 1)[0].strip()))
    assert len(matches) == 1, (symbol, matches)
    return matches[0]


def compile_group(kind, native, index, manifest):
    source = source_dir(kind)
    unit = source.name
    entry = 'RTLProbe120' if kind == 'sckt' else 'ScriptProbe98ab'
    config = vcl.settings(manifest) if kind == 'sckt' else indy.stock.settings(manifest)
    config.update(source_directory=unit, entry_point=entry + '.dpr', output_image=entry + '.dll')
    archive_root = ROOT / '.local' / MODULE
    archive_root.mkdir(parents=True, exist_ok=True)
    archive = Path(tempfile.mkdtemp(prefix=kind + '-', dir=archive_root))
    shutil.copytree(source, archive / unit, ignore=shutil.ignore_patterns('build', '*.dcu', '*.drc', '__pycache__'))
    assert not list((archive / unit).glob('*.dcu'))
    carrier = indy.base.carrier_compile.compile_carrier(archive, config)
    text = (archive / unit / 'build' / (entry + '.map')).read_text()
    entries = indy.base.b.b.b.map_entries(text, carrier)
    names = {q['symbol']: q['address'] for q in entries}
    mapped = defaultdict(set)
    for q in entries:
        if q['segment'] == 1:
            mapped[q['symbol'].lower()].add(q['address'])
    selection = read(EXP / 'selection.json')[kind]
    units = sorted({q['symbol'].split('.')[0] for q in selection})
    bounds = {}
    for name in units:
        assert (archive / unit / (name + '.dcu')).is_file(), name
        bounds.update(code_symbols(text, carrier, name, allow_methods=True))
    if kind == 'indy':
        bindings, evidence = indy.carrier_bindings(carrier, native, names)
        slots, storage = indy.storage_bindings(carrier, native, names, bindings)
    else:
        bindings, evidence = vcl.terminals(carrier, native, names)
        slots, storage = {}, []
    accepted = {q['va']: q for layer in [manifest['pascal']] + manifest['pascal_layers']
                if layer.get('module') not in ('network-sckt-20261115', 'network-indy-20261115')
                for q in layer['functions']}
    for q in read(EXP / 'reused.json')[kind]:
        ats = mapped[q['symbol'].lower()]
        if len(ats) != 1:
            continue
        old = accepted[q['va']]
        assert old['map_symbol'] == q['symbol'] and old['size'] == q['size']
        assert old['baseline_sha256'] == q['sha256'] == sha(image_bytes(native, q['va'], q['size']))
        at, = ats
        if at in bindings and bindings[at] != q['va']:
            continue
        bindings[at] = q['va']
        evidence.append(dict(kind='preserved_accepted_source_API', compiled_va=at, native_va=q['va'], **q))
    idr = defaultdict(set)
    for symbol, va in re.findall(r'^ 0001:[0-9A-Fa-f]+ (\S+)_([0-9A-Fa-f]{8})$',
                                (EXP / 'native-identities.map').read_text(), re.M):
        idr[symbol.lower()].add(int(va, 16))
    for symbol, ats in mapped.items():
        targets = idr[symbol]
        if len(ats) != 1 or len(targets) != 1:
            continue
        at, = ats
        va, = targets
        if at in bindings:
            continue
        if symbol.startswith(('id', 'scktcomp.', 'syncobjs.')) or symbol in EXTERNAL_NAMES:
            bindings[at] = va
            evidence.append(dict(kind='independent_IDR_named_original_ABI', symbol=symbol,
                                 compiled_va=at, native_va=va, source_credit=0))
    ci, ni = indy.prior.imports(carrier), indy.prior.imports(native)
    thunks = defaultdict(list)
    for va, owner in index['ranges'].items():
        va = int(va)
        if sum(q['end'] - q['start'] for q in owner['chunks']) != 6:
            continue
        raw = image_bytes(native, va, 6)
        if raw[:2] == b'\xff\x25' and int.from_bytes(raw[2:], 'little') in ni:
            thunks[ni[int.from_bytes(raw[2:], 'little')]].append(va)
    for symbol, at in names.items():
        try:
            raw = image_bytes(carrier, at, 6)
        except ValueError:
            continue
        if raw[:2] != b'\xff\x25':
            continue
        cell = int.from_bytes(raw[2:], 'little')
        identity = ci.get(cell)
        if identity and len(thunks[identity]) == 1:
            va, = thunks[identity]
            assert relocation_types(carrier).get(at + 2) == relocation_types(native).get(va + 2) == 3
            bindings[at] = va
            evidence.append(dict(kind='unique_PE_import_thunk', symbol=symbol, import_name=identity,
                                 compiled_va=at, native_va=va, source_credit=0))
    relc, reln = relocation_types(carrier), relocation_types(native)
    rows = []
    for spec in selection:
        va, symbol = spec['va'], spec['symbol']
        assert idr[symbol.lower()] == {va}
        at, = mapped[symbol.lower()]
        upper = bounds[at]['upper_bound']
        try:
            native_upper = indy.prior.native_bounds.upper(native, va, index, HANDLER)
        except ValueError:
            native_upper = max(q['end'] for q in index['ranges'][str(va)]['chunks'])
        if spec['profile'] == 'nested2':
            assert symbol.endswith(('.SendBuf', '.ReceiveBuf'))
            native_upper = min(int(k) for k in index['ranges'] if int(k) > va)
            code, graph = nested.bounded(carrier, at, upper, names['System.@HandleFinally'], 2)
            raw, native_graph = nested.bounded(native, va, native_upper, HANDLER, 2)
        elif spec['profile'] == 'constructor':
            code, graph = vcl.ctor.constructor_body(carrier, at, upper, (names['System.@ClassCreate'], names['System.@AfterConstruction']))
            raw, native_graph = vcl.ctor.constructor_body(native, va, native_upper, (0x4048EC, 0x404944))
        else:
            assert spec['profile'] == 'ordinary'
            code, graph = indy.prior.managed.bounded(carrier, at, upper, names['System.@HandleFinally'])
            raw, native_graph = indy.prior.managed.bounded(native, va, native_upper, HANDLER)
        assert len(code) == len(raw) == spec['size']
        chunks = index['ranges'][str(va)]['chunks']
        assert all(va <= q['start'] < q['end'] <= va + len(raw) for q in chunks)
        assert sum(q['end'] - q['start'] for q in chunks) == spec['indexed_bytes']
        left = address_fields(decode(code, at), at, carrier)
        right = address_fields(decode(raw, va), va, native)
        assert [(q.offset, q.width, q.kind) for q in left] == [(q.offset, q.width, q.kind) for q in right]
        for a, b in zip(left, right):
            if at <= a.target < at + len(code) or a.target in bindings:
                continue
            witness = indy.bind_indirection(carrier, native, a, b, relc, reln, slots, names, bindings)
            if not witness and not a.relative:
                cell = vcl.scene.class_cell(carrier, a.target, native, b.target)
                if cell and cell['compiled_class']['name'] == cell['native_class']['name'] and cell['compiled_class']['instance_size'] == cell['native_class']['instance_size']:
                    witness = cell
            if witness:
                bindings[a.target] = b.target
                evidence.append(dict(kind='independently_typed_indirection', compiled_va=a.target,
                                     native_va=b.target, witness=witness, source_credit=0))
        patches = prove_body(code, at, carrier, raw, va, native, bindings, finally_handlers=(HANDLER,))
        row = dict(spec, name=symbol.split('.', 1)[1], map_symbol=symbol, compiled_va=at,
                   compiled_sha256=sha(code), native_sha256=sha(raw), code=code.hex(), native=raw.hex(),
                   graph=graph, native_graph=native_graph, patches=patches,
                   instruction_sizes=[i.size for i in decode(code, at)],
                   compiled_finally_handlers=[names['System.@HandleFinally']], native_chunks=chunks,
                   source_owner=source_owner(source, symbol, text, carrier, at, len(code)), status='full_pascal_exact')
        assert replay_link(code, at, carrier, va, vcl.proof(row)) == raw
        rows.append(row)
    used = {q['compiled_target'] for row in rows for q in row['patches']}
    report = dict(kind=kind, functions=rows, sources=source_hashes(kind),
                  native_boundaries=[q for q in evidence if q.get('compiled_va') in used],
                  retained_storage=storage)
    (archive / 'proof.json').write_bytes(encode(report))
    return report


def ownership(rows, index, manifest):
    spans = sorted((q['va'], q['va'] + q['size']) for q in rows)
    vas = {q['va'] for q in rows}
    assert len(vas) == len(spans) == 50
    assert all(b <= c for (a, b), (c, d) in zip(spans, spans[1:]))
    def overlap(lo, hi):
        return any(lo < b and a < hi for a, b in spans)
    for va, owner in index['ranges'].items():
        if int(va) not in vas:
            assert not any(overlap(q['start'], q['end']) for q in owner['chunks'])
    for layer in [manifest['pascal']] + manifest['pascal_layers']:
        if layer.get('module') not in ('network-sckt-20261115', 'network-indy-20261115'):
            assert not any(overlap(q['va'], q['va'] + q['size']) for q in layer['functions'])
    for q in read(ROOT / 'recovery/accepted.json')['functions']:
        if q['va'] in vas:
            assert 'decomp/experiments/' + MODULE + '/proof.json' in q['proof_sources']
        else:
            assert not any(overlap(a, b) for a, b in q['ranges'])


def install(report, native, manifest, write):
    for group in report['groups']:
        kind = group['kind']
        unit = source_dir(kind).name
        entry = 'RTLProbe120' if kind == 'sckt' else 'ScriptProbe98ab'
        layer = copy.deepcopy(manifest['pascal'])
        layer.pop('skipped', None)
        layer.update(module='network-' + kind + '-20261115', origin='recovered_pascal',
                     compiler_profile=indy.base.carrier_compile.PROFILE, source_directory=unit,
                     entry_point=entry + '.dpr', output_image=entry + '.dll',
                     sources=[dict(path=unit + '/' + p, sha256=h) for p, h in group['sources'].items()],
                     claim='Exact original networking Pascal; native OS, object lifetime and retained data boundaries remain explicit',
                     functions=[dict(name=q['name'], map_symbol=q['map_symbol'], unit=q['symbol'].split('.')[0],
                                     va=q['va'], size=q['size'], indexed_bytes=q['indexed_bytes'],
                                     file_offset=native.get_offset_from_rva(q['va'] - manifest['image_base']),
                                     baseline_sha256=q['native_sha256'], instructions=len(q['instruction_sizes']),
                                     link_proof=vcl.proof(q)) for q in group['functions']])
        old = [q for q in manifest['pascal_layers'] if q.get('module') == layer['module']]
        if write:
            assert not old
            manifest['pascal_layers'].append(layer)
        else:
            assert old == [layer]
    if write:
        (D / 'recovered/project.json').write_bytes((json.dumps(manifest, indent=2) + '\n').encode())


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--freeze', action='store_true')
    args = parser.parse_args()
    before = inputs()
    if not args.freeze:
        assert before == read(EXP / 'inputs-sha256.json')
    for kind in ('sckt', 'indy'):
        provenance = read(source_dir(kind) / 'upstream.json')
        original = provenance.get('source_files', provenance.get('sources'))
        for name, value in original.items():
            digest = value if isinstance(value, str) else value['sha256']
            assert sha((source_dir(kind) / name).read_bytes()) == digest
    native, index, manifest, pins = indy.base.p.inputs()
    groups = [compile_group(kind, native, index, manifest) for kind in ('sckt', 'indy')]
    rows = [q for group in groups for q in group['functions']]
    ownership(rows, index, manifest)
    assert (len(rows), sum(q['indexed_bytes'] for q in rows), sum(q['size'] for q in rows)) == (50, 5114, 5221)
    report = json.loads(encode(dict(schema=1, module=MODULE, groups=groups, functions=rows,
                                   accepted_count=50, indexed_bytes=5114, full_native_bytes=5221, outside_index_bytes=107,
                                   pins={k: v for k, v in pins.items() if k != 'manifest_sha256'},
                                   source_edit_completed=False, runtime_tested=False,
                                   validation_scope='Fresh Pascal/MAP/full CFG/ABI/replay/ownership; aggregate image is a separate checkpoint')))
    assert before == inputs()
    install(report, native, manifest, args.freeze)
    if args.freeze:
        assert not (EXP / 'proof.json').exists()
        (EXP / 'proof.json').write_bytes(encode(report))
        (EXP / 'inputs-sha256.json').write_bytes(encode(before))
    else:
        assert report == read(EXP / 'proof.json')
    print(json.dumps(dict(passed=True, functions=50, indexed_bytes=5114, outside_index_bytes=107)), flush=True)


if __name__ == '__main__':
    main()
