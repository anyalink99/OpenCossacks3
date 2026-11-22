"""Recover the complete TCustomImageList.DoDraw body from the pinned VCL source."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
PROJECT = D / 'recovered'
MODULE = HERE.name
LAYERS = PROJECT / 'project-manifest/layers'
PRIOR = HERE.parent / 'fast-vcl-117'
IDR = HERE.parent / 'ui-synedit-20261116c/native-identities.map'
RUNTIME = HERE.parent / 'save-replay-01/runtime_identity.py'
SOURCE = PROJECT / 'pascal-fast-vcl-117/ImgList.pas'
SYMBOL = 'ImgList.TCustomImageList.DoDraw'
VA, SIZE, VIRTUAL_SLOT = 0x47EADC, 468, 48
TERMINALS = {
    0x432038: ('Graphics.TBrush.SetColor', '0141-pascal-script-services-91.json'),
    0x4326D0: ('Graphics.TCanvas.FillRect', '0193-pascal-vcl-107.json'),
    0x432C54: ('Graphics.TCanvas.GetHandle', '0193-pascal-vcl-107.json'),
    0x437600: ('Graphics.TBitmap.GetCanvas', '0243-pascal-terra-libraries-20261116.json'),
    0x4385A0: ('Graphics.TBitmap.SetMonochrome', '0243-pascal-terra-libraries-20261116.json'),
    0x47E09C: ('ImgList.GetRGBColor', '0194-pascal-fast-vcl-117.json'),
    0x47E2A0: ('ImgList.TCustomImageList.HandleAllocated', '0194-pascal-fast-vcl-117.json'),
    0x47E474: ('ImgList.TCustomImageList.GetHandle', '0361-pascal-vcl-listview-query-and-images.json'),
    0x47EAB4: ('ImgList.TCustomImageList.GetBkColor', '0368-pascal-imagelist-construction.json'),
    0x4236A8: ('Classes.Rect', '0362-pascal-classes-geometry.json'),
}


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


b = load('_imagelist_vcl117', PRIOR / 'build.py')
runtime = load('_imagelist_runtime_boundaries', RUNTIME)
from address_link import prove_body

image, sha, encode = b.image_bytes, b.sha, b.ENC


def read(path):
    return json.loads(path.read_bytes())


def input_hashes():
    inventory = PRIOR / 'inputs-sha256.json'
    pins = read(inventory)
    for path, digest in pins.items():
        assert sha((D / path).read_bytes()) == digest
    paths = {inventory, Path(__file__).resolve(), RUNTIME, IDR, *(LAYERS / filename for _, filename in TERMINALS.values())}
    pins.update({path.relative_to(D).as_posix(): sha(path.read_bytes()) for path in paths})
    return pins


def compiler(home, seed, manifest):
    home.mkdir()
    for row in seed['sources']:
        path = row['path']
        target = home / path
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(PROJECT / path, target)
        assert sha(target.read_bytes()) == row['sha256']
    cfg = b.settings(manifest)
    for key in ('source_directory', 'entry_point', 'output_image', 'compiler_sha256', 'compiler_profile'):
        assert cfg[key] == seed[key]
    pe = b.base.carrier_compile.compile_carrier(home, cfg)
    text = (home / b.UNIT / 'build/RTLProbe117.map').read_text()
    return pe, text, b.base.b.b.b.map_entries(text, pe)


def imports(pe, start):
    raw = image(pe, start, 6)
    assert raw[:2] == b'\xff\x25' and b.relocation_types(pe).get(start + 2) == 3
    return b.prior.imports(pe)[int.from_bytes(raw[2:], 'little')]


def accepted_dependencies(compiled, native, entries, names, index, installed, ledger):
    for va, (symbol, filename) in TERMINALS.items():
        row, = [row for row in read(LAYERS / filename)['functions'] if row['va'] == va]
        size = row['size']
        assert row == installed[va] and ledger[va]['ranges'] == [[va, va + size]]
        if va == 0x432038:
            assert row['map_symbol'] == 'GuiProperties91.TBrushView91.SetColor'
            claims = re.findall(r'\bGraphics\.TBrush\.SetColor_([0-9A-Fa-f]{8})\s*$', IDR.read_text(), re.M)
            assert claims == [f'{va:08X}']
        else:
            assert row['map_symbol'] == symbol
        at, = {q['address'] for q in entries if q['segment'] == 1 and q['symbol'] == symbol}
        code, raw = image(compiled, at, size), image(native, va, size)
        assert row['baseline_sha256'] == sha(raw)
        masked, _ = runtime.normalized(compiled, code, at)
        assert runtime.normalized(compiled, code, at) == runtime.normalized(native, raw, va)
        yield dict(symbol=symbol, compiled_va=at, native_va=va, size=size, native_sha256=sha(raw),
                   normalized_sha256=sha(masked), accepted_layer=filename, source_credit=0)
    symbol = 'CommCtrl.ImageList_DrawEx'
    at, va = names[symbol], 0x43AAB4
    assert imports(compiled, at) == imports(native, va) == ('comctl32.dll', 'ImageList_DrawEx')
    yield dict(symbol=symbol, compiled_va=at, native_va=va, import_dll='comctl32.dll', source_credit=0)


def proof(native, index, manifest, pins, home):
    seed, = [row for row in manifest['pascal_layers'] if row.get('module') == b.MODULE]
    compiled, text, entries = compiler(home, seed, manifest)
    names = {q['symbol']:q['address'] for q in entries}
    at, = {q['address'] for q in entries if q['symbol'] == SYMBOL and q['segment'] == 1}
    assert [q['symbol'] for q in entries if q['address'] == at and q['segment'] == 1] == [SYMBOL]
    cv, nv = b.prior.class_identity(compiled, native, 'TCustomImageList')
    for pe, table, address in ((compiled, cv, at), (native, nv, VA)):
        slot = table + VIRTUAL_SLOT
        assert b.relocation_types(pe).get(slot) == 3 and b.prior.ptr(pe, slot) == address
    ledger = {q['va']:q for q in read(ROOT / 'recovery/accepted.json')['functions']}
    installed = {q['va']:q for layer in [manifest['pascal'], *manifest['pascal_layers']]
                 if layer.get('module') != MODULE for q in layer['functions']}
    bindings, evidence = b.terminals(compiled, native, names)
    dep = list(accepted_dependencies(compiled, native, entries, names, index, installed, ledger))
    for q in dep:
        ca, va = q['compiled_va'], q['native_va']
        assert bindings.get(ca, va) == va
        bindings[ca] = va
    cells = [q for q in evidence if q.get('native_cell') == 0x43087C]
    bitmap, = cells
    assert bitmap['native_class']['name'] == 'TBitmap' and bindings[bitmap['compiled_cell']] == bitmap['native_cell']
    symbols = b.code_symbols(text, compiled, 'ImgList', allow_methods=True)
    end = VA + SIZE
    assert index['ranges'][str(VA)]['chunks'] == [dict(start=VA, end=end)]
    cf, nf = names['System.@HandleFinally'], 0x404D1C
    code, cg = b.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], cf)
    raw, ng = b.prior.managed.bounded(native, VA, end, nf)
    assert len(code) == len(raw) == SIZE
    patches = prove_body(code, at, compiled, raw, VA, native, bindings, finally_handlers=(nf,))
    link = dict(schema=1, native_va=VA, compiled_va=at, size=SIZE, compiled_sha256=sha(code), native_sha256=sha(raw),
                instruction_sizes=[q.size for q in b.decode(code, at)], patches=patches, compiled_finally_handlers=[cf])
    assert b.replay_link(code, at, compiled, VA, link) == raw
    source = SOURCE.read_text(encoding='latin1').splitlines()
    decl, = [i for i, line in enumerate(source, 1) if line.startswith('procedure TCustomImageList.DoDraw(')]
    upper = next(i for i, line in enumerate(source, 1) if i > decl and line.startswith('procedure TCustomImageList.Draw('))
    assert not any(line.strip() == 'asm' for line in source[decl - 1:upper - 1])
    lines = sorted({line for pos, line in b.scene.line_table(text, compiled, 'ImgList') if at <= pos < at + SIZE})
    assert lines and all(decl <= line < upper for line in lines)
    assert not any(q['va'] < end and VA < q['va'] + q['size'] for q in installed.values())
    proof_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    assert all(q['va'] == VA and q['ranges'] == [[VA, end]] and proof_path in q['proof_sources']
               for q in ledger.values() if any(a < end and VA < z for a, z in q['ranges']))
    row = dict(unit='ImgList', name=SYMBOL.split('.', 1)[1], map_symbol=SYMBOL, va=VA, size=SIZE,
               indexed_bytes=SIZE, instructions=len(link['instruction_sizes']), link_proof=link,
               baseline_sha256=sha(raw), file_offset=native.get_offset_from_rva(VA - manifest['image_base']))
    layer = dict(seed, module=MODULE, claim='Editable VCL ImageList enabled and disabled drawing paths.',
                 origin='recovered_pascal', functions=[row])
    body = dict(**link, va=VA, symbol=SYMBOL, map_symbol=SYMBOL, name=row['name'], code=code.hex(), native=raw.hex(),
                native_graph=ng, compiled_graph=cg, source_lines=lines, retained_abi=dep, bitmap_class=bitmap,
                vmt=dict(compiled=cv, native=nv, slot=VIRTUAL_SLOT), native_chunks=[dict(start=VA, end=end)],
                indexed_bytes=SIZE, outside_index_bytes=0, status='full_pascal_exact')
    doc = dict(module=MODULE, functions=[body], accepted_count=1, full_native_bytes=SIZE, indexed_bytes=SIZE,
               outside_index_bytes=0, sources={q['path']:q['sha256'] for q in seed['sources']},
               pins={key:value for key,value in pins.items() if key != 'manifest_sha256'},
               source_edit_tested=False, runtime_tested=False)
    print(SYMBOL, SIZE, 'bytes verified', flush=True)
    return layer, doc


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, pins = b.base.p.inputs()
    pinned = input_hashes()
    layer, document = proof(native, index, manifest, pins, ROOT / '.local' / ('iml-' + uuid4().hex[:7]))
    assert pinned == input_hashes()
    frozen, inventory = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    old = [q for q in manifest['pascal_layers'] if q.get('module') == MODULE]
    if args.install:
        assert not old and not frozen.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT / 'project.json').write_bytes(encode(manifest))
        frozen.write_bytes(encode(document))
        inventory.write_bytes(encode(pinned))
    else:
        assert old == [layer] and frozen.read_bytes() == encode(document) and inventory.read_bytes() == encode(pinned)


if __name__ == '__main__':
    main()
