"""Register the Delphi managed-string pointer storage in the physical inventory."""
from hashlib import sha256
import json
import struct


BASE = 'decomp/experiments/delphi-managed-string-storage-20261122/'
RECOVERED = 'decomp/recovered/'
PREFIX = 'asm/delphi_managed_string_storage_'


def digest(raw):
    return sha256(raw).hexdigest()


def addresses(anchor, strings):
    result = []
    for value in strings:
        result.append(anchor)
        serialized = len(value.encode('ascii')) + 9
        anchor += (serialized + 3) & ~3
    return result


def payload(anchor, strings):
    return b''.join(struct.pack('<I', at) for at in addresses(anchor, strings))


def assembly(symbol, anchor, strings):
    values = ['bits 32', f'; {symbol}: Delphi AnsiString payload addresses']
    values.extend(f'    dd 0x{address:08x} ; {value}' for address, value in zip(addresses(anchor, strings), strings))
    return ('\n'.join(values) + '\n').encode('ascii')


def owners(read, manifest, blob):
    proof = json.loads(read(BASE + 'proof.json'))
    if (digest(blob) != proof['image_sha256'] or proof['poison']['restored_template_sha256'] != manifest['opaque_sha256']
            or not proof['physical_bytes'] == proof['poison']['restored_byte_count'] == 112):
        raise ValueError('Different managed string image or template challenge')
    for path, expected in proof['inputs'].items():
        if digest(read(path)) != expected:
            raise ValueError('Changed managed string ownership input: ' + path)
    chunks = [row for row in manifest['chunks'] if row['source'].startswith(PREFIX)]
    tables = proof['tables']
    if chunks != [table['interval'] for table in tables]:
        raise ValueError('Different managed string DATA producers')
    result = []
    last = 0
    for table in tables:
        row = table['interval']
        start = row['file_offset']
        size = row['size']
        asm = assembly(table['symbol'], table['literal_pool'], table['strings'])
        raw = payload(table['literal_pool'], table['strings'])
        if not last <= start or len(raw) != size or blob[start:start + size] != raw:
            raise ValueError('Different managed string DATA interval')
        if (digest(raw) != row['baseline_sha256'] or digest(asm) != row['source_sha256']
                or read(RECOVERED+row['source']) != asm):
            raise ValueError('Different managed string producer')
        result.append(dict(kind='source_owned_data', va=row['va'], size=size, file_offset=start,
                           symbol=table['symbol'], source=table['source'], route='mixed build',
                           evidence=BASE + 'proof.json'))
        last = start + size
    if sum(owner['size'] for owner in result) != proof['physical_bytes']:
        raise ValueError('Different managed string DATA union')
    return result
