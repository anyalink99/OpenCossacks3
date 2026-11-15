"""Fresh original SynEdit Pascal/MAP/CFG proof; retained services earn no credit."""
import argparse
import collections
import copy
import importlib.util
import json
import re
import shutil
import sys
import tempfile
from pathlib import Path

if sys.flags.optimize:
    raise RuntimeError('Proof assertions must remain enabled')
EXP = Path(__file__).resolve().parent
D, ROOT = EXP.parents[1], EXP.parents[2]
MODULE = 'synedit-editing-20261115'
GUIDE = D / 'recovered/pascal-synedit-editing-20261115/README.md'
spec = importlib.util.spec_from_file_location('_synedit_editing_prior126', D / 'experiments/fast-synedit-126/build.py')
b = importlib.util.module_from_spec(spec)
spec.loader.exec_module(b)
from address_link import address_fields, decode, image_bytes, relocation_types, replay_link, sha
from graph_link import code_symbols
import pefile

def read(path):
    return json.loads(Path(path).read_bytes())

def encoded(value):
    return (json.dumps(value, indent=2, sort_keys=True) + '\n').encode()

def sources():
    old = read(D / 'experiments/fast-synedit-126/proof.json')['sources']
    assert all(sha((D / 'recovered' / p).read_bytes()) == h for p, h in old.items())
    return old

def inputs():
    paths = {D / p for p in read(D / 'experiments/fast-synedit-126/inputs-sha256.json')}
    paths.update(D / 'recovered' / p for p in sources())
    paths.update(D / 'experiments' / name / 'proof.json' for name in ('synedit-78', 'fast-synedit-126'))
    paths.update(EXP / p for p in ('verify.py', 'selection.json', 'accepted-boundaries.json',
                                  'native-identities.map', 'README.md', '.gitattributes'))
    paths.add(GUIDE)
    historical = D / 'experiments/fast-rtl-123/historical-boundaries.json'
    paths.add(historical)
    paths.update(ROOT / q['file'] for q in read(historical).values())
    paths.update(ROOT / p for q in read(EXP / 'accepted-boundaries.json') for p in q['proof_sources']
                 if p.startswith('decomp/experiments/') and (ROOT / p).is_file())
    for module in tuple(sys.modules.values()):
        value = getattr(module, '__file__', None)
        if value:
            path = Path(value).resolve()
            if path.suffix == '.py' and path.is_relative_to(D):
                paths.add(path)
    return {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in sorted(paths)}

def compiler(out, manifest, reuse=False):
    cfg = b.settings(manifest)
    image = out / b.UNIT / 'build/SynProbe.dll'
    if not reuse:
        shutil.copytree(D / 'recovered' / b.UNIT, out / b.UNIT,
                        ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu', '*.drc'))
        resource = out / b.prior.RESOURCES
        resource.mkdir(parents=True)
        for name in ('BUTTONS.RES', 'CONTROLS.RES', 'EXTDLGS.RES'):
            shutil.copyfile(D / 'recovered' / b.prior.RESOURCES / name, resource / name)
        c = b.base.carrier_compile.compile_carrier(out, cfg)
    else:
        # Preparation reuses discovery products only. Default verification always
        # compiles independently; a prepared report is not an execution receipt.
        for path, digest in sources().items():
            assert sha((out / path).read_bytes()) == digest
        c = pefile.PE(str(image))
    text = image.with_suffix('.map').read_text()
    return c, text, b.base.b.b.b.map_entries(text, c)

def binding_inventory(c, n, entries, text, manifest):
    names = {q['symbol']: q['address'] for q in entries}
    canon = collections.defaultdict(set)
    for q in entries:
        canon[q['symbol'].lower()].add(q['address'])
    bindings, evidence = b.terminals(c, n, names)
    bb, rr = b.inherited(c, n, entries)
    bindings.update(bb)
    evidence.extend(rr)
    spans = b.prior.static_arrays(c, n, names, text)
    evidence.extend(b.resources(c, n, names, bindings))
    for frozen_name in ('synedit-78', 'fast-synedit-126'):
        frozen = read(D / 'experiments' / frozen_name / 'proof.json')
        for row in frozen['functions'] + frozen.get('zero_credit_dependencies', []):
            at, va, size = row['compiled_va'], row['va'], row['size']
            assert image_bytes(c, at, size).hex() == row['code']
            assert image_bytes(n, va, size).hex() == row['native']
            bindings[at] = va
            evidence.append(dict(kind='preserved_proved_entry', file=frozen_name,
                                 symbol=row['symbol'], compiled_va=at, native_va=va, source_credit=0))
            for patch in row['patches']:
                if patch['evidence'] == 'pinned_symbol_binding':
                    ca, na = patch['compiled_target'], patch['native_target']
                    assert ca not in bindings or bindings[ca] == na
                    bindings[ca] = na
                    evidence.append(dict(kind='preserved_proved_operand_identity', file=frozen_name,
                                         owner_va=va, offset=patch['offset'], compiled_va=ca,
                                         native_va=na, source_credit=0))
    for symbol, q in read(D / 'experiments/fast-rtl-123/historical-boundaries.json').items():
        if symbol in names:
            assert b.historical_pair(q['file'], symbol, q['va'])
            bindings[names[symbol]] = q['va']
            evidence.append(dict(kind='historical_named_intrinsic', symbol=symbol, file=q['file'],
                                 compiled_va=names[symbol], native_va=q['va'], source_credit=0))
    accepted = {q['va']: q for q in read(ROOT / 'recovery/accepted.json')['functions']}
    installed = {q['va']: q for layer in [manifest['pascal'], *manifest['pascal_layers']]
                 for q in layer['functions'] if layer.get('module') != MODULE}
    for q in read(EXP / 'accepted-boundaries.json'):
        at, = canon[q['symbol'].lower()]
        va = q['va']
        assert va in accepted and set(q['proof_sources']) <= set(accepted[va]['proof_sources'])
        assert q['symbol'] == installed[va].get('map_symbol', installed[va]['name'])
        assert installed[va]['baseline_sha256'] == q['baseline_sha256'] == sha(image_bytes(n, va, q['size']))
        assert at not in bindings or bindings[at] == va
        bindings[at] = va
        evidence.append(dict(q, kind='accepted_named_source_boundary', compiled_va=at, native_va=va, source_credit=0))
    idr = {}
    for name, va in re.findall(r'^ 0001:[0-9A-Fa-f]{8} (.*?)_([0-9A-Fa-f]{8})$',
                              (EXP / 'native-identities.map').read_text(encoding='latin1'), re.M):
        idr.setdefault(int(va, 16), set()).add(name)
    for va, aliases in idr.items():
        for name in sorted(aliases):
            ats = canon.get(name.lower(), set())
            if len(ats) != 1 or name.lower().startswith('syn') or '.sub_' in name:
                continue
            at, = ats
            if at not in bindings:
                bindings[at] = va
                evidence.append(dict(kind='independent_IDR_named_native_service', symbol=name,
                                     compiled_va=at, native_va=va, prefix_sha256=sha(image_bytes(n, va, 16)),
                                     source_credit=0, body_installed=False))
    # DisplayCoord and BufferCoord are separate native entries. The historical
    # alias accounting installed only one; do not claim the other a second time.
    at = names['SynEditTypes.DisplayCoord']
    assert image_bytes(c, at, 6) == image_bytes(n, 0x8A12FC, 6) == bytes.fromhex('8901895104c3')
    bindings[at] = 0x8A12FC
    evidence.append(dict(kind='complete_coordinate_copy_ABI', symbol='SynEditTypes.DisplayCoord',
                         compiled_va=at, native_va=0x8A12FC, size=6, source_credit=0))
    undo = undo_boundary(c, n, names, entries, bindings)
    evidence.append(undo)
    return names, bindings, spans, evidence, idr

def undo_boundary(c, n, names, entries, bindings):
    """Retain AddChange with a typed native ABI; its except body is NOT credited.

    Native layout, register/stack transfer and full-body pins are independently
    checked. The initial candidate's proposed CALL operand is not its identity.
    """
    symbol = 'SynEditTextBuffer.TSynEditUndoList.AddChange'
    at, va, size = names[symbol], 0x8A6A38, 212
    assert names['SynEditTextBuffer.TSynEditUndoList.BeginBlock'] == at + size
    source = (D / 'recovered' / b.UNIT / 'upstream/SynEditTextBuffer.pas').read_text(encoding='latin1')
    match = re.search(r'procedure TSynEditUndoList.AddChange\(AReason: TSynChangeReason; const AStart,\s*'
                      r'AEnd: TBufferCoord; const ChangeText: string; SelMode: TSynSelectionMode\);(.*?)'
                      r'procedure TSynEditUndoList.BeginBlock;', source, re.S)
    assert match
    for text in ('if fLockCount = 0 then', 'NewItem := TSynEditUndoItem.Create;',
                 'fChangeReason := AReason;', 'fChangeSelMode := SelMode;',
                 'fChangeStartPos := AStart;', 'fChangeEndPos := AEnd;',
                 'fChangeStr := ChangeText;', 'PushItem(NewItem);', 'NewItem.Free;', 'raise;'):
        assert text in match[1]
    classes = []
    for name, extent in (('TSynEditUndoItem', 32), ('TSynEditUndoList', 48)):
        cv, nv = b.prior.class_identity(c, n, name)
        assert b.prior.ptr(c, cv - 40) == b.prior.ptr(n, nv - 40) == extent
        classes.append(dict(name=name, compiled_vmt=cv, native_vmt=nv, size=extent))
    raw, code = image_bytes(n, va, size), image_bytes(c, at, size)
    # EAX=self, DL=reason, ECX=&start; end/text/selection at EBP+16/+12/+8.
    # Distinctive field stores: byte reason/selection; two 8-byte coordinates;
    # managed string at +24; sequence number at +28; receiver lock at +20.
    pins = {0: '558bec83c4f8535657894df88b', 0x10: '837e1400',
            0x37: '8b45f8885804', 0x3D: '8b45f88a5508885005',
            0x46: '8b45f88b55fc8b0a8948088b4a0489480c',
            0x57: '8b45f88b55108b0a8948108b4a04894814',
            0x68: '8b45f883c0188b550c', 0xCB: '5f5e5b59595dc20c00'}
    # The first prologue saves ECX at -4, EDX in EBX and EAX in ESI.
    pins[0] = '558bec83c4f8535657894dfc8bda8bf0'
    for off, value in pins.items():
        expected = bytes.fromhex(value)
        assert code[off:off+len(expected)] == raw[off:off+len(expected)] == expected, (symbol, off)
    cv = classes[0]['compiled_vmt']
    ca, na = at + 0x1D, va + 0x1D
    assert relocation_types(c).get(ca) == relocation_types(n).get(na) == 3
    cc, nc = int.from_bytes(image_bytes(c, ca, 4), 'little'), int.from_bytes(image_bytes(n, na, 4), 'little')
    assert b.prior.ptr(c, cc) == cv and b.prior.ptr(n, nc) == classes[0]['native_vmt']
    bindings[cc] = nc
    # Pin the already named exception-runtime boundary and the next native owner.
    assert raw[0xB4] == 0xE9 and va+0xB9+int.from_bytes(raw[0xB5:0xB9], 'little', signed=True) == 0x404A68
    assert image_bytes(n, va+size, 10) == bytes.fromhex('ff40088b501c895004c3')
    bindings[at] = va
    return dict(kind='typed_native_undo_AddChange_ABI', symbol=symbol, compiled_va=at, native_va=va,
                size=size, native_sha256=sha(raw), compiled_sha256=sha(code), classes=classes,
                register_arguments=['EAX:self', 'DL:TSynChangeReason', 'ECX:const TBufferCoord'],
                stack_arguments=['EBP+16:const TBufferCoord', 'EBP+12:AnsiString', 'EBP+8:TSynSelectionMode'],
                callee_stack_cleanup=12, field_instruction_pins=pins,
                source_credit=0, body_installed=False, ownership='retained native undo service')

def source_ownership(rows, c, text, idr):
    lines = {}
    parts = {}
    for unit in {q['symbol'].split('.')[0] for q in rows}:
        source = (D / 'recovered' / b.UNIT / 'upstream' / (unit + '.pas')).read_text(encoding='latin1')
        clean = re.sub(r'\{.*?\}|\(\*.*?\*\)|//[^\n]*', lambda m: '\n' * m[0].count('\n'), source, flags=re.S)
        impl = clean.lower().index('implementation')
        heads = list(re.finditer(r'(?im)^([ \t]*)(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)', clean[impl:]))
        for i, h in enumerate(heads):
            lo = impl + h.start()
            following = next((other for other in heads[i+1:] if len(other[1]) <= len(h[1])), None)
            hi = impl + following.start() if following is not None else len(clean)
            piece = clean[lo:hi]
            if not re.search(r'\bbegin\b', piece, re.I) or re.search(r'\b(?:asm|assembler|external)\b', piece, re.I):
                continue
            parts.setdefault((unit + '.' + h[2]).lower(), []).append((clean.count('\n', 0, lo)+1, clean.count('\n', 0, hi)+1))
        lines[unit] = b.scene.line_table(text, c, unit)
    for row in rows:
        symbol, va, at, size = row['symbol'], row['va'], row['compiled_va'], row['size']
        owners = idr[va]
        assert all(name.split('.')[0].lower() == symbol.split('.')[0].lower() for name in owners)
        named = [name for name in owners if '.sub_' not in name]
        assert not named or symbol.lower() in {name.lower() for name in named}
        candidates = [(lo, hi) for lo, hi in parts[symbol.lower()]
                      if any(at <= addr < at+size and lo <= line <= hi for addr, line in lines[symbol.split('.')[0]])]
        assert len(candidates) == 1, (symbol, candidates)
        row['source_lines'] = candidates[0]
        row['native_IDR_owners'] = sorted(owners)

def ownership(rows, index, manifest):
    intervals = sorted((q['va'], q['va']+q['size']) for q in rows)
    assert len(intervals) == len(set(intervals)) == 28
    assert all(b <= c for (a, b), (c, d) in zip(intervals, intervals[1:]))
    selected = {q['va'] for q in rows}
    overlaps = lambda a, b: any(a < hi and lo < b for lo, hi in intervals)
    for va, record in index['ranges'].items():
        if int(va) not in selected:
            assert not any(overlaps(ch['start'], ch['end']) for ch in record['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(overlaps(q['va'], q['va']+q['size']) for q in layer['functions'])
    for q in read(ROOT / 'recovery/accepted.json')['functions']:
        if q['va'] in selected:
            assert 'decomp/experiments/' + MODULE + '/proof.json' in q['proof_sources']
        else:
            assert not any(overlaps(a, z) for a, z in q['ranges'])

def produce(out, reuse=False):
    n, index, manifest, pins = b.base.p.inputs()
    c, text, entries = compiler(out, manifest, reuse)
    names, bindings, spans, boundaries, idr = binding_inventory(c, n, entries, text, manifest)
    selection = read(EXP / 'selection.json')
    symbols = {at: q for unit in {q['symbol'].split('.')[0] for q in selection}
               for at, q in code_symbols(text, c, unit, allow_methods=True).items()}
    pending, rows = list(selection), []
    while pending:
        progressed, unresolved = False, []
        for q in pending:
            symbol, va = q['symbol'], q['va']
            addresses = {e['address'] for e in entries if e['symbol'] == symbol}
            at = q['compiled_va']
            assert at in addresses
            assert len(addresses) == 1 or symbol == 'SynEdit.RemoveGroupBreak'
            try:
                nu = b.prior.native_bounds.upper(n, va, index, 0x404D1C)
            except ValueError:
                nu = max(ch['end'] for ch in index['ranges'][str(va)]['chunks'])
            code, cg = b.prior.managed.bounded(c, at, symbols[at]['upper_bound'], names['System.@HandleFinally'])
            raw, ng = b.prior.managed.bounded(n, va, nu, 0x404D1C)
            assert len(code) == len(raw) == q['size']
            try:
                patches = b.base.p.prove_body(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=(0x404D1C,))
            except ValueError as error:
                unresolved.append((q, str(error)))
                continue
            indexed = sum(max(0, min(va+len(raw), ch['end'])-max(va, ch['start'])) for ch in index['ranges'][str(va)]['chunks'])
            assert indexed == q['indexed_bytes']
            row = dict(q, name=symbol.split('.', 1)[1], map_symbol=symbol, compiled_va=at,
                       outside_index_bytes=len(raw)-indexed, code=code.hex(), native=raw.hex(),
                       compiled_sha256=sha(code), native_sha256=sha(raw), graph=cg, native_graph=ng,
                       native_chunks=[dict(start=va, end=va+len(raw))], patches=patches,
                       instruction_sizes=[i.size for i in decode(code, at)],
                       compiled_finally_handlers=[names['System.@HandleFinally']], status='full_pascal_exact')
            assert replay_link(code, at, c, va, b.proof(row)) == raw
            assert at not in bindings or bindings[at] == va
            bindings[at] = va
            rows.append(row)
            progressed = True
            print('PROVED', f'{va:08X}', len(raw), symbol, flush=True)
        assert progressed, unresolved
        pending = [q for q, error in unresolved]
    rows.sort(key=lambda q: q['va'])
    source_ownership(rows, c, text, idr)
    ownership(rows, index, manifest)
    assert sum(q['indexed_bytes'] for q in rows) == 5289
    assert sum(q['size'] for q in rows) == 5404
    used = {(p['compiled_target'], p['native_target']) for q in rows for p in q['patches'] if p['evidence'] == 'pinned_symbol_binding'}
    boundaries = [q for q in boundaries if (q.get('compiled_va'), q.get('native_va')) in used]
    report = dict(schema=1, module=MODULE, functions=rows, native_boundaries=boundaries,
                  pins={k: v for k, v in pins.items() if k != 'manifest_sha256'}, sources=sources(),
                  accepted_count=28, indexed_bytes=5289, outside_index_bytes=115, full_native_bytes=5404,
                  source_edit_completed=False, runtime_tested=False,
                  validation_scope='Fresh Pascal, MAP, complete CFG, ABI, strict replay and disjoint ownership. Aggregate full EXE belongs to checkpoint.')
    return json.loads(encoded(report)), n, manifest

def install(report, n, manifest, update):
    rows = [dict(name=q['name'], map_symbol=q['symbol'], unit=q['symbol'].split('.')[0],
                 va=q['va'], size=q['size'], indexed_bytes=q['indexed_bytes'],
                 file_offset=n.get_offset_from_rva(q['va']-manifest['image_base']),
                 baseline_sha256=q['native_sha256'], instructions=len(q['instruction_sizes']), link_proof=b.proof(q))
            for q in report['functions']]
    layer = copy.deepcopy(manifest['pascal'])
    for row in rows:
        if row['map_symbol'] == 'SynEdit.RemoveGroupBreak':
            # Nested procedures share this MAP name. Use the proved address,
            # as supported by the existing mixed builder, not its last alias.
            row.pop('map_symbol')
    layer.pop('skipped', None)
    layer.update(module=MODULE, origin='recovered_pascal', compiler_profile=b.base.carrier_compile.PROFILE,
                 source_directory=b.UNIT, entry_point='SynProbe.dpr', output_image='SynProbe.dll',
                 unit_directories=[b.UNIT+'/upstream', b.prior.RESOURCES], functions=rows,
                 sources=[dict(path=p, sha256=h) for p, h in sorted(report['sources'].items())],
                 claim='28 original SynEdit editing bodies, 5289 indexed and 115 separately owned finally bytes; native dependencies and aliases earn no credit')
    old = [q for q in manifest['pascal_layers'] if q.get('module') == MODULE]
    if update:
        assert not old
        manifest['pascal_layers'].append(layer)
        (D / 'recovered/project.json').write_bytes((json.dumps(manifest, indent=2)+'\n').encode())
    else:
        assert old == [layer]

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--prepare-from', type=Path)
    args = parser.parse_args()
    before = inputs()
    if args.prepare_from:
        out = args.prepare_from.resolve()
        assert out.is_relative_to(ROOT / '.local')
        assert not (EXP / 'proof.json').exists()
    else:
        assert before == read(EXP / 'inputs-sha256.json')
        root = ROOT / '.local' / MODULE
        root.mkdir(parents=True, exist_ok=True)
        out = Path(tempfile.mkdtemp(prefix='proof-', dir=root))
    report, native, manifest = produce(out, bool(args.prepare_from))
    assert inputs() == before
    install(report, native, manifest, bool(args.prepare_from))
    if args.prepare_from:
        (EXP / 'proof.json').write_bytes(encoded(report))
        (EXP / 'inputs-sha256.json').write_bytes(encoded(before))
        print('Prepared from discovery carrier; fresh checkpoint execution still required', flush=True)
    else:
        assert report == read(EXP / 'proof.json')
        (out / 'proof.json').write_bytes(encoded(report))
        print(json.dumps(dict(passed=True, functions=28, indexed_bytes=5289, full_native_bytes=5404, runtime_tested=False)), flush=True)

if __name__ == '__main__':
    main()
