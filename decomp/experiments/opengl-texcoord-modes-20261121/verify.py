"""Reproduce the remaining fixed OpenGL texture-coordinate dispatch modes."""
import argparse
import dataclasses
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
OLD = HERE.parent / 'opengl-loader-57'
SHARD = PROJECT / 'project-manifest/layers/0112-pascal-opengl.json'
SOURCE = PROJECT / 'pascal-opengl/C3XOpenGL.pas'
UNIT, MODULE = 'C3XOpenGL', HERE.name
SCOPES = {
    0x4BEBC8: ('xglMapTexCoordToSecond', 207, 0x4BEC98, '_Second'),
    0x4BEC98: ('xglMapTexCoordToDual', 207, 0x4BED68, '_Dual'),
    0x4BEF4C: ('xglMapTexCoordToArbitraryAdd', 17, 0x4BEF60, None),
}
ANCHORS = (0x4BEA50, 0x4BEB0C, 0x4BED68, 0x4BEEA8, 0x4BEF60)

spec = importlib.util.spec_from_file_location('_gl_texcoord_producer', OLD/'build.py')
old = importlib.util.module_from_spec(spec)
spec.loader.exec_module(old)
from address_link import image_bytes, prove_body, replay_link, sha
from graph_link import bounded_body, code_symbols


def read(path):
    return json.loads(path.read_bytes())


def encode(value):
    return (json.dumps(value, indent=2, sort_keys=True) + '\n').encode()


def inputs():
    inventory = OLD/'inputs-sha256.json'
    pinned = {}
    for relative, digest in read(inventory).items():
        path = (OLD/relative).resolve()
        assert sha(path.read_bytes()) == digest, relative
        pinned[path.relative_to(D).as_posix()] = digest
    pinned.update({path.relative_to(D).as_posix():sha(path.read_bytes())
                   for path in (inventory, SHARD, Path(__file__).resolve())})
    return pinned


def compiler(home, seed):
    home.mkdir()
    config = dict(seed)
    for key in ('compiler', 'library_directory'):
        config[key] = str((PROJECT / config[key]).resolve())
    for key in ('libraries', 'compiler_support'):
        config[key] = [dict(row, path=str((PROJECT / row['path']).resolve())) for row in config.get(key, [])]
    for row in seed['sources']:
        target = home / row['path']
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(PROJECT / row['path'], target)
        assert sha(target.read_bytes()) == row['sha256']
    compiled = old.carrier_compile.compile_carrier(home, config)
    text = (home / seed['source_directory'] / 'build/GLProbe.map').read_text()
    return compiled, text, old.b.b.b.map_entries(text, compiled)


def dispatch_bindings(seed, compiled, native, names, ledger, source):
    wanted = {}
    for label, _, _, mode in SCOPES.values():
        if mode is None:
            continue
        body = source.split('procedure ' + label + ';', 2)[-1].split('\nend;', 1)[0]
        pairs = re.findall(r'\b(xgl\w+)\s*:=\s*(\w+' + mode + r')\s*;', body)
        assert len(pairs) == 15 and len({slot for slot, _ in pairs}) == 15
        wanted[mode] = pairs
    callbacks = {UNIT + '.' + name for pairs in wanted.values() for _, name in pairs}
    bindings, witnesses = {}, {}
    for row in seed['functions']:
        va, name = row['va'], row['map_symbol']
        if va not in ANCHORS and name not in callbacks:
            continue
        at, size, proof = names[name], row['size'], row['link_proof']
        assert ledger[va]['ranges'] == [[va, va + size]]
        code, raw = image_bytes(compiled, at, size), image_bytes(native, va, size)
        assert sha(raw) == row['baseline_sha256']
        assert replay_link(code, at, compiled, va, proof) == raw
        assert bindings.setdefault(at, va) == va
        for operand in proof['patches']:
            if operand['evidence'] == 'pinned_symbol_binding':
                a, b = operand['compiled_target'], operand['native_target']
                assert bindings.setdefault(a, b) == b
        witnesses[va] = dict(symbol=name, compiled_va=at, native_va=va, size=size, native_sha256=sha(raw))
    assert set(ANCHORS) <= witnesses.keys()
    assert callbacks <= {row['symbol'] for row in witnesses.values()}
    return bindings, witnesses, wanted


def graph(value):
    return value if isinstance(value, dict) else [dataclasses.asdict(row) for row in value]


def source_lines(compiled, text, at, size):
    section, = re.findall(r'(?is)Line numbers for C3XOpenGL\([^\n]+\).*?(?=\nLine numbers for |\Z)', text)
    code = compiled.OPTIONAL_HEADER.ImageBase + next(s.VirtualAddress for s in compiled.sections if s.Characteristics & 0x20)
    return sorted({int(line) for line, off in re.findall(r'(\d+)\s+0001:([0-9a-fA-F]{8})', section)
                   if at <= code + int(off,16) < at + size})


def proof(native, index, manifest, binary_pins, home):
    seed, = [q for q in manifest['pascal_layers'] if q.get('module') == 'opengl-loader-57']
    compiled, text, entries = compiler(home, seed)
    names = {q['symbol']:q['address'] for q in entries}
    bounds = code_symbols(text, compiled, UNIT, allow_methods=True)
    source = SOURCE.read_text(encoding='latin1')
    raw_ledger = read(ROOT/'recovery/accepted.json')['functions']
    ledger = {q['va']:q for q in raw_ledger}
    bindings, witnesses, slots = dispatch_bindings(seed, compiled, native, names, ledger, source)
    occupied = [(q['va'],q['va']+q['size']) for l in [manifest['pascal'],*manifest['pascal_layers']]
                if l.get('module') != MODULE for q in l['functions']]
    layer = dict(seed, module=MODULE, claim='OpenGL second and dual texture dispatch and arbitrary mask addition.',
                 origin='recovered_pascal', functions=[])
    assert witnesses[0x4BEB0C]['native_va'] + witnesses[0x4BEB0C]['size'] == 0x4BEBC8
    assert names[UNIT+'.xglMapTexCoordToSecond'] == witnesses[0x4BEB0C]['compiled_va'] + witnesses[0x4BEB0C]['size']
    end_names = {va:row['symbol'] for va,row in witnesses.items()}
    end_names.update({va:UNIT+'.'+q[0] for va,q in SCOPES.items()})
    rows = []
    receipt = (HERE/'proof.json').relative_to(ROOT).as_posix()
    for va,(label,size,upper,mode) in SCOPES.items():
        symbol, end = UNIT+'.'+label, va+size
        ca, next_ca = names[symbol], names[end_names[upper]]
        assert [q['symbol'] for q in entries if q['address'] == ca and q['segment'] == 1] == [symbol]
        assert bounds[ca]['upper_bound'] == next_ca and next_ca-ca == upper-va
        code, cg = bounded_body(compiled, ca, next_ca, profile='recovery')
        raw, ng = bounded_body(native, va, upper, profile='recovery')
        assert len(code) == len(raw) == size
        patches = prove_body(code, ca, compiled, raw, va, native, bindings)
        dispatch = []
        if mode:
            by_native = {p['native_target']:p for p in patches if p['kind'] == 'image_immediate'}
            for slot,name in slots[mode]:
                cell, callback = names[UNIT+'.'+slot], names[UNIT+'.'+name]
                native_cell, native_callback = bindings[cell], bindings[callback]
                target = by_native[native_callback]
                access, = [p for p in patches if p['native_target'] == native_cell and p['offset'] == target['offset']-4]
                assert target['compiled_target'] == callback and access['compiled_target'] == cell
                dispatch.append(dict(slot=slot, native_slot=native_cell, callback=name, native_callback=native_callback))
        instructions = old.decode(code, ca)
        link = dict(schema=1, native_va=va, compiled_va=ca, size=size, compiled_sha256=sha(code), native_sha256=sha(raw),
                    instruction_sizes=[q.size for q in instructions], patches=patches, compiled_finally_handlers=[])
        assert replay_link(code, ca, compiled, va, link) == raw
        assert not any(lo < end and va < hi for lo,hi in occupied)
        assert all(q['va'] == va and q['ranges'] == [[va,end]] and receipt in q['proof_sources']
                   for q in raw_ledger if any(lo < end and va < hi for lo,hi in q['ranges']))
        chunks = index['ranges'].get(str(va),{}).get('chunks',[])
        assert all(va <= q['start'] < q['end'] <= end for q in chunks)
        assert not any(q['start'] < end and va < q['end'] for owner, ranges in index['ranges'].items()
                       if int(owner) != va for q in ranges['chunks'])
        indexed = sum(q['end']-q['start'] for q in chunks)
        text_lines = source.splitlines()
        declarations = [i for i,line in enumerate(text_lines, 1)
                        if re.match(r'^procedure '+label+r'\b', line)]
        assert len(declarations) == 2
        start = declarations[-1]
        stop = next(i for i,line in enumerate(text_lines, 1) if i > start and line == 'end;')
        lines = source_lines(compiled, text, ca, size)
        assert lines and all(start <= i <= stop for i in lines)
        assert not any(line.strip().casefold() == 'asm' for line in text_lines[start-1:stop])
        layer['functions'].append(dict(unit=UNIT, name=label, map_symbol=symbol, va=va, size=size,
                                       indexed_bytes=indexed, instructions=len(instructions), link_proof=link,
                                       baseline_sha256=sha(raw), file_offset=native.get_offset_from_rva(va-manifest['image_base'])))
        rows.append(dict(**link, va=va, name=label, map_symbol=symbol, symbol=symbol, code=code.hex(), native=raw.hex(),
                         native_graph=graph(ng), compiled_graph=graph(cg), declared_at=start, source_lines=lines, dispatch=dispatch,
                         indexed_bytes=indexed, outside_index_bytes=size-indexed, native_chunks=chunks,
                         status='full_pascal_exact'))
        print(symbol, size, 'bytes verified', flush=True)
    total, indexed = (sum(q[k] for q in rows) for k in ('size', 'indexed_bytes'))
    doc = dict(module=MODULE, functions=rows, accepted_count=len(rows), full_native_bytes=total, indexed_bytes=indexed,
               outside_index_bytes=total-indexed, dependencies=[witnesses[at] for at in sorted(witnesses)],
               sources={q['path']:q['sha256'] for q in seed['sources']},
               pins={k:v for k,v in binary_pins.items() if k != 'manifest_sha256'},
               source_edit_tested=False, runtime_tested=False)
    return layer, doc


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, binary_pins = old.p.inputs()
    pinned = inputs()
    layer, doc = proof(native, index, manifest, binary_pins, ROOT/'.local'/('glmap-'+uuid4().hex[:6]))
    assert pinned == inputs()
    saved, inventory = HERE/'proof.json', HERE/'inputs-sha256.json'
    current = [q for q in manifest['pascal_layers'] if q.get('module') == MODULE]
    if args.install:
        assert not current and not saved.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT/'project.json').write_bytes(encode(manifest))
        saved.write_bytes(encode(doc))
        inventory.write_bytes(encode(pinned))
    else:
        assert current == [layer] and saved.read_bytes() == encode(doc) and inventory.read_bytes() == encode(pinned)


if __name__ == '__main__':
    main()
