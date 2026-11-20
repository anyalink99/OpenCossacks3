"""Reproduce the typed SynEdit internal bitmap loader and cache entry."""
import argparse
import importlib.util
from pathlib import Path
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
PROJECT = D / 'recovered'
BASE = HERE.parent / 'synedit-wordwrap-updates-20261121/verify.py'
SHARD = PROJECT / 'project-manifest/layers/0592-pascal-ui-synedit-20261116c.json'
BITMAP = PROJECT / 'project-manifest/layers/0452-pascal-bitmap-dib-20261119.json'
RUNTIME = HERE.parent / 'save-replay-01/runtime_identity.py'
RENDERER = HERE.parent / 'synedit-mouse-and-renderer-cleanup-20261120/renderer_owners.py'
spec = importlib.util.spec_from_file_location('_mouse_down_base', BASE)
wrap = importlib.util.module_from_spec(spec)
spec.loader.exec_module(wrap)
prior, v = wrap.prior, wrap.v
spec = importlib.util.spec_from_file_location('_synedit_bitmap_abi', RUNTIME)
runtime = importlib.util.module_from_spec(spec)
spec.loader.exec_module(runtime)
from address_link import relocation_types
read, sha, image, encode = wrap.read, wrap.sha, wrap.image, wrap.encoded
MODULE, UNIT = HERE.name, 'SynEditMiscClasses'
SYMBOL = UNIT + '.TSynInternalImage.CreateBitmapFromInternalList'
SOURCE = PROJECT / 'pascal-synedit78/upstream' / (UNIT + '.pas')
VA, SIZE, LEFT, RIGHT = 0x8A5044, 260, 0x8A5018, 0x8A5148
HANDLER = 0x404D1C


def inputs():
    pins = v.inputs()
    pins.update({path.relative_to(D).as_posix(): sha(path.read_bytes()) for path in (BASE, SHARD, BITMAP, RUNTIME, RENDERER, Path(__file__).resolve())})
    return pins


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
        row, = [row for row in read(SHARD)['functions'] if row['va'] == va]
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
    right_proof = row['link_proof']
    left, right = neighbors
    upper = right['compiled_va']
    assert {ca for ca in bounds if left['compiled_va'] < ca < upper} == {at}
    assert bounds[at]['upper_bound'] == upper
    assert wrap.alignment(compiled, left['compiled_va'] + left['size'], at) == wrap.alignment(native, LEFT + left['size'], VA)
    assert at + SIZE == upper and VA + SIZE == RIGHT
    bitmap, = [q for q in read(BITMAP)['functions'] if q['va'] == 0x437BEC]
    assert bitmap == installed[0x437BEC] and ledger[0x437BEC]['ranges'] == [[0x437BEC, 0x437BEC + 95]]
    ca, size = names[bitmap['map_symbol']], bitmap['size']
    assert size == 95
    code, raw = image(compiled, ca, size), image(native, 0x437BEC, size)
    assert sha(raw) == bitmap['baseline_sha256']
    assert runtime.normalized(compiled, code, ca) == runtime.normalized(native, raw, 0x437BEC)
    bindings[ca] = 0x437BEC
    bitmap_api = dict(symbol=bitmap['map_symbol'], compiled_va=ca, native_va=0x437BEC,
                      native_sha256=sha(raw), size=size)

    # The retained renderer cleanup proof reads and clears the same lazy cache
    # whose typed TList constructor and store are paired here.
    c_state, n_state = names[UNIT + '.InternalResources'], 0x905478
    context = SOURCE.read_text(encoding='latin1')
    assert 'InternalResources: TList;' in context and 'InternalResources := TList.Create;' in context
    assert any(p['native_target'] == n_state for p in right_proof['patches'])
    storage = []
    list_vmts = v.b.prior.class_identity(compiled, native, 'TList')
    for pe, start, pointer, cell, ctor, table in (
            (compiled, at, c_state, 0x4162CC, names['System.TObject.Create'], list_vmts[0]),
            (native, VA, n_state, 0x422354, 0x404544, list_vmts[1])):
        rva = pointer - pe.OPTIONAL_HEADER.ImageBase
        section = pe.get_section_by_rva(rva)
        assert section and section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000
        assert section.VirtualAddress <= rva <= section.VirtualAddress + section.Misc_VirtualSize - 4
        assert pe.get_memory_mapped_image()[rva:rva+4] == bytes(4)
        assert relocation_types(pe).get(cell) == 3 and v.b.prior.ptr(pe, cell) == table
        field = start + 53
        assert image(pe, field-11, 1) == b'\xa1' and image(pe, field-1, 1) == b'\xa3'
        assert relocation_types(pe).get(field-10) == relocation_types(pe).get(field) == 3
        assert int.from_bytes(image(pe, field-10, 4), 'little') == cell
        assert int.from_bytes(image(pe, field, 4), 'little') == pointer
        call, = prior.decode(image(pe, field-6, 5), field-6)
        assert call.mnemonic == 'call' and call.operands[0].imm == ctor
        storage.append(dict(cell=pointer, constructor=ctor, pointer_store=field))
    assert bindings.get(c_state, n_state) == n_state
    bindings[c_state] = n_state
    resource = prior.scene.class_cell(compiled, 0x45B878, native, 0x8A4F28)
    assert resource['native_class']['name'] == 'TInternalResource' and resource['native_class']['instance_size'] == 16
    assert relocation_types(compiled).get(0x45B878) == relocation_types(native).get(0x8A4F28) == 3
    bindings[0x45B878] = 0x8A4F28
    handler = names['System.@HandleFinally']
    code, cg = v.b.prior.managed.bounded(compiled, at, upper, handler)
    raw, ng = v.b.prior.managed.bounded(native, VA, RIGHT, HANDLER)
    assert len(code) == len(raw) == SIZE
    patches = prior.prove_body(code, at, compiled, raw, VA, native, bindings, spans=spans, finally_handlers=(HANDLER,))
    link = dict(schema=1, native_va=VA, compiled_va=at, size=SIZE, compiled_sha256=sha(code), native_sha256=sha(raw),
                instruction_sizes=[q.size for q in prior.decode(code, at)], patches=patches, compiled_finally_handlers=[handler])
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
    layer = dict(seed, module=MODULE, claim='Typed internal image creation, lookup and shared cache lifetime.',
                 origin='recovered_pascal', functions=[row])
    body = dict(**link, va=VA, symbol=SYMBOL, map_symbol=SYMBOL, name=row['name'], code=code.hex(), native=raw.hex(),
                compiled_graph=cg, native_graph=ng, source=prior.source_owner(SYMBOL, at, SIZE, text, compiled, SOURCE),
                neighbors=neighbors, resource_class=resource, native_cache=storage, bitmap_api=bitmap_api, native_chunks=chunks, indexed_bytes=indexed, outside_index_bytes=SIZE-indexed,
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
    layer, doc = recover(native, index, manifest, binary_pins, ROOT/'.local'/('bmp-'+uuid4().hex[:7]))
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
