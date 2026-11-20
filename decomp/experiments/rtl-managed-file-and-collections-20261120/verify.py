"""Fresh proof for five stock Delphi file, collection and exception bodies."""

import argparse
import importlib.util
from pathlib import Path
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXPERIMENTS = HERE.parent
MODULE = HERE.name
SHARED = EXPERIMENTS / 'delphi-file-dialog-20261120'
OVERLOADS = EXPERIMENTS / 'rtl-file-and-list-overloads-20261120/proof.json'
FILE = 'Classes.TFileStream.Create'
ASSIGN = 'Classes.TCollection.Assign'
ERROR = 'Classes.TStrings.Error'
ABORT = 'SysUtils.Abort'
SCOPE = (
    (FILE, 0x4281C0, 338, 'constructor TFileStream.Create(const FileName: string; Mode: Word; Rights: Cardinal);'),
    (ASSIGN, 0x425C8C, 149, 'procedure TCollection.Assign(Source: TPersistent);'),
    (ERROR, 0x4264D0, 50, 'procedure TStrings.Error(const Msg: string; Data: Integer);'),
    (ERROR, 0x426508, 85, 'procedure TStrings.Error(Msg: PResStringRec; Data: Integer);'),
    (ABORT, 0x410DB4, 29, 'procedure Abort;'),
)
FINALLY = 0x404D1C


def raised_source(helper, source_dir, text, compiled, at, size, unit, declaration, statement):
    """Check the parent Pascal source and attribute the separate EBP helper to ASM."""
    path = source_dir / f'{unit}.pas'
    lines = path.read_text(encoding='latin1').splitlines()
    start = lines.index(declaration, lines.index('implementation'))
    nonempty = [(line, value.strip()) for line, value in enumerate(lines[start + 1:], start + 2) if value.strip()]
    raise_line = nonempty[5][0]
    values = [value.replace(' ', '') for _, value in nonempty[:7]]
    helper.require(values == ['functionReturnAddr:Pointer;', 'asm', 'MOVEAX,[EBP+4]', 'end;',
                              'begin', statement.replace(' ', ''), 'end;'], 'Unexpected Delphi raise source')
    map_lines = helper.source_check.vcl.scene.line_table(text, compiled, unit)
    helper.require(any(at <= address < at + size and line == raise_line for address, line in map_lines),
                   'Pascal raise missing from source line MAP')
    return dict(file=path.name, first_line=start + 1, end_line=nonempty[6][0] + 1,
                declaration=declaration, nested_asm_source_credit=0)


def resource_error_source(helper, source_dir, text, compiled, at, size, declaration):
    path = source_dir / 'Classes.pas'
    lines = path.read_text(encoding='latin1').splitlines()
    start = lines.index(declaration)
    helper.require(lines[start+1:start+4] == ['begin', '  Error(LoadResString(Msg), Data);', 'end;'],
                   'Different Pascal resource error overload')
    map_lines = helper.source_check.vcl.scene.line_table(text, compiled, 'Classes')
    helper.require(any(at <= address < at+size and line == start+3 for address, line in map_lines),
                   'Resource error Pascal statement missing from MAP')
    return dict(file=path.name, first_line=start+1, end_line=start+5, declaration=declaration)


def managed_graph(helper, pe, at, top, size, name, finally_at, runtimes):
    """Check the two exact SEH layouts, including relocated handler and cleanup paths."""
    from address_link import address_fields, closed_cfg, relocation_types
    from capstone.x86_const import X86_OP_MEM, X86_REG_FS

    v, require = helper.v, helper.require
    code = v.image_bytes(pe, at, size)
    instructions = v.decode(code, at)
    if name == FILE:
        registration, unlink, landing, continuation = 0x2D, 0x10E, 0x129, 0x130
        restore = 0x13D
        padding = b'\x8b\xc0'
    else:
        registration, unlink, landing, continuation = 0x25, 0x68, 0x7E, 0x8F
        restore = None
        padding = b'\x8d\x40\x00'
    require(top == at + size + len(padding) and v.image_bytes(pe, at + size, len(padding)) == padding,
            'Independent bound and alignment differ: ' + name)
    def ptr(offset):
        return (at + offset).to_bytes(4, 'little')

    cleanup = unlink + 13
    require(code[registration:registration+14] == bytes.fromhex('33c05568') + ptr(landing)
            + bytes.fromhex('64ff30648920'), 'Missing registered Delphi handler')
    require(code[unlink:cleanup] == bytes.fromhex('33c05a595964891068') + ptr(continuation),
            'Different normal cleanup continuation')
    offsets = {ins.address - at: ins for ins in instructions}
    require(code[landing-1] == 0xC3 and offsets[landing].mnemonic == offsets[landing+5].mnemonic == 'jmp'
            and offsets[landing].size == 5 and offsets[landing].operands[0].imm == finally_at
            and offsets[landing+5].size == 2 and offsets[landing+5].operands[0].imm == at + cleanup,
            'Different Delphi finally thunk')
    types = relocation_types(pe)
    require(types.get(at + registration + 4) == types.get(at + unlink + 9) == 3,
            'Handler or continuation relocation differs')
    fs_sites = {registration+8, registration+11, unlink+5}
    if restore is not None:
        allocation = next(ins for ins in instructions if ins.mnemonic == 'call')
        off = allocation.address-at
        require(code[off-7:off] == bytes.fromhex('84d2740883c4f0') and allocation.operands[0].imm == runtimes[0],
                'Different conditional class allocation')
        require(code[continuation:continuation+9] == bytes.fromhex('8bc3807dff00740fe8')
                and offsets[continuation+8].operands[0].imm == runtimes[1]
                and code[restore:] == bytes.fromhex('648f050000000083c40c8bc35f5e5b8be55dc20800'),
                'Different saved flag, class cleanup or 8-byte return ABI')
        fs_sites.add(restore)
    observed = {ins.address-at for ins in instructions for op in ins.operands
                if op.type == X86_OP_MEM and op.mem.segment == X86_REG_FS}
    require(observed == fs_sites, 'Unexpected FS access outside the proved frame')
    closed_cfg(instructions, at, address_fields(instructions, at, pe), (finally_at,))
    return code, dict(entry=at, end=at+size, upper_bound=top, registration=registration, unlink=unlink,
                      cleanup=cleanup, handler=landing, continuation=continuation, fs_sites=sorted(fs_sites),
                      instructions=[[i.address-at, i.size] for i in instructions])


def verify(home, install):
    spec = importlib.util.spec_from_file_location('_managed_rtl_carrier', SHARED / 'verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    helper = shared.load(shared.RTL, '_managed_rtl_identifications')
    v, require, read = helper.v, helper.require, helper.read
    from address_link import relocation_types, resource_string_identity
    from graph_link import bounded_body
    from error_maps import INPUTS as RESOURCE_INPUTS, load_resource_body

    native, index, manifest, pins = v.s.base.p.inputs()
    layer = helper.layer_seed(manifest)
    compiled, text = shared.compile_owned(helper, home, layer)
    entries = v.s.base.b.b.b.map_entries(text, compiled)
    mapped, idr = helper.symbols(entries)
    for path in helper.IDR:
        for name, address in shared.IDR_LINE.findall(path.read_text()):
            idr[name.casefold()].add(int(address, 16))
    bounds = {at: row for unit in ('Classes', 'SysUtils')
              for at, row in v.code_symbols(text, compiled, unit, allow_methods=True).items()}
    native_entries = {at for addresses in idr.values() for at in addresses}
    handler, = mapped[1, 'system.@handlefinally']
    handlers = (handler, FINALLY)
    runtime = v.ctor.runtime_pairs(text, compiled, native, v.D)
    runs = tuple(zip(*(runtime[symbol] for symbol in ('System.@ClassCreate', 'System.@AfterConstruction'))))
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    occupied = [(row['va'], row['va'] + row['size']) for prior in layers if prior.get('module') != MODULE
                for row in prior['functions']]
    report_path = HERE / 'proof.json'
    pin_path = HERE / 'inputs-sha256.json'
    report_rel = report_path.relative_to(ROOT).as_posix()
    source_dir = home / helper.CARRIER
    cases, bodies = [], {}
    for name, va, size, declaration in SCOPE:
        native_names = sorted(idr[name.casefold()])
        map_names = sorted(mapped[1, name.casefold()])
        require(len(native_names) == len(map_names) == (2 if name in (FILE, ERROR) else 1),
                'MAP and native overload cardinality differ: ' + name)
        ca = map_names[native_names.index(va)]
        native_top = min(at for at in native_entries if at > va)
        ca_top = bounds[ca]['upper_bound']
        chunks = index['ranges'][str(va)]['chunks']
        end = va + size
        require(chunks[0]['start'] == va and max(c['end'] for c in chunks) <= end <= native_top,
                'Native owned extent differs: ' + name)
        require(not any(c['start'] < end and va < c['end'] for key, owner in index['ranges'].items()
                        if key != str(va) for c in owner['chunks']), 'Another native owner overlaps ' + name)
        require(not any(lo < end and va < hi for lo, hi in occupied), 'Installed Pascal/DCU overlap: ' + name)
        for owner in ledger:
            if any(lo < end and va < hi for lo, hi in owner['ranges']):
                require(owner['va'] == va and owner['ranges'] == [[va, end]] and report_rel in owner['proof_sources'],
                        'Ledger owner overlaps ' + name)
        unit = name.partition('.')[0]
        if name == ABORT or va == 0x4264D0:
            statement = ('raise EAbort.CreateRes(@SOperationAborted) at ReturnAddr;' if name == ABORT
                         else 'raise EStringListError.CreateFmt(Msg, [Data]) at ReturnAddr;')
            source = raised_source(helper, source_dir, text, compiled, ca, size, unit, declaration, statement)
        elif va == 0x426508:
            source = resource_error_source(helper, source_dir, text, compiled, ca, size, declaration)
        else:
            source = helper.source_check.source_owner(source_dir, name, text, compiled, ca, size)
        require(source['declaration'].splitlines()[0] == declaration, 'Different Pascal declaration: ' + name)
        if name in (FILE, ASSIGN):
            code, cg = managed_graph(helper, compiled, ca, ca_top, size, name, handlers[0], runs[0])
            raw, ng = managed_graph(helper, native, va, native_top, size, name, handlers[1], runs[1])
        elif va == 0x426508:
            code, cg = v.s.managed.bounded(compiled, ca, ca_top, handlers[0])
            raw, ng = v.s.managed.bounded(native, va, native_top, handlers[1])
        else:
            code, _ = bounded_body(compiled, ca, ca_top, 'recovery')
            raw, _ = bounded_body(native, va, native_top, 'recovery')
            cg = dict(entry=ca, upper_bound=ca_top, end=ca+len(code))
            ng = dict(entry=va, upper_bound=native_top, end=va+len(raw))
        require(len(code) == len(raw) == size, 'Independent CFG extent differs: ' + name)
        cases.append((name, ca, va, code, raw, cg, ng, chunks, dict(source, path=f'{helper.CARRIER}/{unit}.pas')))
        bodies[f'{name}@{va:08X}'] = ca, code, va, raw

    bindings, basis = {}, {}

    def bind(a, b, detail):
        require(bindings.setdefault(a, b) == b, 'Conflicting Delphi operand binding')
        basis[a] = dict(detail, compiled=a, native=b)

    for a, b, item in shared.named_calls(helper, entries, mapped, idr, compiled, native, bodies):
        bind(a, b, item)
    for symbol, (a, b) in runtime.items():
        bind(a, b, dict(symbol=symbol))
    a, b = load_resource_body(compiled, native, mapped, idr)
    bind(a, b, dict(kind='Verified Delphi LoadResString ABI, resource descriptor and return flow'))
    for class_name in ('EFCreateError', 'EFOpenError', 'EStringListError', 'EAbort', 'TCollection'):
        a, b, detail = shared.class_cell(helper, class_name, compiled, native)
        require(relocation_types(compiled).get(a) == relocation_types(native).get(b) == 3, 'Missing VMT relocation')
        bind(a, b, detail)

    previous = read(OVERLOADS)
    rights, = [row for row in previous['functions'] if row['va'] == 0x40CDA8]
    previous_rel = OVERLOADS.relative_to(ROOT).as_posix()
    require(any(row['va'] == rights['va'] and previous_rel in row['proof_sources'] for row in ledger)
            and mapped[1, 'sysutils.filecreate'] == {rights['compiled_va'], rights['compiled_va'] - 36}
            and all(v.sha(v.image_bytes(pe, rights[key], rights['size'])) == rights[digest]
                    for pe, key, digest in ((compiled, 'compiled_va', 'compiled_sha256'), (native, 'va', 'native_sha256'))),
            'Installed rights overload changed')
    bind(rights['compiled_va'], rights['va'], dict(symbol='SysUtils.FileCreate', witness=previous_rel))

    short_error = cases[2]
    a, b = short_error[1] - 4, short_error[2] - 4
    require(a in mapped[1, 'classes.returnaddr'] and b in idr['classes.sub_004264cc']
            and all(v.image_bytes(pe, at, 4) == bytes.fromhex('8b4504c3') for pe, at in ((compiled, a), (native, b))),
            'Wrong TStrings nested return-address helper')
    bind(a, b, dict(symbol='Classes.TStrings.Error.ReturnAddr', body='8b4504c3'))

    modules = (mapped[2, 'sysinit.hinstance'], {0x8FD668})
    resources = (
        ('SFCreateErrorEx', 0x423704, 0x8FCDCC, 'Cannot create file "%s". %s'),
        ('SFOpenErrorEx', 0x4234B4, 0x8FBA14, 'Cannot open file "%s". %s'),
        ('SOperationAborted', 0x4235AC, 0x8FC284, 'Operation aborted'),
    )
    for symbol, a, b, label in resources:
        for pe, at, mod in zip((compiled, native), (a, b), modules):
            require(relocation_types(pe).get(at) == 3, 'Missing resource import relocation')
            resource = resource_string_identity(pe, v.s.ptr(pe, at))
            require(resource and {resource[0]} == mod and resource[1] == {0: label},
                    'Different language, resource text or module: ' + symbol)
        bind(a, b, dict(symbol=symbol, text=label))

    rows, functions = [], []
    for name, ca, va, code, raw, cg, ng, chunks, source in cases:
        unit, method = name.split('.', 1)
        size = len(code)
        indexed = sum(c['end'] - c['start'] for c in chunks)
        row_patches = v.prove_body(code, ca, compiled, raw, va, native, bindings, finally_handlers=(FINALLY,))
        if va == short_error[2]:
            # Close the Pascal raising overload before using it as a callee in the resource overload.
            bind(ca, va, dict(symbol=name, declaration=source['declaration'], proved_native_sha256=v.sha(raw)))
        instructions = [ins.size for ins in v.decode(code, ca)]
        row = dict(symbol=name, name=method, map_symbol=name, va=va, compiled_va=ca, size=size,
                   code=code.hex(), native=raw.hex(), source=source, native_chunks=chunks,
                   indexed_bytes=indexed, outside_index_bytes=size-indexed, compiled_sha256=v.sha(code),
                   native_sha256=v.sha(raw), patches=row_patches, graph=cg, native_graph=ng,
                   instruction_sizes=instructions, compiled_finally_handlers=[handler] if name in (FILE, ASSIGN)
                   or va == 0x426508 else [], profile='ordinary', status='full_pascal_exact')
        link = v.proof(row)
        require(v.replay_link(code, ca, compiled, va, link) == raw, 'Exact replay differs: ' + name)
        rows.append(row)
        item = dict(unit=unit, name=method, va=va, size=size, indexed_bytes=indexed,
                    instructions=len(instructions), baseline_sha256=row['native_sha256'], link_proof=link,
                    file_offset=native.get_offset_from_rva(va - manifest['image_base']))
        if name not in (FILE, ERROR):
            item['map_symbol'] = name
        functions.append(item)

    used = {p['compiled_target'] for row in rows for p in row['patches'] if p['evidence'] == 'pinned_symbol_binding'}
    total = sum(row['size'] for row in rows)
    indexed = sum(row['indexed_bytes'] for row in rows)
    report = dict(module=MODULE, functions=rows, bindings={a: basis[a] for a in sorted(used)},
                  pins={key: value for key, value in pins.items() if key != 'manifest_sha256'},
                  sources={r['path']: r['sha256'] for r in layer['sources']}, accepted_count=len(rows),
                  full_native_bytes=total, indexed_bytes=indexed, outside_index_bytes=total-indexed,
                  source_edit_completed=False, runtime_tested=False)
    layer.update(module=MODULE, claim='Full file stream constructor, collection assignment and exception overloads.',
                 functions=functions)
    paths = (Path(__file__), SHARED / 'verify.py', OVERLOADS, v.D / 'reference/library_matches.json',
             *RESOURCE_INPUTS, *(v.D / 'recovered' / r['path'] for r in layer['sources']))
    hashes = {'decomp/' + name: value for name, value in helper.inventory().items()}
    hashes.update({path.relative_to(ROOT).as_posix(): helper.digest(path) for path in paths})
    existing = [item for item in layers if item.get('module') == MODULE]
    if install:
        require(not existing and not report_path.exists() and not pin_path.exists(), 'Layer already installed')
        manifest['pascal_layers'].append(layer)
        (v.D / 'recovered/project.json').write_bytes(v.ENC(manifest))
        report_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
    else:
        require(existing == [layer] and report_path.read_bytes() == v.ENC(report), 'Fresh proof differs')
        require(read(pin_path) == hashes, 'Frozen proof inputs differ')
    print(f'{len(rows)} Delphi bodies / {total} exact bytes / {total-indexed} outside the fixed index')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--work', type=Path, help='New directory for DLL and MAP')
    args = parser.parse_args()
    if args.work:
        verify(args.work.resolve(), args.install)
    else:
        with tempfile.TemporaryDirectory(prefix='d7managed-') as folder:
            verify(Path(folder) / 'p', args.install)


if __name__ == '__main__':
    main()
