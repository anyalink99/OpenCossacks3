"""Render initialized Delphi arrays, preserving their fixed-address data ownership."""
import hashlib
import json
import re
import struct

MODULE = 'delphi-sysutils-and-buttons-initial-arrays-20261124'
REPORT = f'decomp/experiments/{MODULE}/proof.json'
RECOVERED = 'decomp/recovered/'
ASM = 'asm/delphi_rtl_initial_array_'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def artifact(table):
    symbol = table['symbol']
    assert re.fullmatch(r'\w+\.\w+',symbol)
    va,values = table['va'],table['values']
    data = b''.join(struct.pack('<I',n) for n in values)
    assert len(data) == table['size'] and len(values)==len(table['resources'])
    lines = ['bits 32', '; '+symbol]
    for value, label in zip(values,table['resources'],strict=True):
        assert label is None or re.fullmatch(r'\w+',label)
        lines.append(f'    dd {value:#010x}' + (f' ; {label}' if label else ''))
    text = ('\n'.join(lines)+'\n').encode('ascii')
    chunk = dict(source=f'{ASM}{va:08x}.asm',va=va,file_offset=table['file_offset'],
                 size=len(data), source_sha256=sha(text), baseline_sha256=sha(data),
                 instructions=0,reassembled_instructions=0,reassembled_bytes=0,
                 opaque_instruction_bytes=0,fallbacks=[])
    return chunk,text,data


def owners(read, manifest, blob):
    proof = json.loads(read(REPORT))
    assert sha(blob)==proof['image_sha256']
    for path, expected in proof['inputs'].items():
        assert sha(read(path))==expected,path
    actual = [r for r in manifest['chunks'] if r['source'].startswith(ASM)]
    items = []
    for table in proof['tables']:
        row, text, data = artifact(table)
        a,b = row['file_offset'],row['file_offset']+row['size']
        assert row in actual and read(RECOVERED+row['source'])==text and blob[a:b]==data
        actual.remove(row)
        items.append(dict(kind='source_owned_data',va=row['va'],file_offset=a,size=b-a,
                          symbol=table['symbol'],source=RECOVERED+table['source'],
                          route='mixed build',evidence=REPORT))
    assert not actual and sum(i['size'] for i in items)==proof['physical_bytes']==444
    assert proof['substitution']['inverted_bytes']==444
    return items
