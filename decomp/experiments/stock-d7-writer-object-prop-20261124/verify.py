"""Fresh stock Classes.WriteObjectProp proof with its TWriter caller and static link."""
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

from address_link import decode, image_bytes, prove_body, replay_link, sha
from capstone.x86_const import X86_OP_IMM
import d7_frames_bounds as frames
from recovery_carriers import EXCLUDED, compile_workspace
import recovery_osw_bindings as osw
import recovery_scan_engine as engine
from recovery_scan_inputs import IDR, INDEX, names_and_bounds, read


BASE = D / 'experiments/stock-d7-paired-abi-20261124/verify.py'
HISTORICAL = D / 'reference/native_ranges.json'
STOCK = D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
PARENT = 'classes.twriter.writeproperty'
PARENT_NATIVE = 0x42D3EC
FINALLY = 0x404D1C
PUSH_OFFSET = 285


def base_verifier():
    spec = spec_from_file_location('_writer_abi_common', BASE)
    base = module_from_spec(spec)
    spec.loader.exec_module(base)
    # Use the shared interval checker for this experiment's local layer and report.
    base.HERE = HERE
    return base


def parent_link(image, parent, chunks, child):
    prologue = image_bytes(image, parent, 15)
    assert prologue == bytes.fromhex('558bec83c4ec894df88955f08945fc')
    decoded = [i for lo, hi in chunks
               for i in decode(image_bytes(image, lo, hi-lo), lo)]
    pos, = (j for j, i in enumerate(decoded)
            if i.mnemonic == 'call' and i.operands[0].type == X86_OP_IMM and i.operands[0].imm == child)
    push, call, pop = decoded[pos-1:pos+2]
    assert push.address == parent + PUSH_OFFSET and push.bytes == b'\x55'
    assert push.address + push.size == call.address
    assert call.address + call.size == pop.address and pop.bytes == b'\x59'
    return dict(parent=parent, call=call.address, offset=call.address-parent, frame_bytes=20,
                parameter_spills={'self':-4, 'propinfo':-8, 'instance':-16},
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

    with TemporaryDirectory(prefix='wp-', dir=ROOT / '.local') as scratch:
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
        assert cranges[-1][1] == parent_upper
        native_caller = parent_link(native, PARENT_NATIVE, nranges, va)
        compiled_caller = parent_link(compiled, pc, cranges, ca)
        assert native_caller['offset'] == compiled_caller['offset']
        _, line = max((at, n) for at, n in refs if pc <= at <= compiled_caller['call'])
        assert source_lines[line-1].strip() == 'WriteObjectProp;'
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
        known.update(osw.installed_symbol_bindings(entries, compiled, native, manifest)[0])
        known.update(engine.unique_bindings(entries, names))
        known[fin] = FINALLY
        data = sorted({e['address'] for e in entries if e['segment'] == 2})
        wanted = {data[bisect_right(data, f.target)-1] for f in fields if data and f.target>=data[0]}
        constants, witnesses = osw.data_window_spans(compiled, entries, native, sorted(wanted))
        patches = prove_body(code, ca, compiled, raw, va, native, known, spans=constants,
                             finally_handlers=(FINALLY,))
        link = dict(schema=1, compiled_va=ca, native_va=va, size=size, compiled_sha256=sha(code),
                    native_sha256=sha(raw), instruction_sizes=[i.size for i in instructions],
                    patches=patches, compiled_finally_handlers=[fin])
        assert replay_link(code, ca, compiled, va, link) == raw
        label = mapped[symbol][ca]

    chunks = index['ranges'][str(va)]['chunks']
    indexed = sum(c['end']-c['start'] for c in chunks)
    record = dict(va=va, size=size, unit='classes', name='WriteObjectProp', map_symbol=label,
                  indexed_bytes=indexed, baseline_sha256=link['native_sha256'], link_proof=link,
                  instructions=len(link['instruction_sizes']),
                  file_offset=native.get_offset_from_rva(va-manifest['image_base']))
    layer = dict(settings, module=HERE.name+'-writer', origin='recovered_pascal', functions=[record],
                 claim='Stock Classes nested WriteObjectProp with paired caller ABI and finally proof.')
    proof = dict(link, va=va, symbol=label, source=dict(own, path=source_path),
                 code=code.hex(), native=raw.hex(), native_chunks=chunks, indexed_bytes=indexed,
                 outside_index_bytes=size-indexed, status='full_pascal_exact',
                 compiled_graph=compiled_cfg, native_graph=native_cfg, data_witnesses=witnesses,
                 call_site=dict(compiled=compiled_caller, native=native_caller, static_link_accesses=accesses,
                                caller_source=parent['declaration'], map_line=line))
    document = dict(module=HERE.name, functions=[proof], accepted_count=1, full_native_bytes=size,
                    indexed_bytes=indexed, outside_index_bytes=size-indexed,
                    pins=dict(index_sha256=sha(HISTORICAL.read_bytes()), binary_sha256=sha(native.__data__)),
                    source_edit_tested=False, runtime_tested=False)
    files = {Path(__file__), cases, root_inputs, BASE, HISTORICAL, INDEX, STOCK,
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
