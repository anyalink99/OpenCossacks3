"""Fresh Delphi proof and manifest installation for three RTL overloads."""

import argparse
import importlib.util
from pathlib import Path
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SHARED = HERE.parent / 'delphi-file-dialog-20261120'
MODULE = HERE.name
SCOPE = (
    ('SysUtils.FileCreate', 0x40CDA8, 1, 'function FileCreate(const FileName: string; Rights: Integer): Integer;'),
    ('Classes.TList.Error', 0x424C54, 0, 'class procedure TList.Error(const Msg: string; Data: Integer);'),
    ('Classes.TFileStream.Create', 0x42817C, 0, 'constructor TFileStream.Create(const FileName: string; Mode: Word);'),
)
FILE_CORE = 'decomp/experiments/rtl-core-20261116/proof.json'
FILE_STREAM = 'decomp/experiments/delphi-file-dialog-20261120/rtl-file-proof.json'


def list_error_source(helper, source_dir, text, compiled, at, size):
    """Attribute the parent Pascal body without crediting its nested ASM helper."""
    path = source_dir / 'Classes.pas'
    lines = path.read_text(encoding='latin1').splitlines()
    declaration = SCOPE[1][3]
    start = lines.index(declaration)
    stop = lines.index('class procedure TList.Error(Msg: PResStringRec; Data: Integer);', start)
    raise_line = '  raise EListError.CreateFmt(Msg, [Data]) at ReturnAddr;'
    body = [line.strip() for line in lines[start + 1:stop] if line.strip()]
    helper.require(body == ['function ReturnAddr: Pointer;', 'asm', 'MOV     EAX,[EBP+4]', 'end;',
                            'begin', raise_line.strip(), 'end;'], 'Unexpected TList.Error source body')
    source_line = lines.index(raise_line, start, stop) + 1
    map_lines = helper.source_check.vcl.scene.line_table(text, compiled, 'Classes')
    helper.require(any(at <= address < at + size and line == source_line for address, line in map_lines),
                   'TList.Error Pascal raise is missing from the MAP')
    return dict(file=path.name, first_line=start + 1, end_line=stop + 1, declaration=declaration,
                nested_asm_source_credit=0)


def verify(home, install):
    spec = importlib.util.spec_from_file_location('_rtl_overload_carrier', SHARED / 'verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    helper = shared.load(shared.RTL, '_rtl_overload_identities')
    v, require, read = helper.v, helper.require, helper.read
    from address_link import relocation_types
    from graph_link import bounded_body

    native, index, manifest, pins = v.s.base.p.inputs()
    layer = helper.layer_seed(manifest)
    compiled, text = shared.compile_owned(helper, home, layer)
    entries = v.s.base.b.b.b.map_entries(text, compiled)
    mapped, idr = helper.symbols(entries)
    for path in helper.IDR:
        for name, address in shared.IDR_LINE.findall(path.read_text()):
            idr[name.casefold()].add(int(address, 16))
    bounds = {at: entry for unit in ('Classes', 'SysUtils')
              for at, entry in v.code_symbols(text, compiled, unit, allow_methods=True).items()}
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    occupied = [(fn['va'], fn['va'] + fn['size']) for layer in layers if layer.get('module') != MODULE
                for fn in layer['functions']]
    report_path = HERE / 'proof.json'
    pin_path = HERE / 'inputs-sha256.json'
    report_rel = report_path.relative_to(ROOT).as_posix()
    source_dir = home / helper.CARRIER
    native_entries = {at for addresses in idr.values() for at in addresses}

    pairs, evidence = {}, {}

    def bind(ca, va, basis):
        require(pairs.setdefault(ca, va) == va, 'Conflicting overload binding')
        evidence[ca] = dict(basis, compiled=ca, native=va)

    # The one-argument overload is an installed, independently replayed witness.
    create = 'SysUtils.FileCreate'
    single_ca, rights_ca = sorted(mapped[1, create.casefold()])
    single_va, rights_va = sorted(idr[create.casefold()])
    require((single_va, rights_va) == (0x40CD84, 0x40CDA8), 'Different native FileCreate overloads')
    witness, = [fn for fn in read(ROOT / FILE_CORE)['functions'] if fn['va'] == single_va]
    witness_owner, = [fn for fn in ledger if fn['va'] == single_va and FILE_CORE in fn['proof_sources']]
    witness_size = witness['size']
    require(witness_owner['ranges'] == [[single_va, single_va + witness_size]], 'FileCreate witness ownership changed')
    single = helper.source_check.source_owner(source_dir, create, text, compiled, single_ca, witness_size)
    require(single['declaration'].splitlines()[0] == 'function FileCreate(const FileName: string): Integer;',
            'Different one-argument FileCreate ABI')
    single_code, _ = bounded_body(compiled, single_ca, bounds[single_ca]['upper_bound'], 'recovery')
    single_raw, _ = bounded_body(native, single_va, single_va + witness_size, 'recovery')
    require(len(single_code) == witness_size and v.sha(single_raw) == witness['native_sha256'],
            'FileCreate witness extent or bytes changed')
    single_branches = {a: b for a, b, _ in shared.named_calls(
        helper, entries, mapped, idr, compiled, native, {create: (single_ca, single_code, single_va, single_raw)})}
    witness_patches = v.prove_body(single_code, single_ca, compiled, single_raw, single_va, native, single_branches)
    bind(single_ca, single_va, dict(declaration=single['declaration'], witness=FILE_CORE,
                                   compiled_body=single_code.hex(), native_body=single_raw.hex(),
                                   patches=witness_patches))

    # ReturnAddr is Delphi's three-byte EBP caller-address read plus RET.
    list_ca = min(mapped[1, 'classes.tlist.error'])
    return_ca, return_va = list_ca - 4, 0x424C50
    require(return_ca in mapped[1, 'classes.returnaddr'] and return_va in idr['classes.returnaddr']
            and all(v.image_bytes(pe, at, 4) == bytes.fromhex('8b4504c3')
                                        for pe, at in ((compiled, return_ca), (native, return_va))),
            'Classes.ReturnAddr calling frame differs')
    bind(return_ca, return_va, dict(symbol='Classes.ReturnAddr', body='8b4504c3'))
    cell_ca, cell_va, cell = shared.class_cell(helper, 'EListError', compiled, native)
    require(relocation_types(compiled).get(cell_ca) == relocation_types(native).get(cell_va) == 3,
            'EListError VMT self-pointer relocation differs')
    bind(cell_ca, cell_va, cell)

    short_ca, long_ca = sorted(mapped[1, 'classes.tfilestream.create'])
    short_va, long_va = sorted(idr['classes.tfilestream.create'])
    require((short_va, long_va) == (0x42817C, 0x4281C0), 'Different native TFileStream overloads')
    file_proof = read(ROOT / FILE_STREAM)
    short_witness, = [item for item in file_proof['bindings'].values()
                      if item['native'] == short_va and item.get('symbol') == 'Classes.TFileStream.Create']
    long_decl = helper.source_check.source_owner(source_dir, 'Classes.TFileStream.Create', text, compiled, long_ca, 297)
    require(long_decl['declaration'].splitlines()[0] ==
            'constructor TFileStream.Create(const FileName: string; Mode: Word; Rights: Cardinal);',
            'Different three-argument TFileStream ABI')
    require(any(p['offset'] == 0x21 and p['native_target'] == long_va for p in short_witness['patches']),
            'Prior file stream constructor call changed')
    bind(long_ca, long_va, dict(symbol='Classes.TFileStream.Create', declaration=long_decl['declaration'],
                               witness=FILE_STREAM, wrapper=short_va, call_operand_offset=0x21))

    rows, functions = [], []
    for name, va, ordinal, declaration in SCOPE:
        unit, method = name.split('.', 1)
        native_choices = sorted(idr[name.casefold()])
        choices = sorted(mapped[1, name.casefold()])
        require(len(choices) == len(native_choices) == 2 and native_choices[ordinal] == va,
                'Overload map/native cardinality changed: ' + name)
        ca = choices[ordinal]
        chunk, = index['ranges'][str(va)]['chunks']
        end = chunk['end']
        size = end - va
        upper = bounds[ca]['upper_bound']
        require(chunk['start'] == va and not any(va < at < end for at in native_entries),
                'Native interval contains another named entry')
        require(not any(other['start'] < end and va < other['end'] for key, owner in index['ranges'].items()
                        if key != str(va) for other in owner['chunks']), 'Native index owner overlaps overload')
        require(not any(lo < end and va < hi for lo, hi in occupied), 'Pascal/DCU interval overlaps overload')
        for owner in ledger:
            if any(lo < end and va < hi for lo, hi in owner['ranges']):
                require(owner['va'] == va and owner['ranges'] == [[va, end]] and report_rel in owner['proof_sources'],
                        'Ledger interval overlaps overload')
        if va == 0x424C54:
            source = list_error_source(helper, source_dir, text, compiled, ca, size)
        else:
            source = helper.source_check.source_owner(source_dir, name, text, compiled, ca, size)
        require(source['declaration'].splitlines()[0] == declaration, 'Wrong Pascal overload: ' + name)

        if va == short_va:
            require(ca == short_ca and 0 <= upper - ca - size <= 3, 'Unexpected MAP boundary for constructor')
            code, raw = v.image_bytes(compiled, ca, size), v.image_bytes(native, va, size)
            require(v.sha(raw) == short_witness['native_sha256'], 'Witnessed constructor bytes changed')
            # The exact runtime binding and CFG below also check the conditional allocation and cleanup edges.
            for body in (code, raw):
                require(body.startswith(bytes.fromhex('558bec535684d2740883c4f0'))
                        and body[0x27:0x2b] == bytes.fromhex('84db740f')
                        and body[0x30:] == bytes.fromhex('648f050000000083c40c8bc65e5b5dc20400'),
                        'File stream constructor envelope changed')
        else:
            code, _ = bounded_body(compiled, ca, upper, 'recovery')
            raw, _ = bounded_body(native, va, end, 'recovery')
        require(len(code) == len(raw) == size, 'Independent CFG extent differs: ' + name)
        for a, b, detail in shared.named_calls(helper, entries, mapped, idr, compiled, native, {name: (ca, code, va, raw)}):
            bind(a, b, detail)
        if va == short_va:
            runtimes = v.ctor.runtime_pairs(text, compiled, native, v.D)
            for symbol, offset in (('System.@ClassCreate', 0x0D), ('System.@AfterConstruction', 0x2C)):
                a, b = runtimes[symbol]
                require(all(at + offset + 4 + int.from_bytes(body[offset:offset+4], 'little', signed=True) == target
                            for at, body, target in ((ca, code, a), (va, raw, b))),
                        'Wrong allocation or cleanup call: ' + symbol)
                bind(a, b, dict(symbol=symbol, operand_offset=offset))

        patches = v.prove_body(code, ca, compiled, raw, va, native, pairs)
        instructions = [i.size for i in v.decode(code, ca)]
        source = dict(source, path=f'{helper.CARRIER}/{unit}.pas')
        graph = dict(entry=ca, end=ca+size, upper_bound=upper, instruction_sizes=instructions)
        native_graph = dict(entry=va, end=end, upper_bound=end, instruction_sizes=instructions)
        row = dict(symbol=name, name=method, map_symbol=name, va=va, compiled_va=ca, size=size,
                   source=source, native_chunks=[chunk], indexed_bytes=size, outside_index_bytes=0,
                   code=code.hex(), native=raw.hex(), compiled_sha256=v.sha(code), native_sha256=v.sha(raw),
                   graph=graph, native_graph=native_graph, patches=patches, instruction_sizes=instructions,
                   compiled_finally_handlers=[], profile='constructor' if va == short_va else 'ordinary',
                   status='full_pascal_exact')
        link = v.proof(row)
        require(v.replay_link(code, ca, compiled, va, link) == raw, 'Exact Pascal replay differs: ' + name)
        rows.append(row)
        # Overloaded names are ambiguous in the mixed linker's unique-name table.
        # Replay uses the pinned compiled VA, whose signature is verified above.
        functions.append(dict(unit=unit, name=method, va=va, size=size, indexed_bytes=size, link_proof=link,
                              instructions=len(instructions), baseline_sha256=row['native_sha256'],
                              file_offset=native.get_offset_from_rva(va - manifest['image_base'])))

    used = {patch['compiled_target'] for row in rows for patch in row['patches']
            if patch['evidence'] == 'pinned_symbol_binding'}
    total = sum(row['size'] for row in rows)
    report = dict(module=MODULE, functions=rows, bindings={at: evidence[at] for at in sorted(used)},
                  pins={key: val for key, val in pins.items() if key != 'manifest_sha256'},
                  sources={q['path']: q['sha256'] for q in layer['sources']},
                  accepted_count=len(rows), full_native_bytes=total, indexed_bytes=total, outside_index_bytes=0,
                  source_edit_completed=False, runtime_tested=False)
    layer.update(module=MODULE, claim='Delphi file and list overloads.', functions=functions)
    tracked = (Path(__file__), SHARED / 'verify.py', ROOT / FILE_CORE, ROOT / FILE_STREAM,
               v.D / 'reference/library_matches.json', *(v.D / 'recovered' / q['path'] for q in layer['sources']))
    hashes = {'decomp/' + name: digest for name, digest in helper.inventory().items()}
    hashes.update({p.relative_to(ROOT).as_posix(): helper.digest(p) for p in tracked})
    existing = [item for item in layers if item.get('module') == MODULE]
    if install:
        require(not existing and not report_path.exists() and not pin_path.exists(), 'Already installed')
        manifest['pascal_layers'].append(layer)
        (v.D / 'recovered/project.json').write_bytes(v.ENC(manifest))
        report_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
    else:
        require(existing == [layer] and report_path.read_bytes() == v.ENC(report), 'Fresh proof differs')
        require(read(pin_path) == hashes, 'Frozen proof inputs differ')
    print(f'{len(rows)} Delphi overloads / {total} exact native bytes')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--work', type=Path, help='New directory for the produced DLL and MAP')
    args = parser.parse_args()
    if args.work:
        verify(args.work.resolve(), args.install)
    else:
        with tempfile.TemporaryDirectory(prefix='d7over-') as temp:
            verify(Path(temp) / 'p', args.install)


if __name__ == '__main__':
    main()
