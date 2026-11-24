"""Generate the typed SysUtils constants installed in the normal mixed build."""
from hashlib import sha256
import json
import struct

MODULE = 'delphi-sysutils-calendar-file-constants-20261124'
REPORT = f'decomp/experiments/{MODULE}/proof.json'
ASM = 'asm/delphi_sysutils_numeric_'
REC = 'decomp/recovered/'


def sha(data):
    return sha256(data).hexdigest()


def emit(table):
    symbol,va,width,values = (table[k] for k in ('symbol','va','width','values'))
    syntax = {1:('B','db'),2:('H','dw'),4:('I','dd')}
    fmt,op = syntax[width]
    data = struct.pack('<'+fmt*len(values),*values)
    assert len(data)==table['size']
    body = ', '.join(f'{v:#x}' for v in values)
    source = f'bits 32\n; {symbol}\n    {op} {body}\n'.encode('ascii')
    row = dict(source=f'{ASM}{va:08x}.asm',va=va,file_offset=table['file_offset'],size=len(data),
               source_sha256=sha(source),baseline_sha256=sha(data),instructions=0,
               reassembled_instructions=0,reassembled_bytes=0,opaque_instruction_bytes=0,fallbacks=[])
    return row,source,data


def owners(read, manifest, blob):
    proof = json.loads(read(REPORT))
    assert sha(blob)==proof['image_sha256']
    for path,expected in proof['inputs'].items():
        assert sha(read(path))==expected,path
    active = [r for r in manifest['chunks'] if r['source'].startswith(ASM)]
    output = []
    for table in proof['tables']:
        row,source,data = emit(table)
        assert row in active and read(REC+row['source'])==source
        start=row['file_offset']
        assert blob[start:start+len(data)]==data
        active.remove(row)
        output.append(dict(kind='source_owned_data',va=row['va'],file_offset=start,size=len(data),
                           symbol=table['symbol'], source=REC+proof['source'],
                           route='mixed build',evidence=REPORT))
    assert not active and sum(r['size'] for r in output)==proof['physical_bytes']==84
    assert proof['substitution']['inverted_bytes']==84
    return output
