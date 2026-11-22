"""Fresh proof for three stock Delphi Variants bodies from the editable C3StockVariants source.

Run from the repository root in the configured recovery environment:
    python decomp/experiments/variants-pascal-remainder-20261122/verify.py [--install]
"""
import argparse
import bisect
import importlib.util
import struct
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
sys.path.insert(0, str(EXP / 'cadencer-subscriber-properties-20261121'))
from pascal_batch import ROOT, PROJECT, BASELINE, base, read, digest, recipe, names_and_bounds  # noqa: E402
from address_link import image_bytes, decode, prove_body, replay_link, relocation_types  # noqa: E402
from recovery_scan_anchors import mask  # noqa: E402
from recovery_seh import native_finally_handlers  # noqa: E402
import d7_case_link as cases  # noqa: E402
import d7_frames_bounds as frames  # noqa: E402
sys.path.insert(0, str(EXP / 'save-replay-19'))
import case_finally  # noqa: E402  (d7-guarded-dense-case-finally-v1, replayed by the current builder)
import importlib as _importlib  # noqa: E402
EXCEPT_LINKS = [_importlib.import_module(m) for m in ('d7_except_link', 'd7_except_link_v2', 'd7_except_link_v3', 'd7_except_link_v4', 'd7_except_sparse_link')]
NATIVE_RUNTIMES = {'finally': 0x404D1C, 'any': 0x404A68, 'typed': 0x404B94, 'done': 0x404DD0,
                   'raise': 0x404D7C, 'exit_finally': 0x404E00}
RUNTIME_NAMES = {'finally': 'system.@handlefinally', 'any': 'system.@handleanyexception',
                 'typed': 'system.@handleonexception', 'done': 'system.@doneexcept',
                 'raise': 'system.@raiseagain', 'exit_finally': 'system.@tryfinallyexit'}


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


STOCK_DIR = EXP / 'stock-variant-operators-20261121'
stock = load('_stock_variant_operators', STOCK_DIR / 'verify.py')
UNIT = 'C3StockVariants'
SOURCE = stock.SOURCE
DPR = stock.SLUG + '/VariantOperationProbe.dpr'
NATIVE_FINALIZER = 0x420A04     # Variants finalization; operand +0x4E = NullAsStringValue
FINALIZER_SHAPE = 0x52          # through that operand, masked for relocations/branches
DATA_PREFIX = 0x1A4             # compared initialized C3StockVariants DATA prefix
VARCAST = 0x4192B4              # accepted Variants.VarCastError(SourceType, DestType)
VARCAST_PROOF = EXP / 'fast-script-98af/proof.json'
CHECKED = (STOCK_DIR / 'verify.py', STOCK_DIR / 'proof.json', ROOT / 'decomp/toolchain/c3/d7_case_link.py',
           ROOT / 'tools/recovery_scan_anchors.py', ROOT / 'decomp/toolchain/c3/recovery_seh.py', VARCAST_PROOF,
           ROOT / 'decomp/toolchain/c3/d7_except_sparse_cfg.py', ROOT / 'decomp/toolchain/c3/d7_except_sparse_link.py',
           ROOT / 'decomp/toolchain/c3/d7_frames_bounds.py', ROOT / 'tools/recovery_osw_bindings.py', EXP / 'imagelist-construction-20261118/verify.py',
           EXP / 'unicode-ui-20261116b/wstrcat_contract.py')


def ptr(pe, at):
    return struct.unpack('<I', image_bytes(pe, at, 4))[0]


def data_bindings(compiled, native, entries, symbols):
    """Bind typed Variants DATA by the original finalizer operand and equal initialized bytes."""
    cfin, = symbols['c3stockvariants.finalization']
    assert mask(compiled, cfin, FINALIZER_SHAPE) == mask(native, NATIVE_FINALIZER, FINALIZER_SHAPE)
    assert image_bytes(compiled, cfin + 0x4D, 1) == image_bytes(native, NATIVE_FINALIZER + 0x4D, 1) == b'\xb8'
    cnull, = symbols['c3stockvariants.nullasstringvalue']
    assert ptr(compiled, cfin + 0x4E) == cnull
    nnull = ptr(native, NATIVE_FINALIZER + 0x4E)
    rows = sorted((r['address'], r['symbol']) for r in entries
                  if r['segment'] == 2 and r['symbol'].lower().startswith('c3stockvariants.'))
    start = rows[0][0]
    delta = nnull - cnull
    left, right = image_bytes(compiled, start, DATA_PREFIX), image_bytes(native, start + delta, DATA_PREFIX)
    lrel = sorted(k - start for k, t in relocation_types(compiled).items() if t == 3 and start <= k < start + DATA_PREFIX)
    rrel = sorted(k - start - delta for k, t in relocation_types(native).items()
                  if t == 3 and start + delta <= k < start + delta + DATA_PREFIX)
    assert lrel == rrel
    skip = {k + i for k in lrel for i in range(4)}
    assert all(left[i] == right[i] for i in range(DATA_PREFIX) if i not in skip)
    spans, evidence = [], []
    for i, (ca, name) in enumerate(rows):
        end = rows[i + 1][0] if i + 1 < len(rows) else start + DATA_PREFIX
        if end > start + DATA_PREFIX:
            continue
        spans.append(dict(rebuilt=ca, native=ca + delta, size=end - ca))
        evidence.append(dict(symbol=name, compiled_va=ca, native_va=ca + delta, size=end - ca))
    return spans, dict(kind='variants_typed_data_anchored_by_finalizer', compiled_finalizer=cfin,
                       native_finalizer=NATIVE_FINALIZER, compiled_null_as_string=cnull, native_null_as_string=nnull,
                       compared_prefix=DATA_PREFIX, relocations=len(lrel), symbols=evidence)


def accepted_overload(compiled, native, symbols):
    """Select the compiled VarCastError overload whose masked body equals the accepted native body."""
    row, = [f for f in read(VARCAST_PROOF)['functions'] if f['va'] == VARCAST]
    assert digest(image_bytes(native, VARCAST, row['size'])) == row['native_sha256']
    assert VARCAST in {r['va'] for r in read(ROOT / 'recovery/accepted.json')['functions']}
    hits = []
    for ca in symbols['c3stockvariants.varcasterror']:
        try:
            if mask(compiled, ca, row['size']) == mask(native, VARCAST, row['size']):
                hits.append(ca)
        except ValueError:
            pass
    ca, = hits
    return ca, dict(kind='accepted_overload_by_masked_body', symbol='C3StockVariants.VarCastError',
                    compiled_va=ca, native_va=VARCAST, size=row['size'], witness=VARCAST_PROOF.relative_to(ROOT).as_posix())


def trailing_literal(compiled, ca, code_size, native, va, size):
    """A typed constant emitted at the next aligned address after the routine in both images."""
    left, right = (ca + code_size + 3) & ~3, (va + code_size + 3) & ~3
    data = image_bytes(compiled, left, size)
    assert data == image_bytes(native, right, size)
    assert not any(left <= k < left + size for k in relocation_types(compiled))
    assert not any(right <= k < right + size for k in relocation_types(native))
    return dict(rebuilt=left, native=right, size=size), dict(kind='trailing_typed_literal', compiled_va=left,
                                                             native_va=right, size=size, bytes=data.hex())


def module_handle(compiled, native, symbols):
    """SysInit.HInstance: native cell filled by startup GetModuleHandleA(nil); compiled unique BSS symbol."""
    ca, = symbols['sysinit.hinstance']
    na = 0x8FD668
    code = image_bytes(native, 0x407DA2, 12)
    assert code[:3] == b'\x6a\x00\xe8' and code[7] == 0xA3 and struct.unpack_from('<I', code, 8)[0] == na
    thunk = (0x407DA4 + 5 + struct.unpack_from('<i', code, 3)[0]) & 0xFFFFFFFF
    stub = image_bytes(native, thunk, 6)
    relocations = relocation_types(native)
    assert stub[:2] == b'\xff\x25' and relocations.get(thunk + 2) == 3 and relocations.get(0x407DAA) == 3
    cell = struct.unpack_from('<I', stub, 2)[0]
    names = {imp.address: (lib.dll.decode().lower(), imp.name.decode()) for lib in native.DIRECTORY_ENTRY_IMPORT
             for imp in lib.imports if imp.name}
    assert names[cell] == ('kernel32.dll', 'GetModuleHandleA')
    for pe, at in ((compiled, ca), (native, na)):
        assert pe.get_section_by_rva(at - pe.OPTIONAL_HEADER.ImageBase).Name.rstrip(b'\0') in (b'BSS', b'.bss')
    return ca, na, dict(kind='typed_SysInit_module_handle', compiled_va=ca, native_va=na, native_initializer=0x407DA9)


def callback_storage(compiled, native, symbols):
    """ClearAnyProc/ChangeAnyProc/RefAnyProc storage from the unit initializer's stores (masked shape equal)."""
    ci, = symbols['c3stockvariants.c3stockvariants']
    ni = 0x420A7C
    assert mask(compiled, ci, 0x48) == mask(native, ni, 0x48)
    out, evidence = {}, []
    for name, field, opcode in (('clearanyproc', 0x34, b'\xa3'), ('changeanyproc', 0x3F, b'\x89\x15'),
                                ('refanyproc', 0x44, b'\xa3')):
        assert image_bytes(compiled, ci + field - len(opcode), len(opcode)) == opcode
        assert image_bytes(native, ni + field - len(opcode), len(opcode)) == opcode
        ca, na = (struct.unpack('<I', image_bytes(pe, at + field, 4))[0] for pe, at in ((compiled, ci), (native, ni)))
        assert symbols['c3stockvariants.' + name] == {ca}
        out[ca] = na
        evidence.append(dict(kind='variant_runtime_callback_storage', symbol=name, compiled_va=ca, native_va=na,
                             compiled_initializer=ci, native_initializer=ni))
    return out, evidence


def resourcestring_cell(compiled, native, a, b, known):
    """Both cells relocated pointers to resourcestring records with equal texts and bound modules."""
    from address_link import resource_string_identity
    if relocation_types(compiled).get(a) != 3 or relocation_types(native).get(b) != 3:
        return None
    pa, pb = (struct.unpack('<I', image_bytes(pe, at, 4))[0] for pe, at in ((compiled, a), (native, b)))
    x, y = resource_string_identity(compiled, pa), resource_string_identity(native, pb)
    if x and y and x[1] == y[1] and known.get(x[0]) == y[0]:
        return dict(kind='resourcestring_pointer_cell', compiled_cell=a, native_cell=b, compiled_record=pa,
                    native_record=pb, texts={str(k): v for k, v in x[1].items()})
    return None


def import_thunk(compiled, native, a, b):
    """Both targets are jmp [IAT] stubs whose relocated cells import the same DLL function."""
    def identity(pe, at):
        stub = image_bytes(pe, at, 6)
        if stub[:2] != b'\xff\x25' or relocation_types(pe).get(at + 2) != 3:
            return None
        cell = struct.unpack_from('<I', stub, 2)[0]
        names = {imp.address: (lib.dll.decode().lower(), imp.name.decode()) for lib in pe.DIRECTORY_ENTRY_IMPORT
                 for imp in lib.imports if imp.name}
        return names.get(cell)
    x, y = identity(compiled, a), identity(native, b)
    if x and x == y:
        return dict(kind='import_thunk', compiled_va=a, native_va=b, dll=x[0], function=x[1])
    return None


INDEX_OWNERS = None
MAP_STARTS = None


def masked_owner(compiled, native, a, b):
    """Unnamed callee: compiled MAP symbol start and native single-chunk index owner of equal length
    whose relocation-masked bytes are identical."""
    if INDEX_OWNERS is None or MAP_STARTS is None or a not in MAP_STARTS:
        return None
    chunks = INDEX_OWNERS.get(str(b), {}).get('chunks', [])
    if len(chunks) != 1 or chunks[0]['start'] != b:
        return None
    size = chunks[0]['end'] - b
    following = [x for x in MAP_STARTS if x > a]
    if not following or min(following) - a < size:
        return None
    try:
        if mask(compiled, a, size) != mask(native, b, size):
            return None
    except ValueError:
        return None
    return dict(kind='masked_body_at_index_owner', compiled_va=a, native_va=b, size=size)


def with_cells(attempt, compiled, native, known, evidence):
    """Retry a strict proof, binding only operands that satisfy the resourcestring-cell rule."""
    import re
    from address_link import LinkFailure
    for _ in range(8):
        try:
            return attempt()
        except LinkFailure as error:
            match = re.search(r'unresolved_address_identity: ([0-9a-f]+) -> ([0-9a-f]+) \((image_memory|relative_branch)\)', str(error))
            if not match:
                raise
            a, b = int(match[1], 16), int(match[2], 16)
            rule = (resourcestring_cell if match[3] == 'image_memory' else
                    lambda c, n, x, y, k: import_thunk(c, n, x, y) or masked_owner(c, n, x, y))
            note = None if a in known else rule(compiled, native, a, b, known)
            if note is None:
                raise
            known[a] = b
            evidence.append(note)
    raise AssertionError('too many resourcestring cells')


def link_proof(row):
    value = dict(schema=1, compiled_va=row['compiled_va'], native_va=row['va'], size=row['size'],
                 compiled_sha256=row['compiled_sha256'], native_sha256=row['native_sha256'],
                 instruction_sizes=row['instruction_sizes'], patches=row['patches'],
                 compiled_finally_handlers=row['compiled_finally_handlers'])
    if row['profile'] == 'dense_case':
        value.update(cfg_profile=cases.PROFILE, compiled_case_shape=row['graph'], native_case_shape=row['native_graph'])
    if row['profile'] == 'case_finally':
        from hashlib import sha256
        checker = Path(case_finally.__file__)
        value.update(cfg_profile=case_finally.PROFILE, compiled_case_shape=row['graph'], native_case_shape=row['native_graph'],
                     checker_sha256={q.name: sha256(q.read_bytes()).hexdigest()
                                     for q in (checker, checker.with_name('case_finally_envelope.py'))})
    return value


def run(install):
    native = base.engine.load_image()
    project = read(PROJECT / 'project.json')
    old = [project['pascal'], *project['pascal_layers']]
    template, = [l for l in project['pascal_layers'] if l.get('module') == STOCK_DIR.name]
    seed, = [l for l in project['pascal_layers'] if l.get('module') == 'remainder-seven-20261121']
    layer = recipe(seed, stock.SLUG, 'VariantOperationProbe.dpr', [DPR])
    assert layer == {k: v for k, v in template.items() if k not in ('module', 'functions', 'claim')}
    assert (PROJECT / SOURCE).read_bytes() == base.STOCK.read_bytes().replace(b'unit Variants;', b'unit C3StockVariants;', 1)
    index = read(ROOT / 'decomp/reference/native_ranges.json')
    ref = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    modules = {HERE.name, *(HERE.name + '-except-' + m.PROFILE for m in EXCEPT_LINKS)}
    other = [l for l in old if l.get('module') not in modules]
    occupied = [(f['va'], f['va'] + f['size']) for l in other for f in l['functions']]
    ledger = read(ROOT / 'recovery/accepted.json')
    occupied.extend((a, b) for r in ledger['functions'] if ref not in r['proof_sources'] for a, b in r['ranges'])
    _, _, spans_index, _ = names_and_bounds()
    nh = tuple(native_finally_handlers(native))
    assert nh == (0x404D1C,)
    assert not install or (not (HERE / 'proof.json').exists() and other == old)
    results, installations = [], []
    with tempfile.TemporaryDirectory(prefix='vr', dir=ROOT / '.local') as temp:
        work = Path(temp) / 'p'
        compiled, text = base.shared.compile_owned(base.helper, work, layer)
        entries = base.map_entries(text, compiled)
        mapped = base.MapBounds(text, compiled, entries).for_unit(UNIT.lower())
        lines = base.engine.line_tables(text, compiled)[UNIT.lower()]
        syntax = base.engine.declarations.source_index(work / SOURCE)
        symbols = {}
        for r in entries:
            symbols.setdefault(r['symbol'].lower(), set()).add(r['address'])
        handler, = symbols['system.@handlefinally']
        _, known, anchors = stock.setup(compiled, native, entries)
        known = dict(known)
        known[handler] = nh[0]
        spans, data_evidence = data_bindings(compiled, native, entries, symbols)
        cast, cast_evidence = accepted_overload(compiled, native, symbols)
        known[cast] = VARCAST
        # Compiler helpers: MAP spells C3StockVariants._X, IDR spells Variants.@X; both unique.
        native_names = names_and_bounds()[0]
        helper_evidence = []
        for name, addresses in symbols.items():
            if name.startswith('c3stockvariants._') and len(addresses) == 1:
                targets = native_names.get('variants.@' + name.split('._', 1)[1], set())
                if len(targets) == 1:
                    ca0, = addresses
                    known.setdefault(ca0, next(iter(targets)))
                    helper_evidence.append(dict(compiled=name, compiled_va=ca0, native_va=next(iter(targets))))
        starts = sorted(c['start'] for owner in index['ranges'].values() for c in owner['chunks'])
        module_ca, module_na, module_evidence = module_handle(compiled, native, symbols)
        global INDEX_OWNERS, MAP_STARTS
        INDEX_OWNERS = index['ranges']
        MAP_STARTS = sorted(r['address'] for r in entries if r['segment'] == 1)
        # Calls into bodies already installed elsewhere, named by their own proved MAP symbol.
        sys.path.insert(0, str(ROOT / 'tools'))
        import recovery_osw_bindings as osw
        evidence_project = dict(project, pascal_layers=[l for l in project['pascal_layers'] if l.get('module') not in modules])
        installed, installed_evidence = osw.installed_symbol_bindings(entries, compiled, native, evidence_project)
        for a, b in installed.items():
            known.setdefault(a, b)
        # System.LoadResString <-> native 0x407AE0 by the established structural runtime-boundary proof.
        loader = load('_imagelist_loadstr_contract', EXP / 'imagelist-construction-20261118/verify.py')
        def map_address(name):
            name = {'system.loadstr': 'system.loadresstring'}.get(name.casefold(), name.casefold())
            address, = symbols[name]
            return address
        load_ca, load_evidence = loader.runtime_boundary(native, compiled, text, map_address, 0x407AE0,
                                                         'System.LoadStr', names_and_bounds()[0])
        known.setdefault(load_ca, 0x407AE0)
        # System.@WStrCat: callees by masked index-owner identity, then the established all-path ABI trace.
        wstr_names = {r['symbol']: r['address'] for r in entries if r['segment'] == 1
                      and len(symbols[r['symbol'].lower()]) == 1}
        wstr_evidence = []
        for name, target in (('System.@WStrLen', 0x405D84), ('System.@NewWideString', 0x405B20),
                             ('System.Move', 0x403104), ('System.WStrSet', 0x405B38)):
            note = masked_owner(compiled, native, wstr_names[name], target)
            assert note is not None, name
            known.setdefault(wstr_names[name], target)
            wstr_evidence.append(dict(note, symbol=name))
        contract = load('_wstrcat_contract', EXP / 'unicode-ui-20261116b/wstrcat_contract.py')
        class _Managed:
            @staticmethod
            def bounded(pe, at, upper, _handler):
                return base.bounded_body(pe, at, upper, profile='recovery')[0], None
        class _Prior:
            managed = _Managed
        wstr_binding, wstr_contract = contract.pin(compiled, native, dict(wstr_names, **{'System.@HandleFinally': handler}),
                                                   index, _Prior, known)
        for a, b in wstr_binding.items():
            known.setdefault(a, b)
        wstr_evidence.extend(wstr_contract)
        classes, class_evidence = osw.class_header_bindings(compiled, native)
        callbacks, callback_evidence = callback_storage(compiled, native, symbols)
        for a, b in callbacks.items():
            known.setdefault(a, b)
        for a, b in classes.items():
            known.setdefault(a, b)
        known.setdefault(module_ca, module_na)
        cell_evidence = []
        literal_evidence = []
        # Call cycles (AnyOp -> _VarOp -> SimpleVarOp -> AnyOp): seed only the cycle's own
        # pairings; each is established by its member's exact proof below (asserted after the loop).
        joint = {}
        dependencies = []
        for case in read(HERE / 'cases.json'):
            if case.get('joint'):
                ca0, = [a for a, m in mapped.items() if m['name'].casefold() == case['method'].casefold()]
                joint[ca0] = case['va']
                known.setdefault(ca0, case['va'])
        for case in read(HERE / 'cases.json'):
            va, method, profile = case['va'], case['method'], case['profile']
            label = UNIT + '.' + method
            chunks = [(c['start'], c['end']) for c in index['ranges'][str(va)]['chunks']]
            assert chunks[0][0] == va
            top = max(end for _, end in chunks)
            assert not any(a < top and va < b for a, b in occupied), label
            assert not any(a < top and va < b and owner != va for a, b, owner in spans_index), label
            assert not any(int(key) != va and c['start'] < top and va < c['end']
                           for key, owner in index['ranges'].items() for c in owner['chunks']), label
            ca, = [a for a, m in mapped.items() if m['name'].casefold() == method.casefold()]
            cap = mapped[ca]['upper_bound']
            case_spans = spans
            if case.get('trailing_literal'):
                code0, _ = base.bounded_body(compiled, ca, cap, profile='recovery', finally_handlers=(handler,))
                extra, note = trailing_literal(compiled, ca, len(code0), native, va, case['trailing_literal'])
                case_spans = [*spans, extra]
                literal_evidence.append(dict(note, owner=label))
            except_proof = None
            if profile == 'except':
                native_upper = starts[bisect.bisect_right(starts, top - 1)]
                runtimes = {role: next(iter(symbols[name])) for role, name in RUNTIME_NAMES.items()}
                assert all(len(symbols[name]) == 1 for name in RUNTIME_NAMES.values())
                bindings = dict(known)
                for item in case_spans:          # evidenced typed-data anchors, exact symbol starts
                    bindings.setdefault(item['rebuilt'], item['native'])
                candidates = [m for m in EXCEPT_LINKS if case.get('except_profile', 'auto') in ('auto', m.PROFILE)]
                failures = []
                for link in candidates:
                    bound = __import__(link.bounded.__module__).bounded
                    try:
                        code, cg, instructions, _ = bound(compiled, ca, cap, runtimes)
                        raw, ng, _, _ = bound(native, va, native_upper, NATIVE_RUNTIMES)
                        except_proof = with_cells(lambda: link.prove(code, ca, compiled, raw, va, native, bindings,
                                                                     compiled_runtimes=runtimes, native_runtimes=NATIVE_RUNTIMES),
                                                  compiled, native, bindings, cell_evidence)
                        break
                    except Exception as error:   # next versioned exception profile
                        failures.append(link.PROFILE + ': ' + str(error)[:120])
                else:
                    raise AssertionError(label + ' ' + ' | '.join(failures))
                top = va + len(raw)
                assert top >= max(end for _, end in chunks), label
                assert not any(a < top and va < b for a, b in occupied), label
                assert not any(a < top and va < b and owner != va for a, b, owner in spans_index), label
                assert not any(int(key) != va and c['start'] < top and va < c['end']
                               for key, owner in index['ranges'].items() for c in owner['chunks']), label
                patches = except_proof['patches']
            elif profile == 'frames':
                # Handler stubs/epilogue may follow the indexed chunk up to the next indexed start.
                native_upper = starts[bisect.bisect_right(starts, top - 1)]
                code, _, cg = frames.bounded(compiled, ca, cap, (handler,))
                raw, _, ng = frames.bounded(native, va, native_upper, nh)
                top = va + len(raw)
                assert top >= max(end for _, end in chunks) and len(cg['frames']) == len(ng['frames']), label
                assert not any(a < top and va < b for a, b in occupied), label
                assert not any(a < top and va < b and owner != va for a, b, owner in spans_index), label
                assert not any(int(key) != va and c['start'] < top and va < c['end']
                               for key, owner in index['ranges'].items() for c in owner['chunks']), label
                instructions = decode(code, ca)
                patches = with_cells(lambda: prove_body(code, ca, compiled, raw, va, native, known, spans=case_spans,
                                                        finally_handlers=nh), compiled, native, known, cell_evidence)
            elif profile == 'case_finally':
                native_upper = starts[bisect.bisect_right(starts, top - 1)]
                code, cg, instructions, _ = case_finally.bounded(compiled, ca, cap, (handler,))
                raw, ng, _, _ = case_finally.bounded(native, va, native_upper, nh)
                top = va + len(raw)
                assert top >= max(end for _, end in chunks), label
                assert not any(a < top and va < b for a, b in occupied), label
                assert not any(a < top and va < b and owner != va for a, b, owner in spans_index), label
                assert not any(int(key) != va and c['start'] < top and va < c['end']
                               for key, owner in index['ranges'].items() for c in owner['chunks']), label
                patches, cg, ng = with_cells(lambda: case_finally.prove(code, ca, compiled, raw, va, native, known,
                                                                        spans=case_spans, finally_handlers=nh),
                                             compiled, native, known, cell_evidence)
            elif profile == 'dense_case':
                assert len(chunks) > 1
                code, _, instructions, _ = cases.bounded(compiled, ca, cap, (handler,))
                raw, _, _, _ = cases.bounded(native, va, top, nh)
                patches, cg, ng = with_cells(lambda: cases.prove(code, ca, compiled, raw, va, native, known, spans=case_spans,
                                                                    finally_handlers=nh), compiled, native, known, cell_evidence)
            else:
                assert profile == 'ordinary' and len(chunks) == 1
                code, _ = base.bounded_body(compiled, ca, cap, profile='recovery', finally_handlers=(handler,))
                raw, _ = base.bounded_body(native, va, top, profile='recovery', finally_handlers=nh)
                instructions = decode(code, ca)
                patches = with_cells(lambda: prove_body(code, ca, compiled, raw, va, native, known, spans=case_spans,
                                                        finally_handlers=nh), compiled, native, known, cell_evidence)
                graph = lambda a, data: dict(entry=a, size=len(data), instructions=[
                    dict(offset=i.address - a, size=i.size, mnemonic=i.mnemonic, operands=i.op_str) for i in decode(data, a)])
                cg, ng = graph(ca, code), graph(va, raw)
            assert len(code) == len(raw) == top - va, (label, len(code), len(raw), top - va)
            if case.get('dependency_only'):
                # Inline-asm Pascal: compiled from source and byte-proved only to evidence its
                # entry for callers; never installed and never credited.
                try:
                    base.engine.declarations.source_owner(syntax, lines, label.lower(), ca, len(code))
                except Exception as error:
                    assert 'ASM' in str(error) or 'asm' in str(error), error
                else:
                    raise AssertionError('dependency_only case must be source-excluded: ' + label)
                proof = except_proof if except_proof is not None else link_proof(dict(
                    va=va, compiled_va=ca, size=len(raw), compiled_sha256=digest(code), native_sha256=digest(raw),
                    instruction_sizes=[i.size for i in instructions], patches=patches, graph=cg, native_graph=ng,
                    profile=profile, compiled_finally_handlers=[]))
                assert replay_link(code, ca, compiled, va, proof) == raw if profile in ('ordinary', 'frames') else True
                dependencies.append(dict(va=va, compiled_va=ca, size=len(raw), symbol=label, profile=profile,
                                         native_sha256=digest(raw), status='zero_credit_dependency'))
                known[ca] = va
                print('dependency', hex(va), len(raw), label, flush=True)
                continue
            source = base.engine.declarations.source_owner(syntax, lines, label.lower(), ca, len(code))
            assert source['declaration'] == case['declaration'] and source['parent'] is None, source
            indexed = sum(b - a for a, b in chunks)
            used = {p['compiled_target'] for p in patches if p['evidence'] == 'pinned_symbol_binding'}
            row = dict(va=va, compiled_va=ca, size=len(raw), symbol=label, map_symbol=label, name=method,
                       profile=profile, native_chunks=[dict(start=a, end=b) for a, b in chunks],
                       indexed_bytes=indexed, outside_index_bytes=len(raw) - indexed,
                       code=code.hex(), native=raw.hex(), compiled_sha256=digest(code), native_sha256=digest(raw),
                       instruction_sizes=[i.size for i in instructions], patches=patches, graph=cg, native_graph=ng,
                       compiled_finally_handlers=[handler] if any(p['native_target'] == nh[0] for p in patches) else [],
                       source=dict(source, path=SOURCE), status='full_pascal_exact',
                       bindings=sorted(used))
            proof = except_proof if except_proof is not None else link_proof(row)
            replay = (cases.replay if profile == 'dense_case' else case_finally.replay if profile == 'case_finally' else
                      next(m for m in EXCEPT_LINKS if m.PROFILE == except_proof['cfg_profile']).replay if profile == 'except'
                      else replay_link)
            assert replay(code, ca, compiled, va, proof) == raw
            results.append(row)
            installations.append(dict(unit=UNIT, name=method, map_symbol=label, va=va, size=len(raw), indexed_bytes=indexed,
                                      baseline_sha256=digest(raw), file_offset=native.get_offset_from_rva(va - project['image_base']),
                                      instructions=len(row['instruction_sizes']), link_proof=proof))
            occupied.append((va, top))
            known[ca] = va   # a body proved earlier in this batch identifies its own entry
            print('proved', hex(va), len(raw), indexed, label, profile, flush=True)
    proved_pairs = {(r['compiled_va'], r['va']) for r in results}
    assert all((ca0, va0) in proved_pairs for ca0, va0 in joint.items()), 'joint cycle member not proved'
    # Exception-profile bodies need a dedicated layer (the builder's fixed-slot policy).
    except_rows = [f for f in installations if f['link_proof'].get('cfg_profile', '').startswith('d7-except-')]
    dedicated = []
    for link in EXCEPT_LINKS:
        rows = [f for f in except_rows if f['link_proof']['cfg_profile'] == link.PROFILE]
        if rows:
            dedicated.append(dict(layer, module=HERE.name + '-except-' + link.PROFILE, functions=rows,
                                  claim='Dedicated ' + link.PROFILE + ' layer of the same editable source and fresh proofs.'))
    layer.update(module=HERE.name, functions=[f for f in installations if f not in except_rows],
                 claim='Editable source verified by native ownership, fresh Delphi MAP/CFG and strict operand replay.')
    produced = [layer, *dedicated]
    total = sum(r['size'] for r in results)
    report = dict(module=HERE.name, accepted_count=len(results), full_native_bytes=total,
                  indexed_bytes=sum(r['indexed_bytes'] for r in results),
                  outside_index_bytes=sum(r['outside_index_bytes'] for r in results),
                  functions=results, anchors=anchors, data_bindings=data_evidence,
                  overload_bindings=[cast_evidence], literal_bindings=literal_evidence,
                  helper_name_bindings=helper_evidence, bounds_profile=frames.PROFILE,
                  module_binding=module_evidence, resourcestring_cells=cell_evidence,
                  installed_symbol_bindings=sorted(installed_evidence, key=lambda e: e['compiled_va']),
                  load_resource_string=dict(compiled_va=load_ca, native_va=0x407AE0, proof=load_evidence),
                  class_bindings=class_evidence, callback_storage=callback_evidence, wstrcat=wstr_evidence,
                  joint_cycle=[dict(compiled_va=a, native_va=b) for a, b in sorted(joint.items())],
                  zero_credit_dependencies=dependencies,
                  pins=dict(binary_sha256=BASELINE, index_sha256=digest((ROOT / 'decomp/reference/native_ranges.json').read_bytes())),
                  source_edit_completed=False, runtime_tested=False)
    pins = {p.relative_to(ROOT).as_posix(): digest(p.read_bytes())
            for p in (Path(__file__), HERE / 'cases.json', EXP / 'cadencer-subscriber-properties-20261121/pascal_batch.py',
                      ROOT / 'tools/recovery_compile_group.py', base.STOCK, *CHECKED)}
    pins.update({'decomp/recovered/' + s['path']: s['sha256'] for s in layer['sources']})
    import json as _json
    report = _json.loads(base.encode(report))     # canonical JSON form (borrowed evidence carries tuples)
    if install:
        project['pascal_layers'].extend(produced)
        (PROJECT / 'project.json').write_bytes(base.v.ENC(project))
        (HERE / 'proof.json').write_bytes(base.encode(report))
        (HERE / 'inputs-sha256.json').write_bytes(base.encode(pins))
    else:
        assert [l for l in old if l.get('module') in modules] == produced
        frozen = read(HERE / 'proof.json')
        changed = sorted(k for k in set(report) | set(frozen) if report.get(k) != frozen.get(k))
        assert report == frozen and pins == read(HERE / 'inputs-sha256.json'), (changed,
            sorted(k for k in set(pins) | set(read(HERE / 'inputs-sha256.json')) if pins.get(k) != read(HERE / 'inputs-sha256.json').get(k)))
    print('Fresh source bytes', total, flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--install', action='store_true')
    run(parser.parse_args().install)
