"""Generate module resource bindings and retain the old assembly input for audit."""
from hashlib import sha256
import json
from pathlib import PurePosixPath
import re
import struct

MODULE = 'delphi-library-resource-table-storage-20261124'
REPORT = f'decomp/experiments/{MODULE}/proof.json'
RECOVERED = 'decomp/recovered/'
TAG = 'resource_import_table_proof'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)(\r?)$', re.M)


def digest(raw):
    return sha256(raw).hexdigest()


def source_name(previous):
    path = PurePosixPath(previous)
    return str(path.with_name(path.stem + '_library_resources.asm'))


def assembly_and_bytes(table):
    count = table['count']
    entries = table['entries']
    if count != len(entries) or table['size'] != 4 + 8 * count or count <= 0:
        raise ValueError('Different Delphi resource table extent')
    lines = [f"; {table['unit']}.{table['symbol']} resource initialization",
             f"    dd {count}"]
    base_name = 'resource_array_' + table['unit']
    names = {base_name: table['base']}
    fields = []
    payload = bytearray(struct.pack('<I', count))
    for position, entry in enumerate(entries):
        index = count - 1 - position
        offset = index * table['stride'] + table['member']
        label = entry['symbol']
        if (entry['index'] != index or entry['offset'] != offset
                or not re.fullmatch(r'[A-Za-z_]\w*', label)):
            raise ValueError('Different Pascal array element order')
        source = 'resource_' + label + ('_import' if table['indirect'] else '_descriptor')
        if source in names and names[source] != entry['native_source']:
            raise ValueError('Conflicting resource binding for ' + label)
        names[source] = entry['native_source']
        fields.append(f'    dd {base_name} + {offset}, {source}')
        payload.extend(struct.pack('<II', table['base'] + offset, names[source]))
    definitions = [f'{name} equ 0x{address:08x}' for name,address in names.items()]
    return [*definitions,*lines,*fields], bytes(payload)


def produce_chunk(previous, source, table):
    if digest(source) != previous['source_sha256']:
        raise ValueError('Original assembly source changed')
    left = table['va'] - previous['va']
    right = left + table['size']
    if not 0 <= left < right <= previous['size']:
        raise ValueError('Outside owning assembly chunk')
    selected = []
    for match in OPAQUE.finditer(source):
        at, absolute, size = [int(x,16) for x in match.groups()[:3]]
        if at < right and left < at+size:
            if not at <= left < right <= at+size or absolute != previous['file_offset']+at:
                raise ValueError('Resource table crosses an opaque producer boundary')
            selected.append((match,at,size))
    if len(selected) != 1:
        raise ValueError('Missing exclusive opaque ownership')
    match,at,size = selected[0]
    lines,payload = assembly_and_bytes(table)
    def opaque(start, end):
        return f"opaque {start:#x}, {previous['file_offset']+start:#x}, {end-start:#x}"
    if at < left:
        lines.insert(0,opaque(at,left))
    if right < at+size:
        lines.append(opaque(right,at+size))
    eol = b'\r\n' if match[4] else b'\n'
    body = eol.join(line.encode('ascii') for line in lines) + match[4]
    modified = source[:match.start()] + body + source[match.end():]
    row = dict(previous, source=source_name(previous['source']), source_sha256=digest(modified))
    row[TAG] = MODULE
    if digest(payload) != table['digest']:
        raise ValueError('Linked values differ from the compiled table')
    return row, modified, payload


def checked(read, manifest):
    proof = json.loads(read(REPORT))
    named = [r for r in manifest['chunks'] if r.get(TAG) == MODULE]
    if len(named) != len(proof['tables']) or len(named) != 3:
        raise ValueError('Different installed resource table set')
    for path,expected in proof['inputs'].items():
        if digest(read(path)) != expected:
            raise ValueError('Changed resource table proof input: '+path)
    for table in proof['tables']:
        previous = table['previous_chunk']
        row,source,payload = produce_chunk(previous, read(RECOVERED+previous['source']), table)
        if row not in named or read(RECOVERED+row['source']) != source:
            raise ValueError('Changed assembly outside the proved opaque replacement')
        yield table,previous,row,payload


def prior_manifest(read, manifest):
    old = {row['source']:previous for _,previous,row,_ in checked(read,manifest)}
    return dict(manifest,chunks=[old.get(row['source'],row) for row in manifest['chunks']])


def owners(read, manifest, blob):
    proof = json.loads(read(REPORT))
    if digest(blob) != proof['image_sha256']:
        raise ValueError('Different native image')
    output = []
    for table,previous,row,payload in checked(read,manifest):
        va = table['va']
        start = previous['file_offset'] + va - previous['va']
        size = len(payload)
        if blob[start:start+size] != payload:
            raise ValueError('Resource bindings differ from the original fixed-address layout')
        output.append(dict(kind='source_owned_data',va=va,file_offset=start,size=size,
                           symbol=table['unit']+'.'+table['symbol']+' resource imports',
                           source=RECOVERED+table['source'],route='mixed build',evidence=REPORT))
    if sum(row['size'] for row in output) != proof['physical_bytes']:
        raise ValueError('Different unique table data count')
    return output
