"""Emit the stock Forms/Buttons startup imports and the typed Forms class cell."""
import hashlib
import json
from pathlib import PurePosixPath
import re
import struct

MODULE = 'delphi-vcl-caption-and-hint-imports-20261124'
REPORT = f'decomp/experiments/{MODULE}/proof.json'
PREFIX = 'decomp/recovered/'
TAG = 'resource_import_table_proof'
STANDALONE = 'asm/delphi_hint_window_class.asm'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)(\r?)$', re.M)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def encoded(table):
    unit = table['unit']
    if unit=='Buttons':
        assert len(table['records'])==10
        records = table['records']
        assert [r['index'] for r in records]==list(range(10,0,-1))
        block = [f"    dd {len(records)}"]
        values = [len(records)]
        base = table['native_base']
        block.insert(0,f'BitBtnCaptions equ {base:#010x}')
        for r in records:
            label = r['symbol']
            assert re.fullmatch(r'\w+',label)
            offset = 4*r['index']
            assert r['addend']==0
            block.append(f'    dd BitBtnCaptions + {offset}, {r["native_import"]:#010x}, 0 ; {label}')
            values.extend([base+offset,r['native_import'],0])
    elif unit=='Forms':
        assert table['addend']==0
        values = [1,table['native_base'],table['native_import'],0]
        block = [f'HintWindowClass equ {values[1]:#010x}',
                 f'THintWindowVmtSelf equ {values[2]:#010x}',
                 '    dd 1, HintWindowClass, THintWindowVmtSelf, 0']
    else:
        raise ValueError(unit)
    data = b''.join(struct.pack('<I',n) for n in values)
    assert len(data)==table['size'] and sha(data)==table['digest']
    return data,block


def replace(old,text,table):
    assert sha(text)==old['source_sha256']
    lo = table['va']-old['va']
    hi = lo+table['size']
    assert 0<=lo<hi<=old['size']
    windows = []
    for match in OPAQUE.finditer(text):
        start,absolute,size = [int(p,16) for p in match.groups()[:3]]
        if start<hi and lo<start+size:
            assert start<=lo and hi<=start+size and absolute==old['file_offset']+start
            windows.append((match,start,start+size))
    (match,start,end), = windows
    data,block = encoded(table)
    def opaque(a,b):
        return f"opaque {a:#x}, {old['file_offset']+a:#x}, {b-a:#x}"
    if start<lo:
        block.insert(0,opaque(start,lo))
    if hi<end:
        block.append(opaque(hi,end))
    eol = b'\r\n' if match[4] else b'\n'
    source = text[:match.start()]+eol.join(r.encode('ascii') for r in block)+match[4]+text[match.end():]
    path = PurePosixPath(old['source'])
    row = dict(old,source=str(path.with_name(path.stem+'_vcl_imports.asm')),
               source_sha256=sha(source),**{TAG:MODULE})
    return row,source,data


def class_data(table):
    storage = table['storage']
    payload = struct.pack('<I',storage['vmt'])
    asm = f"bits 32\n; Forms.HintWindowClass: THintWindowClass = THintWindow\n    dd {storage['vmt']:#010x}\n".encode('ascii')
    row = dict(source=STANDALONE,va=storage['va'],file_offset=storage['file_offset'],size=4,
               baseline_sha256=sha(payload),source_sha256=sha(asm),**{TAG:MODULE},
               instructions=0,reassembled_instructions=0,reassembled_bytes=0,opaque_instruction_bytes=0,fallbacks=[])
    return row,asm,payload


def checked(read, manifest):
    proof = json.loads(read(REPORT))
    for path,expected in proof['inputs'].items():
        assert sha(read(path))==expected,path
    expected = [replace(old,read(PREFIX+old['source']),table)
                for old,table in zip(proof['previous_chunks'],proof['tables'],strict=True)]
    forms, = [r for r in proof['tables'] if r['unit']=='Forms']
    expected.append(class_data(forms))
    rows = [r for r in manifest['chunks'] if r.get(TAG)==MODULE]
    assert rows==[r for r,_,_ in expected]
    assert all(read(PREFIX+r['source'])==text for r,text,_ in expected)
    return proof, expected


def prior_manifest(read, manifest):
    proof,expected = checked(read,manifest)
    mapping = {new['source']:old for (new,_,_),old in zip(expected[:2],proof['previous_chunks'],strict=True)}
    return dict(manifest,chunks=[mapping.get(r['source'],r) for r in manifest['chunks'] if r['source']!=STANDALONE])


def owners(read, manifest, blob):
    proof,expected = checked(read,manifest)
    assert sha(blob)==proof['image_sha256']
    items = []
    for i,(r,_,data) in enumerate(expected):
        if i==2:
            va,symbol,source,offset=r['va'],'Forms.HintWindowClass',proof['tables'][1]['source'],r['file_offset']
        else:
            table = proof['tables'][i]
            va,symbol,source=table['va'],table['unit']+' startup imports',table['source']
            offset=r['file_offset']+va-r['va']
        assert blob[offset:offset+len(data)]==data
        items.append(dict(kind='source_owned_data',va=va,file_offset=offset,size=len(data),symbol=symbol,
                          source=PREFIX+source,route='mixed build',evidence=REPORT))
    assert sum(r['size'] for r in items)==proof['physical_bytes']==144
    return items
