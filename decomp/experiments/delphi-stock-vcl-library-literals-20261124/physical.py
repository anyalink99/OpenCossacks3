"""Account for the installed stock Delphi stock Delphi library literals."""
from hashlib import sha256
import json
import struct

MODULE = 'delphi-stock-vcl-library-literals-20261124'
REPORT = f'decomp/experiments/{MODULE}/proof.json'
TAG = 'source_stock_vcl_literal_proof'


def digest(data):
    return sha256(data).hexdigest()


def prior_manifest(read, manifest):
    groups = json.loads(read(REPORT))['groups']
    rows = []
    for chunk in manifest['chunks']:
        before = dict(chunk)
        if before.get(TAG) == MODULE:
            owned = groups[chunk['source']]
            assert all(f in before['source_operand_fields'] for f in owned)
            fields = [f for f in before['source_operand_fields'] if f not in owned]
            del before[TAG], before['source_operand_fields']
            if fields:
                before['source_operand_fields'] = fields
        rows.append(before)
    return dict(manifest, chunks=rows)


def owners(read, manifest, blob):
    proof = json.loads(read(REPORT))
    assert proof['module'] == MODULE and digest(blob) == proof['image_sha256']
    for path, expected in proof['inputs'].items():
        assert digest(read(path)) == expected, path
    active = {row['source']: row for row in manifest['chunks'] if row.get(TAG) == MODULE}
    assert active.keys() == proof['groups'].keys()
    output = []
    for obj in proof['objects']:
        chunk = active[obj['chunk']]
        field = obj['field']
        assert field in chunk['source_operand_fields'] and field in proof['groups'][obj['chunk']]
        payload = field['text'].encode('ascii')
        header = struct.pack('<iI', -1, len(payload)) if field['type'] == 'AnsiString' else b''
        expected = header + payload + b'\0'
        offset = chunk['file_offset'] + field['offset']
        assert field['type'] in ('AnsiString', 'PAnsiChar') and field['text'] == obj['text']
        assert offset == obj['file_offset'] and chunk['va'] + field['offset'] == obj['va']
        assert len(expected) == obj['size'] == field['size']
        assert blob[offset:offset + len(expected)] == expected
        output.append(dict(kind='source_owned_data', va=obj['va'], file_offset=offset, size=len(expected),
                           symbol=obj['symbol'], source=obj['source'], route='mixed build', evidence=REPORT))
    spans = sorted((r['file_offset'], r['file_offset'] + r['size']) for r in output)
    assert all(a[1] <= b[0] for a, b in zip(spans, spans[1:]))
    assert len(output) == 74
    assert sum(r['size'] for r in output) == proof['physical_bytes'] == proof['substitution']['inverted_bytes'] == 1341
    return output
