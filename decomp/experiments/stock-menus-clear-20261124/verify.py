"""Fresh off-index stock TMenuItem.Clear proof and its caller ownership witnesses."""
import argparse
from bisect import bisect_right
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import re
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
D, ROOT = HERE.parents[1], HERE.parents[2]
P = D / 'recovered'
sys.path[:0] = [str(ROOT / 'tools'), str(D / 'toolchain/c3')]

from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, sha
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_EAX, X86_REG_ESI
import d7_frames_bounds as frames
from recovery_carriers import EXCLUDED, compile_workspace
from recovery_scan_engine import declarations, line_tables, load_image, map_entries, unique_bindings
from recovery_scan_inputs import IDR, INDEX, Intervals, names_and_bounds, read

BASE = D / 'experiments/stock-d7-paired-abi-20261124/verify.py'
BRANCHES = D / 'experiments/win32-geometry-and-query-20261118/verify.py'
META = D / 'reference/delphi_metadata.json'
FORM = P / 'source-editor-resources/forms/TFRMDEBUG.dfm'
STOCK = D / 'reference/delphi7/Source/Vcl/Menus.pas'
HISTORICAL = D / 'reference/native_ranges.json'
VA, SIZE = 0x483DAC, 42
SYMBOL = 'menus.tmenuitem.clear'
FINALLY = 0x404D1C


def load(name, path):
    spec = spec_from_file_location(name, path)
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def ownership(native, names, starts, spans, manifest, ledger):
    end = VA + SIZE
    assert names[SYMBOL] == {VA}
    assert str(VA) not in read(HISTORICAL)['ranges']
    row, = (r for r in read(INDEX)['rows'] if r['va'] == VA)
    assert row['candidate_ranges'] == [[VA, end]]
    assert not any(a < end and VA < b and owner != VA for a, b, owner in spans)
    report = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    used = Intervals([tuple(q) for r in ledger['functions'] if report not in r['proof_sources'] for q in r['ranges']]
                     + [(f['va'], f['va'] + f['size']) for l in [manifest['pascal'], *manifest['pascal_layers']]
                        if l.get('module') != HERE.name for f in l['functions']])
    assert not used.overlaps(VA, end)
    owner = load('_menu_owner_branches', BRANCHES)
    potential = owner.possible_incoming(native, [(VA, end)])[VA]
    embedded = (0x483D77, 0x483DB6)
    previous = 0x483D70
    assert previous in names['menus.updateitem'] and starts[bisect_right(starts, previous)] == 0x483D98
    prior, *_ = frames.bounded(native, previous, 0x483D98, (FINALLY,))
    instruction, = (i for i in decode(prior, previous)
                    if i.address < embedded[0] < i.address + i.size)
    assert instruction.bytes == bytes.fromhex('b8703d4800')
    assert relocation_types(native).get(embedded[0]) == 3 and embedded in potential
    direct = [p for p in potential if p != embedded]
    assert direct == [(0x8CF4CF, VA), (0x8CF646, VA)]
    relocs = relocation_types(native)
    assert not any(VA <= int.from_bytes(image_bytes(native, at, 4), 'little') < end
                   for at, kind in relocs.items() if kind == 3)
    caller_name = 'debug.tfrmdebug.popupmenupopup'
    assert names[caller_name] == {0x8CF4A8}
    parent = 0x8CF4A8
    upper = starts[bisect_right(starts, parent)]
    cls, = (r for r in read(META)['classes'] if r['name'].casefold() == 'tfrmdebug')
    expected = ['MenuItemStateMachinePopUpMenu', 'MenuItemDebugKeys']
    fields = {r['offset']: r for r in cls['fields']}
    form = FORM.read_text(encoding='latin1')
    witnesses = []
    for (call, target), field in zip(direct, expected, strict=True):
        assert parent <= call < upper
        receiver, invoke = decode(image_bytes(native, call-6, 11), call-6)
        dst, src = receiver.operands
        assert receiver.mnemonic == 'mov' and dst.type == X86_OP_REG and dst.reg == X86_REG_EAX
        assert src.type == X86_OP_MEM and src.mem.base == X86_REG_ESI and src.size == 4
        assert fields[src.mem.disp]['name'] == field
        assert re.search(r'(?m)^\s*object ' + field + r': TMenuItem\s*$', form)
        assert invoke.address == call and invoke.mnemonic == 'call'
        assert invoke.operands[0].type == X86_OP_IMM and invoke.operands[0].imm == target
        witnesses.append(dict(site=call, target=target, caller=parent, field=field,
                              offset=src.mem.disp, receiver='TMenuItem'))
    return starts[bisect_right(starts, VA)], witnesses


def main():
    if sys.flags.optimize:
        raise RuntimeError('Proofs require assertions')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    cases, root_pins = HERE / 'cases.json', HERE / 'root-inputs.json'
    for key, digest in read(root_pins).items():
        path = (ROOT / key).resolve()
        assert path == IDR or path.is_relative_to(ROOT / 'tools')
        assert sha(path.read_bytes()) == digest, key
    row, = read(cases)['targets']
    assert row == dict(va=VA, size=SIZE)
    base = load('_menu_clear_proof_common', BASE)
    manifest_path = P / 'project.json'
    manifest = read(manifest_path)
    ledger = read(ROOT / 'recovery/accepted.json')
    names, _, spans, starts = names_and_bounds()
    native = load_image()
    top, incoming = ownership(native, names, starts, spans, manifest, ledger)
    seed, = (l for l in manifest['pascal_layers'] if l.get('module') == 'fast-vcl-129')
    settings = {k: v for k, v in seed.items() if k not in EXCLUDED}
    probe = P / 'pascal-stock-menus-clear/MenuClearProbe.dpr'
    rel = probe.relative_to(P).as_posix()
    sources = [r for r in seed['sources'] if Path(r['path']).suffix.lower() != '.dpr']
    source, = (P / r['path'] for r in sources if Path(r['path']).name == 'Menus.pas')
    assert source.read_bytes() == STOCK.read_bytes()
    settings.update(source_directory=probe.parent.name, entry_point=probe.name,
                    output_image=probe.with_suffix('.dll').name,
                    unit_directories=list(dict.fromkeys([seed['source_directory'], *seed.get('unit_directories', [])])),
                    sources=[*sources, dict(path=rel, sha256=sha(probe.read_bytes()))])
    with TemporaryDirectory(prefix='mc-', dir=ROOT / '.local') as temp:
        compiled, mp = compile_workspace(Path(temp) / 'p', settings)
        text = mp.read_text(encoding='latin1')
        entries = map_entries(text, compiled)
        symbols = base.entry_map(entries)
        ca, = symbols[SYMBOL]
        fin, = symbols['system.@handlefinally']
        ordered = sorted({a for s in symbols.values() for a in s})
        ct = ordered[bisect_right(ordered, ca)]
        code, _, cg = frames.bounded(compiled, ca, ct, (fin,))
        raw, _, ng = frames.bounded(native, VA, top, (FINALLY,))
        assert len(code) == len(raw) == SIZE
        decl = declarations.source_owner(declarations.source_index(source),
                                         line_tables(text, compiled)['menus'], SYMBOL, ca, SIZE)
        assert decl['declaration'] == 'procedure TMenuItem.Clear;' and decl['parent'] is None
        bindings = unique_bindings(entries, names)
        patches = prove_body(code, ca, compiled, raw, VA, native, bindings)
        link = dict(schema=1, compiled_va=ca, native_va=VA, size=SIZE,
                    compiled_sha256=sha(code), native_sha256=sha(raw), patches=patches,
                    compiled_finally_handlers=[], instruction_sizes=[i.size for i in decode(code, ca)])
        assert replay_link(code, ca, compiled, VA, link) == raw
    symbol = 'Menus.TMenuItem.Clear'
    entry = dict(va=VA, size=SIZE, name='TMenuItem.Clear', unit='Menus', map_symbol=symbol,
                 baseline_sha256=sha(raw), file_offset=native.get_offset_from_rva(VA-manifest['image_base']),
                 indexed_bytes=0, instructions=len(link['instruction_sizes']), link_proof=link)
    layer = dict(settings, module=HERE.name, origin='recovered_pascal', functions=[entry],
                 claim='Complete stock TMenuItem.Clear body with independently typed native callers.')
    proof = dict(link, va=VA, symbol=symbol, status='full_pascal_exact', source=decl,
                 code=code.hex(), native=raw.hex(), graph=cg, native_graph=ng,
                 indexed_bytes=0, outside_index_bytes=SIZE, native_chunks=[], incoming_calls=incoming)
    report = dict(module=HERE.name, functions=[proof], accepted_count=1, full_native_bytes=SIZE,
                  indexed_bytes=0, outside_index_bytes=SIZE, source_edit_tested=False, runtime_tested=False,
                  pins=dict(binary_sha256=sha(native.__data__), index_sha256=sha(HISTORICAL.read_bytes())))
    inputs = {Path(__file__), cases, root_pins, BASE, BRANCHES, META, FORM, STOCK, HISTORICAL, INDEX,
              Path(frames.__file__), D / 'experiments/save-replay-38/carrier_compile.py'}
    inputs.update(P / s['path'] for s in settings['sources'])
    inputs.update(D / 'toolchain/c3' / f'{name}.py' for name in ('address_link', 'graph_link', 'library_batch'))
    pins = {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in inputs}
    current = [q for q in manifest['pascal_layers'] if q.get('module') == layer['module']]
    pp, pi = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    if args.install:
        assert not current
        manifest['pascal_layers'].append(layer)
        manifest_path.write_bytes(base.encoded(manifest))
        pp.write_bytes(base.encoded(report))
        pi.write_bytes(base.encoded(pins))
    else:
        assert current == [layer] and pp.read_bytes() == base.encoded(report) and read(pi) == pins
    print(f'{VA:08X} {SIZE} outside-index bytes: {symbol}')


if __name__ == '__main__':
    main()
