"""Verify the VCL drag-object lifetime overrides with their original VMT slots."""
import argparse
import importlib.util
from pathlib import Path
import shutil
from uuid import uuid4

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('_drag_hook_vcl', HERE.parent/'vcl-graphic-stream-filter-20261121/verify.py')
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
from graph_link import bounded_body

D, ROOT, PROJECT = base.D, base.ROOT, base.PROJECT
old, image, sha, encode, read = base.old, base.image, base.sha, base.encode, base.read
CARRIER = HERE.parent/'vcl-listview-query-and-images-20261118'
SOURCE = PROJECT/'pascal-vcl-142/Controls.pas'
SYSTEM = D/'reference/delphi7/Source/Rtl/Sys/System.pas'
NEXT_PROOF = HERE.parent/'official-vcl-107/proof.json'
TARGETS = (
    ('BeforeDestruction', -24, 0x4890E8, 0x4890F8, 'TDragObject.AfterConstruction'),
    ('AfterConstruction', -28, 0x4890F8, 0x489108, 'TBaseDragControlObject.Create'),
)


def inputs():
    inventory = CARRIER/'inputs-semantic-sha256.json'
    pins = read(inventory)
    for relative, digest in pins.items():
        assert sha((D/relative).read_bytes()) == digest, relative
    for path in (inventory, base.HERE/'verify.py', SYSTEM, NEXT_PROOF, Path(__file__).resolve()):
        pins[path.relative_to(D).as_posix()] = sha(path.read_bytes())
    return pins


def recover(native, index, manifest, pins, home):
    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == 'vcl-listview-query-and-images']
    for row in seed['sources']:
        dest = home/row['path']
        dest.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(PROJECT/row['path'], dest)
        assert sha(dest.read_bytes()) == row['sha256']
    cfg = old.settings(manifest)
    for key in ('compiler_sha256', 'compiler_profile'):
        assert cfg[key] == seed[key]
    for key in ('source_directory', 'unit_directories', 'output_image', 'entry_point'):
        cfg[key] = seed[key]
    compiled = old.base.carrier_compile.compile_carrier(home, cfg)
    map_file = home/cfg['source_directory']/'build'/Path(cfg['entry_point']).with_suffix('.map')
    text = map_file.read_text()
    names = {row['symbol']: row['address'] for row in old.s.base.b.b.b.map_entries(text, compiled)}
    bounds = old.code_symbols(text, compiled, 'Controls', allow_methods=True)
    reloc = {pe: old.relocation_types(pe) for pe in (compiled, native)}
    ptr = old.s.ptr
    cv, nv = old.s.class_identity(compiled, native, 'TDragObject')
    cp, np = old.s.class_identity(compiled, native, 'TObject')
    for pe, owner, parent in ((compiled, cv, cp), (native, nv, np)):
        parent_cell = ptr(pe, owner-36)
        assert reloc[pe].get(owner-36) == reloc[pe].get(parent_cell) == 3
        assert ptr(pe, parent_cell) == parent
    source = SOURCE.read_text(encoding='latin1').splitlines()
    assert '  DragSave: TDragObject;' in source
    compiled_state = names['Controls.DragSave']
    native_state = 0x9000BC
    for pe, state in ((compiled, compiled_state), (native, native_state)):
        rva = state-pe.OPTIONAL_HEADER.ImageBase
        section = pe.get_section_by_rva(rva)
        assert section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000
        assert rva % 4 == 0 and rva+4 <= section.VirtualAddress+section.Misc_VirtualSize
        assert section.SizeOfRawData == 0 or image(pe, state, 4) == b'\0'*4
    ledger = read(ROOT/'recovery/accepted.json')['functions']
    occupied = [(q['va'], q['va']+q['size']) for layer in [manifest['pascal'], *manifest['pascal_layers']]
                if layer.get('module') != HERE.name for q in layer['functions']]
    receipt = (HERE/'proof.json').relative_to(ROOT).as_posix()
    layer = dict(seed, module=HERE.name, origin='recovered_pascal',
                 claim='Original VCL drag-object construction and destruction hooks.', functions=[])
    report = []
    for method, offset, va, upper, following in TARGETS:
        assert f'vmt{method} = {offset} ' in SYSTEM.read_text(encoding='latin1')
        symbol = 'Controls.TDragObject.'+method
        at, next_at = names[symbol], names['Controls.'+following]
        assert bounds[at]['upper_bound'] == next_at and next_at-at == upper-va
        assert reloc[compiled].get(cv+offset) == reloc[native].get(nv+offset) == 3
        assert ptr(compiled, cv+offset) == at and ptr(native, nv+offset) == va
        assert reloc[compiled].get(cp+offset) == reloc[native].get(np+offset) == 3
        parent_at, parent_va = ptr(compiled, cp+offset), ptr(native, np+offset)
        assert parent_at == names['System.TObject.'+method]
        if method == 'AfterConstruction':
            neighbor, = [r for r in read(NEXT_PROOF)['functions'] if r.get('va') == upper]
            assert neighbor['symbol'] == 'Controls.'+following
            assert sha(image(native, upper, neighbor['size'])) == neighbor['native_sha256']
        code, cg = bounded_body(compiled, at, next_at, profile='recovery')
        raw, ng = bounded_body(native, va, upper, profile='recovery')
        size = len(raw)
        assert len(code) == size == 13
        for pe, start, body, inherited, state in ((compiled, at, code, parent_at, compiled_state),
                                                  (native, va, raw, parent_va, native_state)):
            call, zero, clear, ret = old.decode(body, start)
            assert call.mnemonic == 'call' and call.operands[0].imm == inherited
            assert zero.bytes == bytes.fromhex('33c0') and clear.bytes[0] == 0xA3
            assert reloc[pe].get(clear.address+1) == 3 and ptr(pe, clear.address+1) == state
            assert ret.mnemonic == 'ret'
        patches = old.prove_body(code, at, compiled, raw, va, native,
                                 {parent_at: parent_va, compiled_state: native_state})
        link = dict(schema=1, native_va=va, compiled_va=at, size=size, compiled_sha256=sha(code),
                    native_sha256=sha(raw), instruction_sizes=[q.size for q in old.decode(code, at)],
                    patches=patches, compiled_finally_handlers=[])
        assert old.replay_link(code, at, compiled, va, link) == raw
        decl, = [i for i, line in enumerate(source, 1) if line == f'procedure TDragObject.{method};']
        assert source[decl:decl+4] == ['begin', f'  inherited {method};', '  DragSave := nil;', 'end;']
        lines = sorted({line for pos,line in old.scene.line_table(text, compiled, 'Controls') if at<=pos<at+size})
        assert lines and all(decl <= line <= decl+4 for line in lines)
        end = va+size
        chunks = index['ranges'].get(str(va), {}).get('chunks', [])
        assert chunks in ([], [dict(start=va, end=end)])
        assert not any(q['start']<end and va<q['end'] for key,row in index['ranges'].items()
                       if key!=str(va) for q in row['chunks'])
        assert not any(lo<end and va<hi for lo,hi in occupied)
        assert all(q['va']==va and q['ranges']==[[va,end]] and receipt in q['proof_sources']
                   for q in ledger if any(lo<end and va<hi for lo,hi in q['ranges']))
        indexed = size if chunks else 0
        row = dict(unit='Controls', name='TDragObject.'+method, map_symbol=symbol, va=va, size=size,
                   indexed_bytes=indexed, instructions=len(link['instruction_sizes']), link_proof=link,
                   baseline_sha256=sha(raw), file_offset=native.get_offset_from_rva(va-manifest['image_base']))
        layer['functions'].append(row)
        report.append(dict(**link, va=va, name=row['name'], symbol=symbol, map_symbol=symbol,
                           owner_vmt_slot=offset, inherited_hook=dict(compiled=parent_at, native=parent_va),
                           code=code.hex(), native=raw.hex(), compiled_graph=base.graph(cg), native_graph=base.graph(ng),
                           indexed_bytes=indexed, outside_index_bytes=size-indexed, native_chunks=chunks,
                           source_lines=lines, status='full_pascal_exact'))
        print(symbol, size, 'bytes verified', flush=True)
    doc = dict(module=HERE.name, functions=report, accepted_count=len(report),
               full_native_bytes=sum(q['size'] for q in report), indexed_bytes=sum(q['indexed_bytes'] for q in report),
               outside_index_bytes=sum(q['outside_index_bytes'] for q in report),
               sources={q['path']: q['sha256'] for q in seed['sources']},
               pins={k: v for k,v in pins.items() if k != 'manifest_sha256'},
               owner_vmt=dict(compiled=cv, native=nv), parent_vmt=dict(compiled=cp, native=np),
               drag_save=dict(compiled=compiled_state, native=native_state, width=4),
               source_edit_tested=False, runtime_tested=False)
    return layer, doc


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    native,index,manifest,pins = old.s.base.p.inputs()
    before = inputs()
    layer,doc = recover(native,index,manifest,pins,ROOT/'.local'/('drag-'+uuid4().hex[:7]))
    assert before == inputs()
    proof,inventory = HERE/'proof.json',HERE/'inputs-sha256.json'
    current = [layer for layer in manifest['pascal_layers'] if layer.get('module') == HERE.name]
    if args.install:
        assert not current and not proof.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT/'project.json').write_bytes(encode(manifest))
        proof.write_bytes(encode(doc))
        inventory.write_bytes(encode(before))
    else:
        assert current == [layer] and encode(doc) == proof.read_bytes() and encode(before) == inventory.read_bytes()


if __name__ == '__main__':
    main()
