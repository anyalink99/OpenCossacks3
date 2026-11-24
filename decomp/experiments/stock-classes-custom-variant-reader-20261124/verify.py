"""Fresh stock Classes.ReadCustomVariant proof with its TReader caller and static link."""
import argparse
from bisect import bisect_right
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
D = HERE.parents[1]
ROOT = D.parent
P = D / 'recovered'
sys.path[:0] = [str(ROOT / 'tools'), str(D / 'toolchain/c3')]

from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, resource_string_identity, sha
from uuid import UUID
from capstone.x86_const import X86_OP_IMM
import d7_frames_bounds as frames
from recovery_carriers import EXCLUDED, compile_workspace
import recovery_osw_bindings as osw
import recovery_scan_engine as engine
from recovery_scan_inputs import IDR, INDEX, names_and_bounds, read


BASE = D / 'experiments/stock-d7-paired-abi-20261124/verify.py'
HISTORICAL = D / 'reference/native_ranges.json'
STOCK = D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
PARENT = 'classes.treader.readvariant'
PARENT_NATIVE = 0x42B628
FINALLY = 0x404D1C
CALL_OFFSET = 0x198


OVERLOADS = D / 'experiments/stock-rtl-variant-bindings-20261124/verify.py'
LOOKUP = D / 'experiments/stock-variant-name-lookup-20261124/proof.json'
SUPPORTS = D / 'experiments/classes-rtti-and-component-reader-helpers-20261120/proof.json'
BUFFER = D / 'experiments/fast-classes-115/proof.json'
RTLCONSTS = D / 'reference/delphi7/Source/Rtl/Common/RTLConsts.pas'


def reader_bindings(compiled, native, entries, mapped, starts, fin, ca, va, size, ledger):
    spec = spec_from_file_location('_reader_overloads', OVERLOADS)
    donor = module_from_spec(spec)
    spec.loader.exec_module(donor)
    accepted = {r['va']:r for r in ledger['functions']}
    bindings, evidence = {}, {}
    for symbol, path, target in [('variants.findcustomvarianttype', LOOKUP, 0x42087C),
                                 ('sysutils.supports', SUPPORTS, 0x412B4C),
                                 ('classes.treader.readbuffer', BUFFER, 0x429520)]:
        assert path.relative_to(ROOT).as_posix() in accepted[target]['proof_sources']
        a, rec = donor.bind_donor(compiled, native, accepted, path, target, mapped[symbol], starts, fin)
        bindings[a] = target
        evidence[symbol] = rec
    buffer = evidence['classes.treader.readbuffer']['compiled']
    _, fields, _ = frames.bounded(compiled, buffer, starts[bisect_right(starts, buffer)], (fin,))
    buffer_row, = (r for r in read(BUFFER)['functions'] if r['va'] == 0x429520)
    patch, = (p for p in buffer_row['patches'] if p['offset'] == 29 and p['kind'] == 'image_memory')
    field, = (f for f in fields if f.offset == patch['offset'] and f.kind == patch['kind'])
    assert patch['native_target'] == 0x8FCB18
    assert "SReadError = 'Stream read error';" in RTLCONSTS.read_text(encoding='latin1')
    for pe, address in [(compiled, field.target), (native, patch['native_target'])]:
        assert relocation_types(pe).get(address) == 3
        desc = int.from_bytes(image_bytes(pe, address, 4), 'little')
        module, strings = resource_string_identity(pe, desc)
        assert strings == {0:'Stream read error'}
    bindings[field.target] = patch['native_target']
    evidence['read_error'] = dict(compiled=field.target, native=patch['native_target'], donor_offset=field.offset)
    stock = STOCK.read_text(encoding='latin1')
    guid = 'D60BA026-5E42-4C2A-BB01-3F1C8F30A28E'
    assert ("IVarStreamable = interface\n    ['{"+guid+"}']") in stock
    guid_addresses = []
    for pe, start in [(compiled, ca), (native, va)]:
        aligned = (start + size + 3) & ~3
        assert image_bytes(pe, aligned, 16) == UUID(guid).bytes_le
        assert not any(aligned <= at < aligned+16 for at in relocation_types(pe))
        guid_addresses.append(aligned)
    bindings[guid_addresses[0]] = guid_addresses[1]
    evidence['streamable_iid'] = dict(compiled=guid_addresses[0], native=guid_addresses[1], guid=guid)
    return bindings, evidence


def base_verifier():
    spec = spec_from_file_location('_reader_abi_common', BASE)
    base = module_from_spec(spec)
    spec.loader.exec_module(base)
    # Use the shared interval checker for this experiment's local layer and report.
    base.HERE = HERE
    return base


def parent_link(image, parent, chunks, child):
    assert image_bytes(image, parent, 18) == bytes.fromhex('558bec33c951515151515151538bda8945fc')
    decoded = [i for lo, hi in chunks for i in decode(image_bytes(image,lo,hi-lo),lo)]
    pos, = (j for j, i in enumerate(decoded) if i.mnemonic == 'call' and
            i.operands[0].type == X86_OP_IMM and i.operands[0].imm == child)
    push, out_slot, call, cleanup = decoded[pos-2:pos+2]
    assert call.address == parent+CALL_OFFSET
    assert push.bytes == b'\x55' and out_slot.bytes == bytes.fromhex('8d45e4') and cleanup.bytes == b'\x59'
    assert push.address+1 == out_slot.address and out_slot.address+3 == call.address
    assert cleanup.address == call.address+5
    return dict(parent=parent, call=call.address, offset=CALL_OFFSET, parent_self_slot=-4,
                variant_result_register='EAX', variant_result_frame_offset=-28,
                static_link='EBP', argument_bytes=4, caller_cleanup='pop ecx')


def main():
    if sys.flags.optimize:
        raise RuntimeError('Proofs require Python assertions')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    cases, root_inputs = HERE / 'cases.json', HERE / 'root-inputs.json'
    for rel, expected in read(root_inputs).items():
        path = (ROOT/rel).resolve()
        assert path == IDR or path.is_relative_to(ROOT / 'tools')
        assert sha(path.read_bytes()) == expected, rel
    row, = read(cases)['targets']
    va, size, symbol = row['va'], row['size'], row['symbol']
    base = base_verifier()
    manifest_path = P / 'project.json'
    manifest, ledger = read(manifest_path), read(ROOT / 'recovery/accepted.json')
    index = read(HISTORICAL)
    names, _, spans, native_starts = names_and_bounds()
    assert names[symbol] == {va} and names[PARENT] == {PARENT_NATIVE}
    native_upper = base.verified_targets([row], manifest, ledger, index, spans, native_starts, not args.install)[va]
    native = engine.load_image()
    seed, = (layer for layer in manifest['pascal_layers'] if layer.get('module') == row['seed'])
    settings = {k:v for k,v in seed.items() if k not in EXCLUDED}
    source_path, source = base.source_input(settings, 'classes', STOCK)
    source_lines = (P/source_path).read_text(encoding='latin1').splitlines()

    with TemporaryDirectory(prefix='cr-', dir=ROOT / '.local') as scratch:
        compiled, mp = compile_workspace(Path(scratch)/'p', settings)
        text = mp.read_text(encoding='latin1')
        entries = engine.map_entries(text, compiled)
        mapped = base.entry_map(entries)
        refs = engine.line_tables(text, compiled)['classes']
        compiled_starts = sorted({a for r in mapped.values() for a in r})
        ca, = mapped[symbol]
        pc, = mapped[PARENT]
        compiled_upper = compiled_starts[bisect_right(compiled_starts, ca)]
        parent_upper = compiled_starts[bisect_right(compiled_starts, pc)]
        fin, = mapped['system.@handlefinally']
        assert names['system.@handlefinally'] == {FINALLY}
        pchunks = index['ranges'][str(PARENT_NATIVE)]['chunks']
        assert pchunks[0]['start'] == PARENT_NATIVE
        nranges = [(c['start'], c['end']) for c in pchunks]
        cranges = [(pc+lo-PARENT_NATIVE, pc+hi-PARENT_NATIVE) for lo, hi in nranges]
        assert cranges[-1][1] <= parent_upper
        native_caller = parent_link(native, PARENT_NATIVE, nranges, va)
        compiled_caller = parent_link(compiled, pc, cranges, ca)
        assert native_caller['offset'] == compiled_caller['offset']
        _, line = max((at, n) for at, n in refs if pc <= at <= compiled_caller['call'])
        assert source_lines[line-1].strip() == 'vaBinary:            Result := ReadCustomVariant;'
        parent = engine.declarations.source_owner(source, refs, PARENT, pc, parent_upper-pc)
        own = engine.declarations.source_owner(source, refs, symbol, ca, size)
        assert own['parent'] == parent['declaration']
        code, fields, compiled_cfg = frames.bounded(compiled, ca, compiled_upper, (fin,))
        raw, _, native_cfg = frames.bounded(native, va, native_upper, (FINALLY,))
        assert len(code) == len(raw) == size
        instructions = decode(code, ca)
        accesses = base.static_links(instructions, ca)
        assert accesses == base.static_links(decode(raw, va), va)
        known = osw.renamed_name_bindings(entries, names)
        known.update(osw.class_header_bindings(compiled, native)[0])
        known.update(engine.unique_bindings(entries, names))
        known[fin] = FINALLY
        donors, witnesses = reader_bindings(compiled, native, entries, mapped, compiled_starts, fin,
                                            ca, va, size, ledger)
        for address, target in donors.items():
            assert known.setdefault(address, target) == target
        patches = prove_body(code, ca, compiled, raw, va, native, known,
                             finally_handlers=(FINALLY,))
        link = dict(schema=1, compiled_va=ca, native_va=va, size=size, compiled_sha256=sha(code),
                    native_sha256=sha(raw), instruction_sizes=[i.size for i in instructions],
                    patches=patches, compiled_finally_handlers=[fin])
        assert replay_link(code, ca, compiled, va, link) == raw
        label = mapped[symbol][ca]

    chunks = index['ranges'][str(va)]['chunks']
    indexed = sum(c['end']-c['start'] for c in chunks)
    record = dict(va=va, size=size, unit='classes', name='ReadCustomVariant', map_symbol=label,
                  indexed_bytes=indexed, baseline_sha256=link['native_sha256'], link_proof=link,
                  instructions=len(link['instruction_sizes']),
                  file_offset=native.get_offset_from_rva(va-manifest['image_base']))
    layer = dict(settings, module=HERE.name+'-reader', origin='recovered_pascal', functions=[record],
                 claim='Stock Classes nested ReadCustomVariant with paired caller ABI and finally proof.')
    proof = dict(link, va=va, symbol=label, source=dict(own, path=source_path),
                 code=code.hex(), native=raw.hex(), native_chunks=chunks, indexed_bytes=indexed,
                 outside_index_bytes=size-indexed, status='full_pascal_exact',
                 compiled_graph=compiled_cfg, native_graph=native_cfg, operand_witnesses=witnesses,
                 call_site=dict(compiled=compiled_caller, native=native_caller, static_link_accesses=accesses,
                                caller_source=parent['declaration'], map_line=line))
    document = dict(module=HERE.name, functions=[proof], accepted_count=1, full_native_bytes=size,
                    indexed_bytes=indexed, outside_index_bytes=size-indexed,
                    pins=dict(index_sha256=sha(HISTORICAL.read_bytes()), binary_sha256=sha(native.__data__)),
                    source_edit_tested=False, runtime_tested=False)
    files = {Path(__file__), cases, root_inputs, BASE, OVERLOADS, LOOKUP, SUPPORTS, BUFFER, RTLCONSTS, HISTORICAL, INDEX, STOCK,
             engine.MODULE, osw.METADATA, Path(frames.__file__)}
    files.update(P / s['path'] for s in settings['sources'])
    files.update(D / 'toolchain/c3' / f'{name}.py' for name in ('address_link', 'graph_link', 'library_batch'))
    files.add(D / 'experiments/save-replay-38/carrier_compile.py')
    pins = {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in files}
    current = [l for l in manifest['pascal_layers'] if l.get('module') == layer['module']]
    proof_path, pin_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    if args.install:
        assert not current
        manifest['pascal_layers'].append(layer)
        proof_path.write_bytes(base.encoded(document))
        pin_path.write_bytes(base.encoded(pins))
        manifest_path.write_bytes(base.encoded(manifest))
    else:
        assert current == [layer]
        assert proof_path.read_bytes() == base.encoded(document)
        assert pins == read(pin_path)
    print(f'{va:08X} {size} bytes, {indexed} indexed: {label}')


if __name__ == '__main__':
    main()
