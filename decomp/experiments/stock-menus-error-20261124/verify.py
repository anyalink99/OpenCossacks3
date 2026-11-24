"""Fresh proof of the stock Pascal Menus.Error body and its typed exception cell."""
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
import d7_frames_bounds as frames
from recovery_carriers import EXCLUDED, compile_workspace
from recovery_osw_bindings import METADATA, class_header_bindings
from recovery_scan_engine import line_tables, load_image, map_entries, unique_bindings
from recovery_scan_inputs import IDR, INDEX, names_and_bounds, read

COMMON = D / 'experiments/stock-d7-paired-abi-20261124/verify.py'
HISTORICAL = D / 'reference/native_ranges.json'
STOCK = D / 'reference/delphi7/Source/Vcl/Menus.pas'
FINALLY = 0x404D1C
RETURN_ADDR = 0x4809BC


def load_common():
    spec = spec_from_file_location('_menu_type_common', COMMON)
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    module.HERE = HERE
    return module


def source_owner(source, refs, compiled_va, size):
    text = source.read_text(encoding='latin1')
    assert re.search(r'\bEMenuError\s*=\s*class\s*\(\s*Exception\s*\)\s*;', text)
    match, = list(re.finditer(
        r'(?m)^procedure Error\(ResStr: PResStringRec\);\n\n'
        r'  function ReturnAddr: Pointer;\n  asm\n.*\n  end;\n\n'
        r'(?P<body>begin\n  raise EMenuError.CreateRes\(ResStr\) at ReturnAddr;\nend;)', text))
    first = text.count('\n', 0, match.start('body')) + 1
    last = text.count('\n', 0, match.end('body')) + 1
    lines = sorted({line for at, line in refs if compiled_va <= at < compiled_va + size})
    assert lines and all(first <= line <= last for line in lines)
    return dict(declaration='procedure Error(ResStr: PResStringRec);', map_lines=lines,
                first_body_line=first, last_body_line=last, path=source.relative_to(P).as_posix())


def main():
    if sys.flags.optimize:
        raise RuntimeError('Proofs require assertions')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    cases, input_inventory = HERE / 'cases.json', HERE / 'root-inputs.json'
    for key, digest in read(input_inventory).items():
        path = (ROOT / key).resolve()
        assert path == IDR or path.is_relative_to(ROOT / 'tools')
        assert sha(path.read_bytes()) == digest, key
    row, = read(cases)['targets']
    va, size, label = row['va'], row['size'], row['symbol']
    assert (va, size, label) == (0x4809C4, 28, 'Menus.Error')
    module = load_common()
    manifest_path = P / 'project.json'
    manifest = read(manifest_path)
    ledger = read(ROOT / 'recovery/accepted.json')
    history = read(HISTORICAL)
    names, _, spans, starts = names_and_bounds()
    assert names['menus.error'] == {va} and names['menus.returnaddr'] == {RETURN_ADDR}
    top = module.verified_targets([row], manifest, ledger, history, spans, starts, not args.install)[va]
    seed, = (layer for layer in manifest['pascal_layers'] if layer.get('module') == row['seed'])
    settings = {k: v for k, v in seed.items() if k not in EXCLUDED}
    source, = (P / p['path'] for p in settings['sources'] if Path(p['path']).name == 'Menus.pas')
    assert source.read_bytes() == STOCK.read_bytes()
    native = load_image()
    with TemporaryDirectory(prefix='me-', dir=ROOT / '.local') as temp:
        rebuilt, map_path = compile_workspace(Path(temp) / 'p', settings)
        text = map_path.read_text(encoding='latin1')
        entries = map_entries(text, rebuilt)
        maps = module.entry_map(entries)
        addresses = sorted({a for v in maps.values() for a in v})
        ca, = maps['menus.error']
        ct, = maps['menus.returnaddr']
        fin, = maps['system.@handlefinally']
        ctop = addresses[bisect_right(addresses, ca)]
        assert addresses[bisect_right(addresses, ct)] == ca
        assert starts[bisect_right(starts, RETURN_ADDR)] == va
        raw, nf, ng = frames.bounded(native, va, top, (FINALLY,))
        code, cf, cg = frames.bounded(rebuilt, ca, ctop, (fin,))
        assert len(code) == len(raw) == size
        decl = source_owner(source, line_tables(text, rebuilt)['menus'], ca, size)
        c_return, *_ = frames.bounded(rebuilt, ct, ca, ())
        n_return, *_ = frames.bounded(native, RETURN_ADDR, va, ())
        assert c_return == n_return == bytes.fromhex('8b442408c3')
        left, = (f for f in cf if f.kind == 'image_memory')
        right, = (f for f in nf if f.kind == 'image_memory')
        classes, evidence = class_header_bindings(rebuilt, native)
        cell, = (x for x in evidence if x['compiled_header'] == left.target
                  and x['native_header'] == right.target and x['native_class'] == x['compiled_class'] == 'EMenuError')
        assert classes[left.target] == right.target
        assert cell['native_instance_size'] == cell['compiled_instance_size'] == 12
        meta, = (r for r in read(METADATA)['classes'] if r['vmt_header'] == right.target)
        assert meta['name'] == 'EMenuError' and meta['parent_name'] == 'Exception'
        for pe, field in ((rebuilt, left), (native, right)):
            assert relocation_types(pe).get(field.target) == 3
        known = unique_bindings(entries, names)
        assert known[ct] == RETURN_ADDR
        known[left.target] = right.target
        patches = prove_body(code, ca, rebuilt, raw, va, native, known, finally_handlers=(FINALLY,))
        link = dict(schema=1, compiled_va=ca, native_va=va, size=size,
                    compiled_sha256=sha(code), native_sha256=sha(raw), patches=patches,
                    compiled_finally_handlers=[], instruction_sizes=[i.size for i in decode(code, ca)])
        assert replay_link(code, ca, rebuilt, va, link) == raw
    chunks = history['ranges'][str(va)]['chunks']
    assert chunks == [dict(start=va, end=va+size)]
    installed = dict(va=va, unit='Menus', name='Error', map_symbol=label, size=size, indexed_bytes=size,
                     baseline_sha256=sha(raw), link_proof=link, instructions=len(link['instruction_sizes']),
                     file_offset=native.get_offset_from_rva(va-manifest['image_base']))
    layer = dict(settings, module=HERE.name+'-menu', origin='recovered_pascal', functions=[installed],
                 claim='Stock Menus.Error, exact replay with an independently paired exception class.')
    record = dict(link, va=va, symbol=label, status='full_pascal_exact', source=decl,
                  native_chunks=chunks, indexed_bytes=size, outside_index_bytes=0, code=code.hex(),
                  native=raw.hex(), graph=cg, native_graph=ng, class_witness=cell,
                  retained_return_addr=dict(native=RETURN_ADDR, compiled=ct, code=n_return.hex()))
    proof = dict(module=HERE.name, functions=[record], accepted_count=1, full_native_bytes=size,
                 indexed_bytes=size, outside_index_bytes=0, source_edit_tested=False, runtime_tested=False,
                 pins=dict(binary_sha256=sha(native.__data__), index_sha256=sha(HISTORICAL.read_bytes())))
    inputs = {Path(__file__), cases, input_inventory, COMMON, STOCK, HISTORICAL, INDEX, METADATA, Path(frames.__file__),
              D / 'experiments/save-replay-38/carrier_compile.py'}
    inputs.update(P / p['path'] for p in settings['sources'])
    inputs.update(D / 'toolchain/c3' / f'{key}.py' for key in ('address_link', 'graph_link', 'library_batch'))
    pins = {p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in inputs}
    existing = [q for q in manifest['pascal_layers'] if q.get('module') == layer['module']]
    report, inventory = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    if args.install:
        assert not existing
        manifest['pascal_layers'].append(layer)
        manifest_path.write_bytes(module.encoded(manifest))
        report.write_bytes(module.encoded(proof))
        inventory.write_bytes(module.encoded(pins))
    else:
        assert existing == [layer] and report.read_bytes() == module.encoded(proof) and read(inventory) == pins
    print(f'{va:08X} {size} bytes {label}')


if __name__ == '__main__':
    main()
