"""Audit the installed RegExpr set and string spans without crediting other data."""
from hashlib import sha256
import json
from pathlib import Path
import struct
import sys


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
MODULE = HERE.name
REPORT = f'decomp/experiments/{MODULE}/proof.json'
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
from typed_opaque_fields import KEY, char_set_bytes


def sha(data):
    return sha256(data).hexdigest()


def owners(read, manifest, blob):
    proof = json.loads(read(REPORT))
    if sha(blob) != proof['image_sha256'] or proof['physical_bytes'] != 121:
        raise ValueError('Different typed data proof image or extent')
    for path, digest in proof['inputs'].items():
        if sha(read(path)) != digest:
            raise ValueError('Changed typed data proof input: ' + path)
    chunk, = [row for row in manifest['chunks'] if row.get('source_typed_proof') == MODULE]
    if chunk['source'] != proof['producer'] or chunk[KEY] != proof['source_fields']:
        raise ValueError('Different installed typed data placement')
    verified = []
    for field, item in zip(chunk[KEY], proof['objects'], strict=True):
        start, size = chunk['file_offset'] + field['offset'], field['size']
        address = chunk['va'] + field['offset']
        if field['type'] == 'ByteCharSet':
            data = char_set_bytes(field['ranges'])
            source = 'decomp/recovered/pascal-regex-first-set/RegExpr.pas'
            label = field['name']
        elif field['type'] == 'AnsiString':
            text = field['text'].encode('ascii')
            data = struct.pack('<iI', -1, len(text)) + text + b'\0'
            source = 'decomp/recovered/pascal-regex/RegExpr.pas'
            label = field['text']
        else:
            raise ValueError('Unreviewed Delphi data format')
        if ((address, start, size, field['type']) != (item['va'], item['offset'], item['size'], item['type'])
                or len(data) != size or sha(data) != item['sha256'] or data != blob[start:start + size]):
            raise ValueError('Different typed data object bytes')
        verified.append(dict(kind='source_owned_data', va=address, size=size, file_offset=start,
                             symbol=label, source=source, route='mixed build', evidence=REPORT))
    if sum(item['size'] for item in verified) != proof['physical_bytes']:
        raise ValueError('Typed data physical count differs')
    return verified
