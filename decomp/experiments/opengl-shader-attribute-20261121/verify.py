"""Reproduce the shader attribute lookup through the native OpenGL driver slot."""
import argparse
import importlib.util
from pathlib import Path
import re
from uuid import uuid4

HERE = Path(__file__).resolve().parent
MODULE = HERE.name
BASE = HERE.parent / 'opengl-texcoord-modes-20261121/verify.py'
spec = importlib.util.spec_from_file_location('_gl_attrib_compiler', BASE)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
ROOT, D, PROJECT = base.ROOT, base.D, base.PROJECT
read, encode, image, sha = base.read, base.encode, base.image_bytes, base.sha
from address_link import relocation_types

UNIT, LABEL = 'C3GLContext', 'TGLProgramHandle.GetAttribLocation'
SYMBOL = UNIT + '.' + LABEL
SOURCE = PROJECT/'pascal-opengl/C3GLContext.pas'
PROCEDURES = base.OLD/'procedures.json'
VA, SIZE, LEFT, UPPER = 0x4C0F1C, 30, 0x4C0EE8, 0x4C0F3C


def inputs():
    pins = base.inputs()
    pins.update({path.relative_to(D).as_posix():sha(path.read_bytes()) for path in (BASE, Path(__file__).resolve())})
    return pins


def recover(native, index, manifest, pins, home):
    seed, = [row for row in manifest['pascal_layers'] if row.get('module') == 'opengl-loader-57']
    compiled, text, entries = base.compiler(home, seed)
    names = {q['symbol']:q['address'] for q in entries}
    at, = {q['address'] for q in entries if q['symbol'] == SYMBOL and q['segment'] == 1}
    assert [q['symbol'] for q in entries if q['address'] == at and q['segment'] == 1] == [SYMBOL]
    ledger = read(ROOT/'recovery/accepted.json')['functions']
    accepted = {row['va']:row for row in ledger}
    bindings, neighbors = {}, []
    for row in seed['functions']:
        va, size, symbol = row['va'], row['size'], row['map_symbol']
        if va not in (LEFT, UPPER) and symbol != 'C3GLProcedures.ReadExtensions':
            continue
        ca = names[symbol]
        assert accepted[va]['ranges'] == [[va, va+size]]
        code, raw = image(compiled, ca, size), image(native, va, size)
        assert base.replay_link(code, ca, compiled, va, row['link_proof']) == raw
        assert va in (LEFT, UPPER) or va == 0x4B03D0
        neighbors.append(dict(va=va, size=size, compiled_va=ca, symbol=symbol, native_sha256=sha(raw)))
        for patch in row['link_proof']['patches']:
            if patch['evidence'] == 'pinned_symbol_binding':
                a,b = patch['compiled_target'],patch['native_target']
                assert bindings.setdefault(a,b) == b
    assert {q['va'] for q in neighbors} == {LEFT, UPPER, 0x4B03D0}
    bounds = base.code_symbols(text, compiled, UNIT, allow_methods=True)
    upper = names['C3GLContext.TGLProgramHandle.GetUniformLocation']
    assert bounds[at]['upper_bound'] == upper and upper-at == UPPER-VA
    export = 'glGetAttribLocationARB'
    lookup, = [q for q in read(PROCEDURES)['lookups'] if q['symbol'] == export]
    assert lookup['loader'] == 'ReadExtensions' and lookup['export'] == export
    native_slot, compiled_slot = lookup['slot'], names['C3GLProcedures.'+export]
    assert bindings[compiled_slot] == native_slot
    assert image(native, lookup['literal'], len(export)+1) == export.encode() + b'\0'
    assert base.old.b.initial(compiled, compiled_slot, 4) == base.old.b.initial(native, native_slot, 4) == bytes(4)
    slots = []
    for pe, start, slot in ((compiled,at,compiled_slot),(native,VA,native_slot)):
        field = start+19
        assert image(pe,field-1,1) == b'\xa1'
        assert image(pe,field+4,4) == bytes.fromhex('8b00ffd0')
        cell = int.from_bytes(image(pe,field,4),'little')
        assert relocation_types(pe).get(field) == relocation_types(pe).get(cell) == 3
        assert int.from_bytes(image(pe,cell,4),'little') == slot
        slots.append(cell)
    assert bindings.setdefault(*slots) == slots[1]
    code, cg = base.bounded_body(compiled, at, upper, profile='recovery')
    raw, ng = base.bounded_body(native, VA, UPPER, profile='recovery')
    assert len(code) == len(raw) == SIZE
    patches = base.prove_body(code, at, compiled, raw, VA, native, bindings)
    link = dict(schema=1, native_va=VA, compiled_va=at, size=SIZE, compiled_sha256=sha(code), native_sha256=sha(raw),
                instruction_sizes=[q.size for q in base.old.decode(code, at)], patches=patches, compiled_finally_handlers=[])
    assert base.replay_link(code, at, compiled, VA, link) == raw
    source = SOURCE.read_text(encoding='latin1').splitlines()
    where, = [i for i,line in enumerate(source,1) if line.startswith('function '+LABEL+'(')]
    assert any('glGetAttribLocationARB(Handle, PChar(name))' in line for line in source[where:where+4])
    block, = re.findall(r'(?is)Line numbers for C3GLContext\([^\n]+\).*?(?=\nLine numbers for |\Z)', text)
    codebase = compiled.OPTIONAL_HEADER.ImageBase+next(s.VirtualAddress for s in compiled.sections if s.Characteristics & 0x20)
    lines = sorted({int(n) for n,p in re.findall(r'(\d+)\s+0001:([0-9a-fA-F]{8})',block)
                    if at <= codebase+int(p,16) < at+SIZE})
    assert lines and all(where <= line <= where+4 for line in lines)
    end = VA+SIZE
    chunks = index['ranges'][str(VA)]['chunks']
    assert chunks == [dict(start=VA,end=end)]
    assert not any(q['va'] < end and VA < q['va']+q['size'] for item in [manifest['pascal'],*manifest['pascal_layers']]
                   if item.get('module') != MODULE for q in item['functions'])
    proof_path = (HERE/'proof.json').relative_to(ROOT).as_posix()
    assert all(q['va'] == VA and q['ranges'] == [[VA,end]] and proof_path in q['proof_sources']
               for q in ledger if any(lo < end and VA < hi for lo,hi in q['ranges']))
    row = dict(unit=UNIT,name=LABEL,map_symbol=SYMBOL,va=VA,size=SIZE,indexed_bytes=SIZE,
               instructions=len(link['instruction_sizes']),link_proof=link,baseline_sha256=sha(raw),
               file_offset=native.get_offset_from_rva(VA-manifest['image_base']))
    layer = dict(seed,module=MODULE,origin='recovered_pascal',claim='Typed OpenGL program attribute lookup.',functions=[row])
    body = dict(**link,va=VA, name=LABEL, symbol=SYMBOL, map_symbol=SYMBOL, code=code.hex(),native=raw.hex(),
                source_lines=lines,compiled_graph=base.graph(cg),native_graph=base.graph(ng),
                driver_slot=dict(lookup=lookup, compiled_slot=compiled_slot, references=slots), witnesses=neighbors,
                native_chunks=chunks,indexed_bytes=SIZE,outside_index_bytes=0,status='full_pascal_exact')
    doc = dict(module=MODULE,functions=[body],accepted_count=1,full_native_bytes=SIZE,indexed_bytes=SIZE,
               outside_index_bytes=0,sources={q['path']:q['sha256'] for q in seed['sources']},
               pins={k:v for k,v in pins.items() if k!='manifest_sha256'},source_edit_tested=False,runtime_tested=False)
    print(SYMBOL, SIZE, 'bytes verified', flush=True)
    return layer, doc


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    args = parser.parse_args()
    native,index,manifest,pins = base.old.p.inputs()
    before = inputs()
    layer,doc = recover(native,index,manifest,pins,ROOT/'.local'/('glattr-'+uuid4().hex[:6]))
    assert inputs() == before
    proof, inventory = HERE/'proof.json', HERE/'inputs-sha256.json'
    current = [q for q in manifest['pascal_layers'] if q.get('module') == MODULE]
    if args.install:
        assert not current and not proof.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT/'project.json').write_bytes(encode(manifest))
        proof.write_bytes(encode(doc))
        inventory.write_bytes(encode(before))
    else:
        assert current == [layer] and proof.read_bytes() == encode(doc) and inventory.read_bytes() == encode(before)


if __name__ == '__main__':
    main()
