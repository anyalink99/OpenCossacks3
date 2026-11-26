"""Second batch: installed Delphi literal objects identified by source expression and compiled relocation."""
from collections import defaultdict
from hashlib import sha256
import json
import re
import struct


MODULE = 'installed-ansi-literals-2-20261126'
BASE = 'decomp/experiments/' + MODULE + '/'
REC = 'decomp/recovered/'
MARKER = 'installed_ansi_literal2_proof'
TOKEN = re.compile(rb"'(?:[^'\r\n]|'')*'|\{[^}]*\}|\(\*.*?\*\)|//[^\r\n]*|#(?:\$[0-9a-fA-F]+|[0-9]+)|\s+|\+|.", re.S)
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)


def require(ok, message):
    if not ok:
        raise ValueError(message)


def digest(data):
    return sha256(data).hexdigest()


def record(text):
    return struct.pack('<iI', -1, len(text)) + text + bytes(1)


def expressions(source):
    """Read Pascal quotes, escaped quotes and adjacent character codes; skip comments."""
    chunks = []
    plus = False
    for token in TOKEN.findall(source):
        if token.isspace() or token.startswith((b'{', b'(*', b'//')):
            continue
        if token.startswith(b"'"):
            value = token[1:-1].replace(b"''", b"'")
        elif token.startswith(b'#') and len(token) > 1:
            value = int(token[2:], 16) if token[1:2] == b'$' else int(token[1:])
            value = bytes([value]) if value < 256 else b'\xff'
        elif token == b'+' and chunks and not plus:
            plus = True
            continue
        else:
            if chunks:
                yield b''.join(chunks)
            chunks = []
            plus = False
            continue
        chunks.append(value)
        plus = False
    if chunks:
        yield b''.join(chunks)


def prior_manifest(read, manifest):
    proof = json.loads(read(BASE+'proof.json'))
    migrations = {p['new']['source']: p for p in proof['chunks']}
    seen = set()
    rows = []
    for row in manifest['chunks']:
        if row.get(MARKER) != MODULE:
            rows.append(row)
            continue
        migration = migrations[row['source']]
        require(row == migration['new'] and row['source'] not in seen, 'Different installed literal chunk')
        old = migration['old']
        unchanged = lambda c: {k:v for k,v in c.items() if k not in (MARKER,'source_strings')}
        require(unchanged(old) == unchanged(row) and MARKER not in old, 'Different predecessor fields')
        rows.append(old)
        seen.add(row['source'])
    require(seen == migrations.keys(), 'Incomplete literal storage transition')
    return dict(manifest, chunks=rows)


def fields(read, manifest, blob, cases):
    chunks = {q['source']: q for q in manifest['chunks']}
    layers = {q.get('module'): q for q in manifest['pascal_layers']}
    functions = {q['va']:q for layer in manifest['pascal_layers'] for q in layer['functions']}
    ledger = {q['va']:q for q in json.loads(read('recovery/accepted.json'))['functions']}
    files, literals, receipts, assemblies = {}, {}, {}, {}
    by_chunk = defaultdict(list)
    objects = []
    last_end = 0
    for case in cases:
        va, size = case['va'], case['size']
        require(va >= last_end and size >= 10, 'Overlapping or empty Pascal literal')
        last_end = va + size
        layer = layers[case['module']]
        caller = functions[case['body']]
        key = case['source']
        if key not in files:
            raw = read(REC+key)
            require(digest(raw) == case['source_sha256'], 'Changed Pascal input: '+key)
            files[key] = {digest(record(t)):t for t in expressions(raw) if t and t.isascii()}
        require(any(s['path'] == key and s['sha256'] == case['source_sha256'] for s in layer['sources'])
                and caller in layer['functions'], 'Wrong installed source owner')
        body = blob[caller['file_offset']:caller['file_offset']+caller['size']]
        require(digest(body) == caller['baseline_sha256'], 'Different consuming body')
        receipt = caller['link_proof']
        patch, = [p for p in receipt['patches'] if p['offset'] == case['field']]
        require(patch['width'] == 4 and not patch['relative'] and patch['compiled_target'] == case['compiled']
                and patch['native_target'] == va+8 and body[case['field']:case['field']+4] == (va+8).to_bytes(4,'little'),
                'Different consumer relocation binding')
        sha = case['record_sha256']
        text = files[key][sha]
        encoded = record(text)
        if case['kind'] == 'immortal':
            dep = patch['dependency']
            require(patch['evidence'] == 'immortal_ansi_string_'+sha and dep['sha256'] == sha
                    and dep['size'] == size and dep['va'] in (va,case['compiled']-8), 'Wrong immutable-string receipt')
        else:
            require(case['kind'] == 'compiled_binding' and patch['evidence'] == 'pinned_symbol_binding',
                    'Unsupported literal evidence')
            proof_path = 'decomp/experiments/'+case['module']+'/proof.json'
            require(proof_path in ledger[case['body']]['proof_sources'], 'Caller has no accepted literal proof')
            if proof_path not in literals:
                p = json.loads(read(proof_path))
                literals[proof_path] = {(s['compiled_va'],s['native_va']):s['record_sha256'] for s in p['literal_bindings']}
                receipts[proof_path] = {s['va']:(s['native_sha256'],s['compiled_sha256'],s['patches']) for s in p['functions']}
            require(literals[proof_path][case['compiled'],va+8] == sha and
                    receipts[proof_path][case['body']] == (caller['baseline_sha256'],receipt['compiled_sha256'],receipt['patches']),
                    'Different historical compiled literal or body receipt')
        require(case['body'] in ledger and any(lo <= case['body']+case['field']
                and case['body']+case['field']+4 <= hi for lo,hi in ledger[case['body']]['ranges']), 'Consumer outside ledger')
        chunk = chunks[case['chunk']]
        local = va - chunk['va']
        offset = chunk['file_offset']+local
        require(local >= 0 and local+size <= chunk['size'] and len(encoded) == size and blob[offset:offset+size] == encoded,
                'Pascal expression does not reproduce the complete native object')
        if case['chunk'] not in assemblies:
            asm = read(REC+case['chunk'])
            require(digest(asm) == chunk['source_sha256'], 'Wrong assembly producer')
            spans = []
            for a,b,n in OPAQUE.findall(asm):
                start, absolute, length = int(a,16),int(b,16),int(n,16)
                require(absolute == chunk['file_offset']+start, 'Incorrect opaque offset')
                spans.append((start,start+length))
            assemblies[case['chunk']] = spans
        require(any(lo <= local and local+size <= hi for lo,hi in assemblies[case['chunk']]), 'Unowned assembly input')
        field = dict(type='AnsiString', offset=local, size=size, text=text.decode('ascii'))
        by_chunk[case['chunk']].append(field)
        objects.append(dict(kind='source_owned_data', va=va, file_offset=offset, size=size, symbol=caller['map_symbol'],
                            source=REC+key, route='mixed build', evidence=BASE+'proof.json'))
    return by_chunk,objects


def migrate(old, new_fields):
    require(MARKER not in old and not old.get('source_string_proof'), 'Unexpected string migration layer')
    combined = sorted([*old.get('source_strings', []), *new_fields],key=lambda f:f['offset'])
    require(all(a['offset']+a['size'] <= b['offset'] for a,b in zip(combined,combined[1:])), 'Duplicate source field')
    return dict(old, source_strings=combined, installed_ansi_literal2_proof=MODULE)


def owners(read, manifest, blob):
    proof = json.loads(read(BASE+'proof.json'))
    require(proof['module'] == MODULE and digest(blob) == proof['reference_sha256'], 'Wrong Pascal literal baseline')
    for path, sha in proof['inputs'].items():
        require(digest(read(path)) == sha, 'Different literal proof input: '+path)
    previous = prior_manifest(read, manifest)
    by_chunk, result = fields(read, previous, blob, json.loads(read(BASE+'cases.json')))
    for migration in proof['chunks']:
        old = migration['old']
        require(migrate(old,by_chunk.pop(old['source'])) == migration['new'], 'Different generated Pascal strings')
    require(not by_chunk and len(result)==proof['field_count']
            and sum(s['size'] for s in result)==proof['physical_bytes'], 'Incomplete Pascal source union')
    return result
