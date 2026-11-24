"""Render the fixed SysUtils loader tables without reading their original payload."""
import hashlib
import json
from pathlib import PurePosixPath
import re
import struct

MODULE = 'delphi-sysutils-resource-import-storage-20261124'
REPORT = f'decomp/experiments/{MODULE}/proof.json'
REC = 'decomp/recovered/'
TAG = 'resource_import_table_proof'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)(\r?)$', re.M)


def sha(payload):
    return hashlib.sha256(payload).hexdigest()


def render(tables, arrays):
    bases = {k:v['native'] for k,v in arrays.items()}
    asm = [f'{key} equ {pos:#010x}' for key,pos in sorted(bases.items())]
    values = []
    offsets = []
    for table,count,width in zip(tables,(29,40),(8,12),strict=True):
        entries = table['entries']
        assert len(entries)==count and table['size']==4+count*width and table['stride']==width
        mark = len(values)*4
        values.append(count)
        asm.extend([f"; SysUtils {table['symbol']}", f'    dd {count}'])
        for r in entries:
            group,index = r['array'],r['index']
            field = arrays[group]
            stride, member = field['stride'], field['member']
            assert field['resources'][index]==r['resource']
            delta = stride*index+member
            values.extend([bases[group]+delta,r['native_import']])
            args = [f'{group} + {delta}',f"{r['native_import']:#010x}"]
            if width==12:
                assert r['addend']==0
                values.append(r['addend'])
                args.append('0')
            asm.append('    dd '+', '.join(args)+' ; '+r['resource'])
        offsets.append(mark)
    payload = b''.join(struct.pack('<I',n) for n in values)
    for table,start in zip(tables,offsets,strict=True):
        assert len(payload)>=start+table['size']
        if 'digest' in table:
            assert sha(payload[start:start+table['size']])==table['digest']
    assert len(payload)==720
    return payload,asm


def replace(old, original, tables, arrays):
    assert sha(original)==old['source_sha256']
    assert tables[0]['va']+tables[0]['size']==tables[1]['va']
    data,lines = render(tables,arrays)
    lo = tables[0]['va']-old['va']
    hi = lo+len(data)
    assert 0<=lo<hi<=old['size']
    windows = []
    for m in OPAQUE.finditer(original):
        start,offset,size = [int(v,16) for v in m.groups()[:3]]
        if start<hi and lo<start+size:
            assert start<=lo and hi<=start+size and old['file_offset']+start==offset
            windows.append((m,start,start+size))
    (m,start,end), = windows
    def retained(a,b):
        return f"opaque {a:#x}, {old['file_offset']+a:#x}, {b-a:#x}"
    if start<lo:
        lines.insert(0,retained(start,lo))
    if hi<end:
        lines.append(retained(hi,end))
    eol = b'\r\n' if m[4] else b'\n'
    text = original[:m.start()]+eol.join(l.encode('ascii') for l in lines)+m[4]+original[m.end():]
    path = PurePosixPath(old['source'])
    row = dict(old,source=str(path.with_name(path.stem+'_sysutils_imports.asm')),
               source_sha256=sha(text),**{TAG:MODULE})
    return row,text,data


def checked(read, manifest):
    proof = json.loads(read(REPORT))
    for path,expected in proof['inputs'].items():
        assert sha(read(path))==expected,path
    old = proof['previous_chunk']
    row,text,data = replace(old,read(REC+old['source']),proof['tables'],proof['arrays'])
    active, = [r for r in manifest['chunks'] if r.get(TAG)==MODULE]
    assert active==row and read(REC+row['source'])==text
    assert len(data)==proof['physical_bytes']==proof['substitution']['inverted_bytes']==720
    return proof,old,row,data


def prior_manifest(read, manifest):
    _,old,row,_ = checked(read,manifest)
    return dict(manifest,chunks=[old if r==row else r for r in manifest['chunks']])


def owners(read, manifest, blob):
    proof,old,_,data = checked(read,manifest)
    assert sha(blob)==proof['image_sha256']
    rows = []
    for table in proof['tables']:
        va,size = table['va'],table['size']
        at = old['file_offset']+va-old['va']
        start = va-proof['tables'][0]['va']
        assert blob[at:at+size]==data[start:start+size]
        rows.append(dict(kind='source_owned_data',va=va,file_offset=at,size=size,
                         symbol='SysUtils.'+table['symbol'],source=REC+proof['source'],
                         route='mixed build',evidence=REPORT))
    return rows
