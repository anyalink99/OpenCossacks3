"""Account for the proved Pascal string operands at physical offsets."""
from collections import defaultdict
from hashlib import sha256
import importlib.util
import json
from pathlib import Path


MODULE = 'pascal-string-operand-storage-20261122'
FIELD_MODULE = 'decomp/toolchain/c3/operand_storage_fields.py'
ROOT = Path(__file__).resolve().parents[3]


def digest(data):
    return sha256(data).hexdigest()


def owners(read, manifest, blob, *, module=MODULE):
    proof_path = f'decomp/experiments/{module}/proof.json'
    proof = json.loads(read(proof_path))
    if proof['module'] != module or digest(blob) != proof['image_sha256']:
        raise ValueError('Different Pascal operand baseline')
    for path, expected in proof['inputs'].items():
        if digest(read(path)) != expected:
            raise ValueError('Changed Pascal operand input: ' + path)
    spec = importlib.util.spec_from_file_location('_operand_storage_codec', ROOT / FIELD_MODULE)
    codec = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(codec)
    chunks = {row['source']: row for row in manifest['chunks'] if row.get('source_operand_proof') == module}
    if chunks.keys() != proof['operand_fields'].keys():
        raise ValueError('Different operand producers installed')
    objects = defaultdict(list)
    for row in proof['objects']:
        objects[row['chunk']].append(row)
    output = []
    for source, expected in proof['operand_fields'].items():
        chunk = chunks[source]
        codec.check(chunk)
        if chunk[codec.KEY] != expected:
            raise ValueError('Different installed Pascal operand fields')
        for obj, field in zip(objects[source],expected,strict=True):
            offset, size = obj['offset'], obj['size']
            encoded = codec.payload(field)
            if (obj['va'] != chunk['va'] + field['offset'] or offset != chunk['file_offset'] + field['offset']
                    or field['type'] != obj['type'] or field['text'] != obj['text'] or field['size'] != size
                    or len(encoded) != size or digest(encoded) != obj['sha256'] or blob[offset:offset+size] != encoded):
                raise ValueError('Different physical operand encoding or interval')
            output.append(dict(kind='source_owned_data', va=obj['va'], file_offset=offset, size=size,
                               symbol=obj['symbol'], source=obj['source'], route='mixed build', evidence=proof_path))
    if len(output) != len(proof['objects']) or sum(item['size'] for item in output) != proof['physical_bytes']:
        raise ValueError('Different Pascal operand byte union')
    return output
