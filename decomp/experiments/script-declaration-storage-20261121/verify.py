"""Fresh Pascal string ownership and reconstruction of 16 physical image chunks."""
import argparse
from bisect import bisect_left
import json
from pathlib import Path
import shutil
import struct
import sys
import tempfile
from storage import (HERE,ROOT,REC,MODULES,BIND,read,sha,inputs,make,render,output_name)
sys.path.insert(0,str(ROOT/'tools'))
from recovery_compile_group import base
from fixed_image import assemble
from address_link import image_bytes
from pefile import PE

def compile_producers(work,manifest,producers,slots):
    result=[]
    for m in MODULES:
        layer,=[l for l in manifest['pascal_layers'] if l.get('module')==m]
        pe,text=base.shared.compile_owned(base.helper,work/m,layer)
        entries=base.map_entries(text,pe)
        cas={}
        for ent in entries:
            if ent['segment']==1:cas.setdefault(ent['symbol'].casefold(),set()).add(ent['address'])
        for va,(mod,path,owner) in sorted(producers.items()):
            if mod!=m:continue
            ca,=cas[owner['map_symbol'].casefold()]
            code=image_bytes(pe,ca,owner['size'])
            assert sha(code)==owner['link_proof']['compiled_sha256'] and ca==owner['link_proof']['compiled_va']
            sites=list(BIND.finditer(code))
            data=sorted((s for s in slots if s['owner']==va),key=lambda r:r['ordinal'])
            assert len(data)==len(sites)
            for item,match in zip(data,sites):
                ptr=int.from_bytes(match[2],'little')
                assert ptr==item['compiled'] and ca+match.start()==ca+item['site']-va
                raw=item['text'];expected=struct.pack('<iI',-1,len(raw))+raw+b'\0'
                assert image_bytes(pe,ptr-8,len(expected))==expected
            result.append(dict(module=mod,method=owner['map_symbol'],native_va=va,
                               declarations=len(data),source=path,source_sha256=sha((REC/path).read_bytes()),
                               compiled_body_sha256=sha(code)))
    return result

def checked_assembly(work,src,row,asm,reference,exact=True):
    file=work/output_name(src);file.write_bytes(asm)
    dest=work/(file.stem+'.bin')
    rc,msg=assemble(REC/'tools/nasm.exe',file,dest)
    if rc:raise ValueError(msg)
    data=dest.read_bytes();lo=row['file_offset']
    if len(data)!=row['size']:raise ValueError('Physical chunk size changed')
    if exact:
        assert data==reference[lo:lo+len(data)] and sha(data)==row['baseline_sha256']
    return data

def run():
    manifest=read(REC/'project.json');slots,producers,chunks=make(manifest)
    ref=(ROOT/'decomp/game/cossacks.exe').read_bytes()
    ledger=read(ROOT/'recovery/accepted.json')
    assert sha(ref)==manifest['original_sha256']==ledger['binary_sha256']
    pe=PE(data=ref);baseva=pe.OPTIONAL_HEADER.ImageBase
    occupied=[(a,b) for row in ledger['functions'] for a,b in row['ranges']]
    occupied+=[(r['va'],r['va']+r['size']) for l in [manifest['pascal'],*manifest['pascal_layers']] for r in l['functions']]
    occupied+=[(baseva+r.rva,baseva+r.rva+4) for page in pe.DIRECTORY_ENTRY_BASERELOC for r in page.entries if r.type]
    other=read(HERE.parent/'hdr-glsl-storage-20261121/proof.json')['intervals']+[read(REC/'source-data.json')]
    occupied+=[(r['va'],r['va']+r['size']) for r in other]
    merged=[]
    for a,b in sorted(occupied):
        if merged and a<=merged[-1][1]:merged[-1][1]=max(merged[-1][1],b)
        else:merged.append([a,b])
    ends=[b for _,b in merged]
    registered={r['va']:r for r in ledger['functions']}
    for va,(mod,path,f) in producers.items():
        assert 'decomp/experiments/'+mod+'/proof.json' in registered[va]['proof_sources']
        assert sha(image_bytes(pe,va,f['size']))==f['baseline_sha256']
    poison=bytearray((REC/'opaque.bin').read_bytes())
    assert sha(poison)==manifest['opaque_sha256']
    previous=0; intervals=[]
    for s in slots:
        a,b,raw=s['va'],s['end'],s['text'];payload=struct.pack('<iI',-1,len(raw))+raw+b'\0'
        assert previous<=a;previous=b
        i=bisect_left(ends,a+1);assert i==len(merged) or b<=merged[i][0]
        offset=pe.get_offset_from_rva(a-baseva)
        assert pe.get_offset_from_rva(b-1-baseva)==offset+len(payload)-1 and ref[offset:offset+len(payload)]==payload
        poison[offset:offset+len(payload)]=b'\xa5'*len(payload)
        intervals.append(dict(va=a,file_offset=offset,size=len(payload),owner=s['owner'],ordinal=s['ordinal'],sha256=sha(payload)))
    with tempfile.TemporaryDirectory(prefix='dr',dir=ROOT/'.local') as tmp:
        work=Path(tmp);(work/'asm').mkdir();(work/'opaque.bin').write_bytes(poison)
        owners=compile_producers(work,manifest,producers,slots)
        builds=[]
        for src,row in chunks.items():
            code=(REC/output_name(src)).read_bytes()
            data=checked_assembly(work,src,row,code,ref)
            builds.append(dict(source=row['source'],source_sha256=sha(code),size=len(data),sha256=sha(data)))
        # Rename one public script declaration only in the private fixture.
        for path in sorted({s['source'] for s in slots}):
            dest=work/path;dest.parent.mkdir(exist_ok=True,parents=True);shutil.copyfile(REC/path,dest)
        witness=next(s for s in slots if b'SetEnvironmentVisible(' in s['text'])
        path=work/witness['source'];original=path.read_bytes()
        stmt=b"Registrar.RegisterFunction('"+witness['text']+b"'"
        assert original.count(stmt)==1
        edited_stmt=stmt.replace(b'SetEnvironmentVisible',b'SetEnvironmentVisiblX')
        path.write_bytes(original.replace(stmt,edited_stmt))
        edited,_=inputs(manifest,work)
        diffs=[]
        for src,row in chunks.items():
            if not row['va']<=witness['va']<row['va']+row['size']:continue
            asm,_=render(REC,src,row,edited)
            result=checked_assembly(work,src,row,asm,ref,False)
            lo=row['file_offset'];diffs.extend(lo+i for i,(a,b) in enumerate(zip(result,ref[lo:lo+len(result)])) if a!=b)
        expected=pe.get_offset_from_rva(witness['va']+8-baseva)+witness['text'].index(b'Visible')+6
        assert diffs==[expected]
        path.write_bytes(original.replace(stmt,edited_stmt.replace(b'VisiblX',b'VisibleExtended')))
        try:inputs(manifest,work)
        except (AssertionError,ValueError):pass
        else:raise ValueError('Unsupported change in slot size was admitted')
    return dict(schema=1,reference_sha256=sha(ref),code_credit=0,physical_bytes=sum(r['size'] for r in intervals),
                declaration_text_bytes=sum(len(s['text']) for s in slots),declarations=len(slots),registrars=owners,
                chunks=builds,intervals=intervals,poisoned_old_string_storage=True,edited_file_offsets=diffs,
                slot_growth_rejected=True,full_exe_tested=False,runtime_tested=False)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Verification requires assertions')
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');flags=ap.parse_args()
    result=run();file=HERE/'proof.json'
    if flags.freeze:
        if file.exists():raise FileExistsError(file)
        file.write_bytes((json.dumps(result,indent=2)+'\n').encode())
    else:assert read(file)==result
    print(result['declarations'],'editable script declarations;',result['physical_bytes'],'physical bytes from 3 compiled Pascal carriers and',len(result['chunks']),'complete NASM chunks')
