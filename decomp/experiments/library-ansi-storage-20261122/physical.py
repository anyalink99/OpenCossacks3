"""Account for freshly compiled library strings in the physical image inventory."""
from collections import defaultdict
from hashlib import sha256
import json
import struct


MODULE = 'library-ansi-storage-20261122'
PROOF = f'decomp/experiments/{MODULE}/proof.json'


def digest(data):
    return sha256(data).hexdigest()


def configured_chunks(manifest, proof):
    rows = {row['source']: row for row in manifest['chunks'] if row.get('source_string_proof') == MODULE}
    if rows.keys() != proof['chunks'].keys():
        raise ValueError('Different source-owned library string chunks')
    for source, group in proof['chunks'].items():
        fields = sorted(group['previous_source_fields'] + group['source_fields'], key=lambda row: row['offset'])
        if (rows[source]['source_strings'] != fields
                or any(a['offset'] + a['size'] > b['offset'] for a, b in zip(fields, fields[1:]))):
            raise ValueError('Different installed string fields in ' + source)
    return rows


def prior_manifest(read, manifest):
    proof = json.loads(read(PROOF))
    configured = configured_chunks(manifest, proof)
    chunks = [dict(row, source_strings=proof['chunks'][row['source']]['previous_source_fields'])
              if row['source'] in configured else row for row in manifest['chunks']]
    return dict(manifest, chunks=chunks)


def owners(read, manifest, blob):
    proof = json.loads(read(PROOF))
    if proof['module'] != MODULE or digest(blob) != proof['image_sha256']:
        raise ValueError('Different library string baseline')
    for path, expected in proof['inputs'].items():
        if digest(read(path)) != expected:
            raise ValueError('Changed library string input: ' + path)
    chunks = configured_chunks(manifest, proof)
    by_chunk = defaultdict(list)
    for row in proof['objects']:
        by_chunk[row['chunk']].append(row)
    result = []
    for source, group in proof['chunks'].items():
        chunk = chunks[source]
        for row, field in zip(by_chunk[source], group['source_fields'], strict=True):
            lo, size = row['offset'], row['size']
            text = row['text'].encode('ascii')
            payload = struct.pack('<iI', -1, len(text)) + text + b'\0'
            if (field['type'] != 'AnsiString' or field['text'] != row['text']
                    or size != field['size'] or size != len(payload)
                    or lo != chunk['file_offset'] + field['offset'] or row['va'] != chunk['va'] + field['offset']
                    or digest(payload) != row['sha256'] or blob[lo:lo+size] != payload):
                raise ValueError('Different physical library string address or contents')
            result.append(dict(kind='source_owned_data', va=row['va'], file_offset=lo, size=size,
                               symbol=row['symbol'], source=row['source'], route='mixed build', evidence=PROOF))
    if sum(row['size'] for row in result) != proof['physical_bytes']:
        raise ValueError('Different physical library string total')
    return result
