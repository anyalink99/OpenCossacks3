"""Source-owned GL entry point names from the two certified Pascal registrars."""
import importlib.util
import json
from pathlib import Path
import re

MODULE = 'opengl-loader-export-storage-20261124'
BASE = 'decomp/experiments/'+MODULE+'/'
SOURCE = 'decomp/recovered/pascal-opengl/C3GLProcedures.pas'
CODE_PROOF = 'decomp/experiments/opengl-loader-57/proof.json'
STEAM = 'decomp/experiments/steamwrap-export-storage-20261124/physical.py'
ROOT = Path(__file__).resolve().parents[3]
spec = importlib.util.spec_from_file_location('_certified_export_chunks', ROOT/STEAM)
chunks = importlib.util.module_from_spec(spec)
spec.loader.exec_module(chunks)
require, digest, REC = chunks.require, chunks.digest, chunks.REC


def slots_from_pascal(read, manifest, blob, chunk):
    """Match source order to both frozen registries and installed relocation fields."""
    proof = json.loads(read(CODE_PROOF))
    source = read(SOURCE)
    require(digest(source) == proof['sources']['pascal-opengl/C3GLProcedures.pas'], 'GL source changed')
    implementation = source.decode('ascii').split('\nimplementation', 1)[1]
    layer, = [q for q in manifest['pascal_layers'] if q.get('module') == 'opengl-loader-57']
    installed = {q['map_symbol']: q for q in layer['functions']}
    declarations = re.compile(r"(\w+)\s*:=\s*GLGetProcAddress\('([A-Za-z_][A-Za-z_0-9]*)'\)", re.I)
    slots = {}
    consumers = []
    for method in ('ReadExtensions', 'ReadWGLExtensions'):
        symbol = 'C3GLProcedures.' + method
        row, = [f for f in proof['functions'] if f['map_symbol'] == symbol]
        native, compiled = row['native_graph']['registry'], row['graph']['registry']
        body = installed[symbol]
        require(row['native_sha256'] == body['baseline_sha256'] and row['patches'] == body['link_proof']['patches'],
                'Installed GL loader differs from its receipt')
        raw = blob[body['file_offset']:body['file_offset']+body['size']]
        require(digest(raw) == row['native_sha256'], 'Different native GL loader')
        bindings = {q['offset']: q for q in row['patches']}
        code = implementation.split('procedure '+method+';', 1)[1]
        code = re.split(r'(?im)^\s*(?:procedure|function)\s+', code, maxsplit=1)[0]
        names = declarations.findall(code)
        require(len(names) == len(compiled) == len(native) == row['native_graph']['lookups'], 'Lookup count differs')
        lookup_sites = [p for p in row['patches'] if p['width'] == 4 and p['kind'] == 'relative_branch'
                        and p['native_target'] == 0x4B02FC]
        require(len(lookup_sites) == len(names), 'Wrong GLGetProcAddress call count')
        for (dest, name), before, after, call in zip(names, compiled, native, lookup_sites, strict=True):
            require((dest, name) == (before['symbol'], before['name']) == (after['symbol'], after['name']),
                    'Wrong GL source-to-registry mapping')
            offset = call['offset']-6
            literal, store = bindings[offset+1], bindings[offset+11]
            require(raw[offset:offset+1] == b'\xb8' and raw[offset+5:offset+6] == b'\xe8'
                    and raw[offset+10:offset+11] == b'\xa3'
                    and (literal['native_target'], literal['compiled_target']) == (after['literal'], before['literal'])
                    and (store['native_target'], store['compiled_target']) == (after['slot'], before['slot']),
                    'Wrong relocated GL lookup operands')
            va = after['literal']
            size = len(name)+1
            local = va-chunk['va']
            require(0 <= local and local+size <= chunk['size'], 'GL field exceeds chunk')
            off = chunk['file_offset']+local
            require(blob[off:off+size] == name.encode('ascii')+bytes(1), 'GL export or terminator differs')
            slot = dict(va=va, size=size, file_offset=off, name=name)
            require(slots.setdefault(va, slot) == slot, 'Conflicting aliases')
            consumers.append(dict(va=va, owner=body['va'], operand=offset+1, symbol=dest))
    ordered = sorted(slots.values(), key=lambda s:s['va'])
    require(len(ordered) == 1140 and len(consumers) == 1142
            and all(a['va']+a['size'] <= b['va'] for a,b in zip(ordered,ordered[1:])), 'GL storage overlap')
    return ordered, consumers


def render(template, chunk, slots):
    result = []
    emitted = []
    for line in template.decode('ascii').splitlines():
        match = chunks.OPAQUE.fullmatch(line)
        if not match:
            result.append(line)
            continue
        sub, off, length = [int(x,16) for x in match.groups()]
        require(off == chunk['file_offset']+sub, 'Wrong opaque file offset')
        start = chunk['va']+sub
        end = start+length
        selected = [s for s in slots if start <= s['va'] < end]
        if not selected:
            result.append(line)
            continue
        cursor = start
        def retain(a,b):
            if a < b:
                result.append(f"opaque {a-chunk['va']:#x}, {off+a-start:#x}, {b-a:#x}")
        for s in selected:
            require(cursor <= s['va'] and s['va']+s['size'] <= end, 'GL name crosses opaque boundary')
            retain(cursor,s['va'])
            result.append(f"    db '{s['name']}', 0")
            emitted.append(s['va'])
            cursor = s['va']+s['size']
        retain(cursor,end)
    require(emitted == [s['va'] for s in slots], 'Incomplete GL producer')
    return ('\n'.join(result)+'\n').encode('ascii')


def prior_manifest(read, manifest):
    return chunks.previous_manifest(read, manifest, json.loads(read(BASE+'proof.json')))


def owners(read, manifest, blob):
    proof = json.loads(read(BASE+'proof.json'))
    require(proof['module'] == MODULE and digest(blob) == proof['reference_sha256'], 'Wrong GL image')
    for path, expected in proof['inputs'].items():
        require(digest(read(path)) == expected, 'Wrong GL storage input: '+path)
    chunks.previous_manifest(read, manifest, proof)
    pair, = proof['chunks']
    old, new = pair['old'], pair['new']
    slots, consumers = slots_from_pascal(read, manifest, blob, old)
    require(slots == proof['slots'] and consumers == proof['consumers'], 'Different GL bindings')
    require(render(read(REC+old['source']), old, slots) == read(REC+new['source']), 'Wrong GL producer')
    require(sum(s['size'] for s in slots) == proof['physical_bytes'], 'Different GL union')
    return [dict(kind='source_owned_data', va=s['va'], file_offset=s['file_offset'], size=s['size'],
                 symbol=s['name'], source=SOURCE, route='mixed build', evidence=BASE+'proof.json') for s in slots]
