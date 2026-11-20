"""Compile and replay five original Delphi Contnrs and SyncObjs constructors."""

import argparse
import importlib.util
from pathlib import Path
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
SHARED = EXP / 'delphi-file-dialog-20261120'
RECOVERED = ROOT / 'decomp/recovered'
STOCK = 'pascal-stock-support-20261120'
CARRIER = 'pascal-rtl-constructors-20261120'
ENTRY = 'RTLConstructors.dpr'
EVENT = 'SyncObjs.TEvent.Create'
OBJECTS = 'Contnrs.TObjectList.Create'
SCOPE = (
    (OBJECTS, 0x43A5F8, 'constructor TObjectList.Create;'),
    (OBJECTS, 0x43A634, 'constructor TObjectList.Create(AOwnsObjects: Boolean);'),
    ('Contnrs.TOrderedList.Create', 0x43A8D4, 'constructor TOrderedList.Create;'),
    (EVENT, 0x43C584, 'constructor TEvent.Create(EventAttributes: PSecurityAttributes; ManualReset,'),
    ('SyncObjs.TSimpleEvent.Create', 0x43C63C, 'constructor TSimpleEvent.Create;'),
)


def event_graph(helper, image, start, upper, runtime):
    """TEvent spills EBP without allocating a local word, then returns with RET 12."""
    from address_link import address_fields, closed_cfg
    from capstone.x86_const import X86_OP_MEM, X86_REG_FS

    v, require = helper.v, helper.require
    code = v.image_bytes(image, start, upper - start)
    require(len(code) == 88 and code.startswith(bytes.fromhex('558bec53565784d2740883c4f0e8')),
            'TEvent allocation prologue differs')
    require(code[0x3A:0x41] == bytes.fromhex('8bc784db740fe8')
            and code[0x45:] == bytes.fromhex('648f050000000083c40c8bc75f5e5b5dc20c00'),
            'TEvent constructor epilogue differs')
    instructions = v.decode(code, start)
    offsets = {ins.address-start: ins for ins in instructions}
    require(offsets[0x0D].operands[0].imm == runtime[0] and offsets[0x40].operands[0].imm == runtime[1],
            'TEvent constructor runtime targets differ')
    fs = {ins.address-start for ins in instructions for op in ins.operands
          if op.type == X86_OP_MEM and op.mem.segment == X86_REG_FS}
    require(fs == {0x45}, 'TEvent uses an unexpected FS slot')
    closed_cfg(instructions, start, address_fields(instructions, start, image))
    return code, dict(entry=start, end=upper, upper_bound=upper,
                      classcreate=runtime[0], afterconstruction=runtime[1], fs_unlink=start+0x45)


def verify(home, install):
    spec = importlib.util.spec_from_file_location('_rtl_constructor_shared', SHARED / 'verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    h = shared.load(shared.RTL, '_rtl_constructor_maps')
    v, require, read = h.v, h.require, h.read
    from address_link import relocation_types

    native, index, manifest, pins = v.s.base.p.inputs()
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    seed = next(layer for layer in layers if layer.get('source_directory') == STOCK)
    layer = {key: value for key, value in seed.items() if key not in ('functions', 'module', 'claim', 'skipped')}
    entry = f'{CARRIER}/{ENTRY}'
    layer.update(source_directory=CARRIER, entry_point=ENTRY, output_image=Path(ENTRY).stem + '.dll',
                 unit_directories=[STOCK],
                 sources=[item for item in seed['sources'] if item['path'] != f'{STOCK}/{seed["entry_point"]}']
                 + [dict(path=entry, sha256=h.digest(RECOVERED / entry))])
    compiled, text = shared.compile_owned(h, home, layer)
    entries = v.s.base.b.b.b.map_entries(text, compiled)
    mapped, idr = h.symbols(entries)
    extra_maps = (EXP / 'fast-vcl-129/native-identities.map', EXP / 'network-sockets-20261115/native-identities.map')
    for path in (*h.IDR, *extra_maps):
        for name, va in shared.IDR_LINE.findall(path.read_text()):
            idr[name.casefold()].add(int(va, 16))
    bounds = {at: row for unit in ('Contnrs', 'SyncObjs')
              for at, row in v.code_symbols(text, compiled, unit, allow_methods=True).items()}
    native_entries = {at for values in idr.values() for at in values}
    runtime = v.ctor.runtime_pairs(text, compiled, native, v.D)
    c_runtime, n_runtime = tuple(zip(*(runtime[n] for n in ('System.@ClassCreate', 'System.@AfterConstruction'))))
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    occupied = [(f['va'], f['va'] + f['size']) for layer in layers if layer.get('module') != HERE.name
                for f in layer['functions']]
    report_path = HERE / 'proof.json'
    pin_path = HERE / 'inputs-sha256.json'
    report_rel = report_path.relative_to(ROOT).as_posix()
    bodies, evidence = {}, {}
    rows = []
    for name, va, declaration in SCOPE:
        choices = sorted(mapped[1, name.casefold()])
        original = sorted(idr[name.casefold()])
        require(len(choices) == len(original) == (2 if name == OBJECTS else 1), 'Unexpected constructor overload count')
        ca = choices[original.index(va)]
        size_bounds, = index['ranges'][str(va)]['chunks']
        size = size_bounds['end'] - va
        end = va + size
        native_top = min(at for at in native_entries if at > va)
        compiled_top = bounds[ca]['upper_bound']
        require(size_bounds['start'] == va and 0 <= native_top-end <= 3 and 0 <= compiled_top-ca-size <= 3,
                'Unexpected gap between constructor and the next owner')
        require(not any(c['start'] < end and va < c['end'] for key, owner in index['ranges'].items()
                        if key != str(va) for c in owner['chunks']), 'Constructor overlaps a different native owner')
        require(not any(lo < end and va < hi for lo, hi in occupied), 'Constructor overlaps previous Pascal/DCU')
        for owner in ledger:
            if any(lo < end and va < hi for lo, hi in owner['ranges']):
                require(owner['va'] == va and owner['ranges'] == [[va, end]] and report_rel in owner['proof_sources'],
                        'Constructor overlaps accepted ledger')
        if name == EVENT:
            code, cg = event_graph(h, compiled, ca, compiled_top, c_runtime)
            raw, ng = event_graph(h, native, va, native_top, n_runtime)
        else:
            code, cg = v.ctor.constructor_body(compiled, ca, compiled_top, c_runtime)
            raw, ng = v.ctor.constructor_body(native, va, native_top, n_runtime)
        require(len(code) == len(raw) == size, 'Constructor CFG length differs: ' + name)
        unit = name.partition('.')[0]
        source = h.source_check.source_owner(home / STOCK, name, text, compiled, ca, size)
        require(source['declaration'].splitlines()[0] == declaration, 'Different Pascal constructor declaration')
        rows.append((name, ca, va, code, raw, cg, ng, size_bounds, dict(source, path=f'{STOCK}/{unit}.pas')))
        bodies[f'{name}@{va:08X}'] = ca, code, va, raw

    pairs = {}

    def bind(a, b, detail):
        require(pairs.setdefault(a, b) == b, 'Conflicting constructor operand')
        evidence[a] = dict(detail, compiled=a, native=b)

    for a, b, item in shared.named_calls(h, entries, mapped, idr, compiled, native, bodies):
        bind(a, b, item)
    for symbol, (a, b) in runtime.items():
        bind(a, b, dict(symbol=symbol))
    a, b, class_cell = shared.class_cell(h, 'TList', compiled, native)
    require(relocation_types(compiled).get(a) == relocation_types(native).get(b) == 3,
            'Missing TList VMT cell relocation')
    bind(a, b, class_cell)

    functions, proofs = [], []
    for name, ca, va, code, raw, cg, ng, chunk, source in rows:
        unit, method = name.split('.', 1)
        size = len(code)
        patches = v.prove_body(code, ca, compiled, raw, va, native, pairs)
        ins = [i.size for i in v.decode(code, ca)]
        proof = dict(va=va, compiled_va=ca, symbol=name, name=method, map_symbol=name, profile='constructor',
                     source=source, size=size, native_chunks=[chunk], indexed_bytes=size, outside_index_bytes=0,
                     compiled_sha256=v.sha(code), native_sha256=v.sha(raw), code=code.hex(), native=raw.hex(),
                     graph=cg, native_graph=ng, instruction_sizes=ins, compiled_finally_handlers=[],
                     patches=patches, status='full_pascal_exact')
        link = v.proof(proof)
        require(v.replay_link(code, ca, compiled, va, link) == raw, 'Exact Delphi constructor replay differs')
        install_row = dict(unit=unit, name=method, va=va, size=size, indexed_bytes=size, instructions=len(ins),
                           baseline_sha256=proof['native_sha256'], link_proof=link,
                           file_offset=native.get_offset_from_rva(va-manifest['image_base']))
        if name != OBJECTS:
            install_row['map_symbol'] = name
        functions.append(install_row)
        proofs.append(proof)

    total = sum(row['size'] for row in proofs)
    used = {p['compiled_target'] for row in proofs for p in row['patches'] if p['evidence'] == 'pinned_symbol_binding'}
    report = dict(module=HERE.name, functions=proofs, accepted_count=len(proofs), full_native_bytes=total,
                  indexed_bytes=total, outside_index_bytes=0, bindings={a: evidence[a] for a in sorted(used)},
                  pins={key: value for key, value in pins.items() if key != 'manifest_sha256'},
                  sources={row['path']: row['sha256'] for row in layer['sources']},
                  source_edit_completed=False, runtime_tested=False)
    layer.update(module=HERE.name, claim='Original Delphi container ownership and Win32 event constructors.',
                 functions=functions)
    tracked = (Path(__file__), SHARED / 'verify.py', *extra_maps, v.D / 'reference/library_matches.json',
               *(RECOVERED / r['path'] for r in layer['sources']))
    hashes = {'decomp/' + path: digest for path, digest in h.inventory().items()}
    hashes.update({path.relative_to(ROOT).as_posix(): h.digest(path) for path in tracked})
    existing = [item for item in layers if item.get('module') == HERE.name]
    if install:
        require(not existing and not report_path.exists() and not pin_path.exists(), 'Constructors already installed')
        manifest['pascal_layers'].append(layer)
        (RECOVERED / 'project.json').write_bytes(v.ENC(manifest))
        report_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
    else:
        require(existing == [layer] and report_path.read_bytes() == v.ENC(report), 'Fresh proof differs')
        require(read(pin_path) == hashes, 'Constructor proof inputs changed')
    print(f'{len(proofs)} RTL constructors / {total} exact bytes')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--work', type=Path, help='New directory for the DLL and MAP')
    args = parser.parse_args()
    if args.work:
        verify(args.work.resolve(), args.install)
    else:
        with tempfile.TemporaryDirectory(prefix='d7rtlctor-') as folder:
            verify(Path(folder) / 'p', args.install)


if __name__ == '__main__':
    main()
