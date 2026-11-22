"""Account for the SynEdit names installed by the mixed-image string emitter."""
from hashlib import sha256
import json
import struct


MODULE = 'synedit-command-name-storage-20261122'
PROOF = f'decomp/experiments/{MODULE}/proof.json'


def digest(value):
    return sha256(value).hexdigest()


def installed_chunk(manifest, proof):
    chunk, = [row for row in manifest['chunks'] if row.get('source_string_proof') == MODULE]
    combined = sorted(proof['previous_source_fields'] + proof['source_fields'], key=lambda row: row['offset'])
    if (chunk['source'] != proof['producer'] or chunk['source_strings'] != combined
            or any(a['offset'] + a['size'] > b['offset'] for a, b in zip(combined, combined[1:]))):
        raise ValueError('Different installed SynEdit string producer')
    return chunk


def prior_manifest(read, manifest):
    proof = json.loads(read(PROOF))
    installed = installed_chunk(manifest, proof)
    chunks = [dict(row, source_strings=proof['previous_source_fields']) if row is installed else row
              for row in manifest['chunks']]
    return dict(manifest, chunks=chunks)


def owners(read, manifest, blob):
    proof = json.loads(read(PROOF))
    if proof['module'] != MODULE or digest(blob) != proof['image_sha256']:
        raise ValueError('Different SynEdit command-name baseline')
    for path, expected in proof['inputs'].items():
        if digest(read(path)) != expected:
            raise ValueError('Changed SynEdit command-name input: ' + path)
    chunk = installed_chunk(manifest, proof)
    result = []
    slots = set()
    for row, field in zip(proof['objects'], proof['source_fields'], strict=True):
        slot = row['array_slot']
        slots.add(slot)
        offset, size = row['offset'], row['size']
        text = field['text'].encode('ascii')
        payload = struct.pack('<iI', -1, len(text)) + text + b'\0'
        value, pointer = struct.unpack_from('<iI', blob, proof['native_array_offset'] + 8 * slot)
        if (row['va'] != chunk['va'] + field['offset'] or offset != chunk['file_offset'] + field['offset']
                or row['native_pointer_cell'] != proof['native_array'] + 8 * slot + 4
                or not 0 <= slot < 101 or (value, pointer) != (row['value'], row['va'] + 8)
                or row['text'] != field['text'] or field['type'] != 'AnsiString' or size != field['size']
                or size != len(payload) or blob[offset:offset + size] != payload or digest(payload) != row['sha256']):
            raise ValueError('Different verified SynEdit command-name slot')
        result.append(dict(kind='source_owned_data', va=row['va'], file_offset=offset, size=size,
                           symbol=proof['consumer'], source=proof['source'], route='mixed build', evidence=PROOF))
    if len(result) != 101 or slots != set(range(101)) or sum(row['size'] for row in result) != proof['physical_bytes']:
        raise ValueError('Different verified SynEdit command-name union')
    return result
