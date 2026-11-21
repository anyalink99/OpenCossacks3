"""Derive fixed native string pools from the actual Pascal registration statements."""
import hashlib
import json
import re
import struct
import sys
from bisect import bisect_right
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
REC=ROOT/'decomp/recovered'
sys.path.insert(0,str(ROOT/'tools'))
sys.path.insert(0,str(HERE.parent/'hdr-glsl-storage-20261121'))
from shader_chunks import OPAQUE,emit_text

MODULES=('script-api-58','script-gameplay-59','script-registry-71')
BIND=re.compile(rb'\xb9(.{4})\xba(.{4})\x8b\xc3(?:\x8b\x30\xff\x56|\x8b\x18\xff\x53)\x30',re.S)
STATEMENT=re.compile(rb"(?im)^\s*Registrar\.RegisterFunction\(\s*'((?:[^'\r\n]|'')*)'\s*,")
def read(path):
    return json.loads(path.read_bytes())
def sha(raw):
    return hashlib.sha256(raw).hexdigest()
def output_name(path):
    return path[:-4]+'_script_decls.asm'
def inputs(manifest,project=REC):
    slots={}; producers={}
    for mod in MODULES:
        settings,=[s for s in manifest['pascal_layers'] if s.get('module')==mod]
        proof=read(HERE.parent/mod/'proof.json')
        registrar=read(HERE.parent/mod/('registrations.json' if mod=='script-gameplay-59' else 'registry.json'))
        accepted={r['va']:r for r in proof['functions']}
        functions={r['va']:r for r in settings['functions']}
        for reg in registrar:
            va=reg['va']; row=functions[va]; f=accepted[va]
            assert row['baseline_sha256']==f['native_sha256'] and row['link_proof']['patches']==f['patches']
            path=settings['source_directory']+'/'+row['unit']+'.pas'
            src=(project/path).read_bytes()
            method=row['name'].encode()
            block,=re.findall(rb'(?ims)^(?:function|procedure)\s+'+re.escape(method)+rb'\b[^\r\n]*;\s*(?:\r?\n)begin\b(.*?)^end;',src)
            lines=[match.replace(b"''",b"'") for match in STATEMENT.findall(block)]
            native=bytes.fromhex(f['native']); assert sha(native)==row['baseline_sha256']
            sites=list(BIND.finditer(native))
            records=[r for r in reg.get('records',reg.get('operations',[])) if r.get('kind','function')=='function']
            assert len(sites)==len(lines)==len(records),(mod,path,row['name'],len(sites),len(lines),len(records))
            patches={r['offset']:r for r in row['link_proof']['patches']}
            for i,(m,text,regrow) in enumerate(zip(sites,lines,records)):
                cb,ptr=(int.from_bytes(v,'little') for v in m.groups())
                assert cb==regrow.get('native_callback',regrow.get('target'))
                assert ptr==regrow.get('literal',regrow.get('native_literal',ptr))
                assert patches[m.start()+1]['native_target']==cb and patches[m.start()+6]['native_target']==ptr
                # Fixed slot size comes from the frozen declaration, contents from live Pascal.
                old=bytes.fromhex(regrow['declaration_hex']) if 'declaration_hex' in regrow else regrow['declaration'].encode('cp1251')
                assert len(text)==len(old) and re.match(rb'^\s*(procedure|function)\s+\w+',text,re.I)
                descriptor=dict(va=ptr-8,end=ptr+len(text)+1,owner=va,site=va+m.start(),callback=cb,
                                source=path,ordinal=i,symbol=row['map_symbol'],text=text,compiled=patches[m.start()+6]['compiled_target'])
                if ptr in slots:raise ValueError('Aliased string requires explicit ownership')
                slots[ptr]=descriptor
            producers[va]=(mod,path,row)
    return sorted(slots.values(),key=lambda r:r['va']),producers

def fragment(row,a,b):
    start=row['va'];end=row['end'];raw=row['text']
    out=[f"; Script API declaration {row['symbol']}[{row['ordinal']}], VA {a:08X}..{b:08X}"]
    if a<start+8:
        # A fixed NASM chunk can split a four-byte length or refcount.
        header=struct.pack('<iI',-1,len(raw))
        if a==start and b>=start+8:
            out.append(f'    dd -1, {len(raw)}')
        else:
            for pos in range(a,min(b,start+8)):
                k=pos-start
                out.append('    db 255' if k<4 else f'    db ({len(raw)} >> {(k-4)*8}) & 255')
    lo=max(a,start+8);hi=min(b,end-1)
    if lo<hi:
        out+=emit_text(raw[lo-start-8:hi-start-8])
    if b==end:out.append('    db 0')
    return out

def render(project,original,row,slots):
    template=(project/original).read_bytes()
    starts=[r['va'] for r in slots]
    output=[];emitted=[]
    for line in template.decode('ascii').splitlines():
        match=OPAQUE.match(line)
        if not match:
            output.append(line);continue
        sub,off,length=map(lambda v:int(v,16),match.groups())
        assert row['file_offset']+sub==off
        start=row['va']+sub;stop=start+length
        i=max(0,bisect_right(starts,start)-1)
        if slots[i]['end']<=start:i+=1
        if i==len(slots) or slots[i]['va']>=stop:
            output.append(line);continue
        pos=start
        def retained(a,b):
            if a<b:output.append(f"opaque {a-row['va']:#x}, {a-row['va']+row['file_offset']:#x}, {b-a:#x}")
        while i<len(slots) and slots[i]['va']<stop:
            item=slots[i];a=max(start,item['va']);b=min(stop,item['end'])
            retained(pos,a);output.extend(fragment(item,a,b));emitted.append((a,b));pos=b;i+=1
        retained(pos,stop)
    return ('\n'.join(output)+'\n').encode('ascii'),emitted

def make(manifest,project=REC,write=False):
    slots,producers=inputs(manifest,project)
    original_checks=read(HERE/'chunks.json')
    emitted=[]; chunks={}
    for src,pin in original_checks.items():
        dest=output_name(src)
        row,=[r for r in manifest['chunks'] if r['source'] in (src,dest)]
        assert sha((project/src).read_bytes())==pin
        code,parts=render(project,src,row,slots)
        if not parts:raise ValueError('Unused declaration chunk')
        if write:
            (project/dest).write_bytes(code);row.update(source=dest,source_sha256=sha(code))
        elif row['source']!=dest or sha(code)!=row['source_sha256'] or (project/dest).read_bytes()!=code:
            raise ValueError('Regenerate declaration assembly chunk: '+dest)
        emitted+=parts;chunks[src]=row
    emitted.sort()
    pos=0
    for r in slots:
        cursor=r['va']
        while pos<len(emitted) and cursor<r['end']:
            a,b=emitted[pos];assert a==cursor and a<b<=r['end'];cursor=b;pos+=1
        if cursor!=r['end']:raise ValueError(f"Missing opaque string range {cursor:08X} in {r['symbol']}")
    assert pos==len(emitted)
    return slots,producers,chunks

if __name__=='__main__':
    import argparse
    from project_manifest import canonical
    ap=argparse.ArgumentParser();ap.add_argument('--write',action='store_true')
    flags=ap.parse_args();manifest=read(REC/'project.json')
    slots,_,chunks=make(manifest,write=flags.write)
    if flags.write:(REC/'project.json').write_bytes(canonical(manifest))
    print(len(slots),'declared API strings,',sum(r['end']-r['va'] for r in slots),'bytes,',len(chunks),'chunks')
