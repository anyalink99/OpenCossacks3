"""Reproduce SynEdit lazy scroll hint creation through the VCL class variable."""
import argparse
import dataclasses
import importlib.util
from pathlib import Path
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
PROJECT = D / 'recovered'
BASE = HERE.parent / 'synedit-wordwrap-updates-20261121/verify.py'
LAYERS = PROJECT / 'project-manifest/layers'
ANCHORS = {0x8B29B0: '0231-pascal-ui-synedit-20261116c.json', 0x8B29F0: '0573-pascal-ui-synedit-20261116c.json'}
APP = LAYERS / '0185-pascal-fast-vcl-113.json'
FORMS = D / 'reference/delphi7/Source/Vcl/Forms.pas'
spec = importlib.util.spec_from_file_location('_mouse_down_base', BASE)
wrap = importlib.util.module_from_spec(spec)
spec.loader.exec_module(wrap)
prior, v = wrap.prior, wrap.v
read, sha, image, encode = wrap.read, wrap.sha, wrap.image, wrap.encoded
MODULE, UNIT = HERE.name, 'SynEdit'
SYMBOL = UNIT + '.GetScrollHint'
SOURCE = PROJECT / 'pascal-synedit78/upstream' / (UNIT + '.pas')
VA, SIZE, LEFT, RIGHT = 0x8B29C8, 40, 0x8B29B0, 0x8B29F0
from address_link import relocation_types


def inputs():
    pins = v.inputs()
    pins.update({path.relative_to(D).as_posix(): sha(path.read_bytes()) for path in (BASE, APP, FORMS, Path(__file__).resolve(),
                               *(LAYERS / filename for filename in ANCHORS.values()))})
    return pins


def graph(value):
    return value if isinstance(value, dict) else [dataclasses.asdict(row) for row in value]


def recover(native, index, manifest, binary_pins, home):
    home.mkdir()
    compiled, text, entries = v.compiler(home, manifest)
    names, bindings, spans, _, _ = v.binding_inventory(compiled, native, entries, text, manifest)
    at = names[SYMBOL]
    bounds = prior.code_symbols(text, compiled, UNIT, allow_methods=True)
    assert [q['symbol'] for q in entries if q['address'] == at and q['segment'] == 1] == [SYMBOL]
    ledger = {row['va']:row for row in read(ROOT/'recovery/accepted.json')['functions']}
    installed = {row['va']:row for layer in [manifest['pascal'], *manifest['pascal_layers']]
                 if layer.get('module') != MODULE for row in layer['functions']}
    neighbors = []
    for va in (LEFT, RIGHT):
        row, = [row for row in read(LAYERS / ANCHORS[va])['functions'] if row['va'] == va]
        assert row == installed[va] and ledger[va]['ranges'] == [[va, va+row['size']]]
        ca, size = names[row['map_symbol']], row['size']
        code, raw = image(compiled, ca, size), image(native, va, size)
        assert prior.replay_link(code, ca, compiled, va, row['link_proof']) == raw
        for patch in row['link_proof']['patches']:
            if patch['evidence'] == 'pinned_symbol_binding':
                a, b = patch['compiled_target'], patch['native_target']
                assert bindings.get(a, b) == b
                bindings[a] = b
        neighbors.append(dict(va=va, compiled_va=ca, size=size, symbol=row['map_symbol'], native_sha256=sha(raw)))
    left, right = neighbors
    upper = right['compiled_va']
    assert {ca for ca in bounds if left['compiled_va'] < ca < upper} == {at}
    assert bounds[at]['upper_bound'] == upper
    assert wrap.alignment(compiled, left['compiled_va'] + left['size'], at) == wrap.alignment(native, LEFT + left['size'], VA)
    assert wrap.alignment(compiled, at + SIZE, upper) == wrap.alignment(native, VA + SIZE, RIGHT)
    application, hint_class, state = (names[key] for key in ('Forms.Application', 'Forms.HintWindowClass', 'SynEdit.ScrollHintWnd'))
    accepted_app, = [q for q in read(APP)['functions'] if q['va'] == 0x43E960]
    assert accepted_app == installed[0x43E960] and ledger[0x43E960]['ranges'] == [[0x43E960, 0x43E960+180]]
    assert accepted_app['baseline_sha256'] == sha(image(native,0x43E960,180))
    assert any(q['native_target'] == 0x8FC6AC for q in accepted_app['link_proof']['patches'])
    assert 'HintWindowClass: THintWindowClass = THintWindow;' in FORMS.read_text(encoding='latin1')
    cv,nv = v.b.prior.class_identity(compiled,native,'THintWindow')
    pointers = []
    for pe,symbol,app_cell,hint_cell,app,cls,cache,vmt in (
            (compiled,at,0x478440,0x4784B4,application,hint_class,state,cv),
            (native,VA,0x8FC6AC,0x8FC8C4,0x900034,0x8F3C14,0x905494,nv)):
        relocs = relocation_types(pe)
        assert all(relocs.get(cell) == 3 for cell in (app_cell,hint_cell,cls,vmt+44))
        assert v.b.prior.ptr(pe,app_cell) == app and v.b.prior.ptr(pe,hint_cell) == cls
        assert v.b.prior.ptr(pe,cls) == vmt
        for slot in (app,cache):
            rva = slot - pe.OPTIONAL_HEADER.ImageBase
            section = pe.get_section_by_rva(rva)
            assert section and section.Characteristics & 0x80000000
            assert section.VirtualAddress <= rva <= section.VirtualAddress + section.Misc_VirtualSize - 4
            assert pe.get_memory_mapped_image()[rva:rva+4] == bytes(4)
        assert image(pe,symbol+24,5) == bytes.fromhex('b201ff502c')
        pointers.append(dict(application=app,application_cell=app_cell,hint_class=cls,hint_cell=hint_cell,
                             cache=cache,vmt=vmt,constructor=v.b.prior.ptr(pe,vmt+44)))
    left, right = pointers
    for key in ('application_cell','hint_cell','cache'):
        assert bindings.setdefault(left[key],right[key]) == right[key]
    code, cg = prior.bounded_body(compiled, at, upper, profile='recovery')
    raw, ng = prior.bounded_body(native, VA, RIGHT, profile='recovery')
    assert len(code) == len(raw) == SIZE
    patches = prior.prove_body(code, at, compiled, raw, VA, native, bindings, spans=spans)
    link = dict(schema=1, native_va=VA, compiled_va=at, size=SIZE, compiled_sha256=sha(code), native_sha256=sha(raw),
                instruction_sizes=[q.size for q in prior.decode(code, at)], patches=patches, compiled_finally_handlers=[])
    assert prior.replay_link(code, at, compiled, VA, link) == raw
    end = VA + SIZE
    chunks = index['ranges'][str(VA)]['chunks']
    indexed = sum(q['end']-q['start'] for q in chunks)
    assert all(VA <= q['start'] < q['end'] <= end for q in chunks)
    assert not any(q['start'] < end and VA < q['end'] for owner, ranges in index['ranges'].items()
                   if int(owner) != VA for q in ranges['chunks'])
    assert not any(q['va'] < end and VA < q['va']+q['size'] for q in installed.values())
    proof_path = (HERE/'proof.json').relative_to(ROOT).as_posix()
    assert all(q['va'] == VA and q['ranges'] == [[VA,end]] and proof_path in q['proof_sources']
               for q in ledger.values() if any(lo < end and VA < hi for lo,hi in q['ranges']))
    seed, = [q for q in manifest['pascal_layers'] if q.get('module') == 'synedit-78']
    row = dict(unit=UNIT, name=SYMBOL.split('.', 1)[1], map_symbol=SYMBOL, va=VA, size=SIZE, indexed_bytes=indexed,
               link_proof=link, instructions=len(link['instruction_sizes']), baseline_sha256=sha(raw),
               file_offset=native.get_offset_from_rva(VA-manifest['image_base']))
    layer = dict(seed, module=MODULE, claim='Source-owned lazy SynEdit scroll hint window lookup.',
                 origin='recovered_pascal', functions=[row])
    body = dict(**link, va=VA, symbol=SYMBOL, map_symbol=SYMBOL, name=row['name'], code=code.hex(), native=raw.hex(),
                compiled_graph=graph(cg), native_graph=graph(ng), source=prior.source_owner(SYMBOL, at, SIZE, text, compiled, SOURCE),
                neighbors=neighbors, pointer_chain=pointers, native_chunks=chunks, indexed_bytes=indexed, outside_index_bytes=SIZE-indexed,
                status='full_pascal_exact')
    document = dict(module=MODULE, functions=[body], accepted_count=1, full_native_bytes=SIZE, indexed_bytes=indexed,
                    outside_index_bytes=SIZE-indexed, sources={q['path']:q['sha256'] for q in seed['sources']},
                    pins={key:value for key,value in binary_pins.items() if key != 'manifest_sha256'},
                    source_edit_tested=False, runtime_tested=False)
    print(SYMBOL, SIZE, 'bytes verified', flush=True)
    return layer, document


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, binary_pins = v.b.base.p.inputs()
    pinned = inputs()
    layer, doc = recover(native, index, manifest, binary_pins, ROOT/'.local'/('hint-'+uuid4().hex[:7]))
    assert pinned == inputs()
    proof, inventory = HERE/'proof.json', HERE/'inputs-sha256.json'
    old = [row for row in manifest['pascal_layers'] if row.get('module') == MODULE]
    if args.install:
        assert not old and not proof.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT/'project.json').write_bytes(encode(manifest))
        proof.write_bytes(encode(doc))
        inventory.write_bytes(encode(pinned))
    else:
        assert old == [layer] and proof.read_bytes() == encode(doc) and inventory.read_bytes() == encode(pinned)


if __name__ == '__main__':
    main()
