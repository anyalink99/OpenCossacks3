"""Register the independently generated ExtCtrls initial color table."""
from hashlib import sha256
import json
import struct


BASE = 'decomp/experiments/delphi-extctrls-color-storage-20261122/'
RECOVERED = 'decomp/recovered/'
ASSEMBLY = 'asm/delphi_extctrls_color_table_008f36b0.asm'
VA = 0x8F36B0
OFFSET = 0x4F28B0
SIZE = 47 * 8


def digest(raw):
    return sha256(raw).hexdigest()


def assembly(entries):
    lines = ['bits 32', '; ExtCtrls.ColorToPretyName compiled from Delphi source']
    for item in entries:
        lines.append(f"    dd 0x{item['value']:08x}, 0 ; {item['color']}, {item['resource']}")
    return ('\n'.join(lines) + '\n').encode('ascii')


def payload(entries):
    return b''.join(struct.pack('<II', item['value'], 0) for item in entries)


def owners(read, manifest, blob):
    proof = json.loads(read(BASE + 'proof.json'))
    row, = [r for r in manifest['chunks'] if r['source'] == ASSEMBLY]
    data = payload(proof['members'])
    asm = assembly(proof['members'])
    if (digest(blob) != proof['image_sha256'] or proof['interval'] != row
            or (row['va'], row['file_offset'], row['size']) != (VA, OFFSET, SIZE)
            or len(proof['members']) != 47 or proof['physical_bytes'] != SIZE
            or len(data) != SIZE or blob[OFFSET:OFFSET + SIZE] != data
            or row['baseline_sha256'] != digest(data)
            or row['source_sha256'] != digest(asm) or read(RECOVERED + ASSEMBLY) != asm
            or proof['poison']['restored_template_sha256'] != manifest['opaque_sha256']
            or proof['poison']['restored_byte_count'] != SIZE):
        raise ValueError('Different ExtCtrls color table ownership or source producer')
    for path, expected in proof['inputs'].items():
        if digest(read(path)) != expected:
            raise ValueError('Changed ExtCtrls color storage input: ' + path)
    return [dict(kind='source_owned_data', va=VA, size=SIZE, file_offset=OFFSET,
                 symbol='ExtCtrls.ColorToPretyName', source=proof['source'], route='mixed build',
                 evidence=BASE + 'proof.json')]
