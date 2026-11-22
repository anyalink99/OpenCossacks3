"""Physical owners of three Delphi panel and dialog ordinal tables."""
from hashlib import sha256
import json
import struct


BASE = 'decomp/experiments/delphi-dialogs-panel-data-20261122/'
RECOVERED = 'decomp/recovered/'
PREFIX = 'asm/delphi_dialogs_panel_data_'
TOTAL = 64


def digest(raw):
    return sha256(raw).hexdigest()


def payload(values):
    return struct.pack('<' + 'I'*len(values), *values)


def assembly(symbol, names, values):
    lines = ['bits 32', f'; {symbol}: compiled ordinal data']
    lines.extend(f'    dd 0x{value:08x} ; {name}' for name, value in zip(names, values))
    return ('\n'.join(lines) + '\n').encode('ascii')


def owners(read, manifest, blob):
    proof = json.loads(read(BASE+'proof.json'))
    if (digest(blob) != proof['image_sha256'] or proof['physical_bytes'] != TOTAL
            or proof['poison']['restored_byte_count'] != TOTAL
            or proof['poison']['restored_template_sha256'] != manifest['opaque_sha256']):
        raise ValueError('Different Delphi ordinal table image or poison result')
    for path, pin in proof['inputs'].items():
        if digest(read(path)) != pin:
            raise ValueError('Changed Delphi ordinal table input: ' + path)
    chunks = [row for row in manifest['chunks'] if row['source'].startswith(PREFIX)]
    if chunks != [item['interval'] for item in proof['tables']]:
        raise ValueError('Different installed Delphi ordinal tables')
    result = []
    last = 0
    for table in proof['tables']:
        row = table['interval']
        lo, size = row['file_offset'], row['size']
        generated = assembly(table['symbol'], table['member_names'], table['values'])
        data = payload(table['values'])
        if (not last <= lo or len(data) != size or blob[lo:lo+size] != data
                or row['source_sha256'] != digest(generated) or row['baseline_sha256'] != digest(data)
                or read(RECOVERED+row['source']) != generated):
            raise ValueError('Different Delphi ordinal table producer')
        result.append(dict(kind='source_owned_data', file_offset=lo, va=row['va'], size=size,
            symbol=table['symbol'], source=table['source'], route='mixed build', evidence=BASE+'proof.json'))
        last = lo + size
    if sum(row['size'] for row in result) != TOTAL:
        raise ValueError('Different Delphi ordinal table size')
    return result
