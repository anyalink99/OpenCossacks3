"""Recover Delphi constant storage from authenticated source, MAP and string operands."""
from bisect import bisect_left
import argparse
import hashlib
import json
from pathlib import Path
import struct
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT/'decomp/recovered'
sys.path.insert(0,str(ROOT/'tools'))
sys.path.insert(0,str(HERE.parent/'script-declaration-storage-20261121'))
from storage import render,sha,read
from recovery_compile_group import base
from address_link import image_bytes
from fixed_image import assemble
from pefile import PE

def output_name(source):
    return source[:-4]+'_pascal_strings.asm'

def compile_slots(work,manifest,plan,ref):
    slots=[];producers={};sources={}
    for mod,items in plan['modules'].items():
        setting,=[l for l in manifest['pascal_layers'] if l.get('module')==mod]
        compiled,text=base.shared.compile_owned(base.helper,work/str(len(producers)),setting)
        symbols={}
        for row in base.map_entries(text,compiled):
            if row['segment']==1:symbols.setdefault(row['symbol'].casefold(),set()).add(row['address'])
        funcs={r['va']:r for r in setting['functions']}
        caches={}
        for ptr,va,relative,size in items:
            f=funcs[va];proof=f['link_proof']
            if va not in caches:
                ca=proof['compiled_va']; label=f['map_symbol']
                assert ca in symbols[label.casefold()]
                assert sha(image_bytes(compiled,ca,f['size']))==proof['compiled_sha256']
                assert sha(image_bytes(ref,va,f['size']))==f['baseline_sha256']
                caches[va]={r['offset']:r for r in proof['patches']}
                path=setting['source_directory']+'/'+f['unit']+'.pas'
                sources.setdefault(path,(REC/path).read_bytes())
                producers[va]=dict(module=mod,symbol=label,source=path,source_sha256=sha(sources[path]),
                                   va=va,size=f['size'],native_sha256=f['baseline_sha256'],
                                   compiled_sha256=proof['compiled_sha256'])
            field=caches[va][relative]
            assert field['native_target']==ptr and not field['relative'] and field['width']==4
            cp=field['compiled_target'];ca=proof['compiled_va']
            assert int.from_bytes(image_bytes(compiled,ca+relative,4),'little')==cp
            assert int.from_bytes(image_bytes(ref,va+relative,4),'little')==ptr
            obj=image_bytes(compiled,cp-8,size+9)
            assert obj[:8]==struct.pack('<iI',-1,size) and obj[-1:]==b'\0'
            raw=obj[8:-1]
            assert b"'"+raw.replace(b"'",b"''")+b"'" in sources[producers[va]['source']]
            assert obj==image_bytes(ref,ptr-8,len(obj))
            slots.append(dict(va=ptr-8,end=ptr+size+1,owner=va,site=va+relative,offset=relative,
                              symbol=f['map_symbol'],ordinal=relative,source=producers[va]['source'],text=raw))
        print(mod,len(items),'compiled literal operands',flush=True)
    return sorted(slots,key=lambda s:s['va']),list(producers.values())

def verify(write=False):
    plan=read(HERE/'plan.json');manifest=read(REC/'project.json');ledger=read(ROOT/'recovery/accepted.json')
    native=base.engine.load_image();data=bytes(native.__data__)
    assert manifest['original_sha256']==sha(data)==ledger['binary_sha256']
    registered={r['va']:r for r in ledger['functions']}
    forbidden=[tuple(r) for f in ledger['functions'] for r in f['ranges']]
    forbidden += [(r['va'],r['va']+r['size']) for l in [manifest['pascal'],*manifest['pascal_layers']] for r in l['functions']]
    for exp in ['script-declaration-storage-20261121','hdr-glsl-storage-20261121']:
        forbidden += [(r['va'],r['va']+r['size']) for r in read(HERE.parent/exp/'proof.json')['intervals']]
    other=read(REC/'source-data.json');forbidden.append((other['va'],other['va']+other['size']))
    imagebase=native.OPTIONAL_HEADER.ImageBase
    forbidden += [(imagebase+r.rva,imagebase+r.rva+4) for page in native.DIRECTORY_ENTRY_BASERELOC for r in page.entries if r.type]
    merged=[]
    for a,b in sorted(forbidden):
        if merged and a<=merged[-1][1]:merged[-1][1]=max(merged[-1][1],b)
        else:merged.append([a,b])
    ends=[b for _,b in merged]
    chunks=[]; intervals=[]; pending=[]
    with tempfile.TemporaryDirectory(prefix='pc',dir=ROOT/'.local') as tmp:
        work=Path(tmp);(work/'asm').mkdir()
        slots,owners=compile_slots(work,manifest,plan,native)
        original=(REC/'opaque.bin').read_bytes();assert sha(original)==manifest['opaque_sha256']
        opaque=bytearray(original)
        for owner in owners:assert owner['va'] in registered
        prev=0
        for slot in slots:
            a,b=slot['va'],slot['end'];i=bisect_left(ends,a+1)
            assert a>=prev and (i==len(merged) or b<=merged[i][0]),(hex(a),hex(b),'overlap')
            prev=b;off=native.get_offset_from_rva(a-imagebase)
            assert native.get_offset_from_rva(b-1-imagebase)==off+b-a-1
            opaque[off:off+b-a]=b'\xa5'*(b-a)
            intervals.append(dict(va=a,size=b-a,file_offset=off,owner=slot['owner'],operand_offset=slot['offset'],
                                  sha256=sha(data[off:off+b-a])))
        (work/'opaque.bin').write_bytes(opaque)
        emitted=[]
        for original,pin in plan['chunks'].items():
            assert sha((REC/original).read_bytes())==pin
            dest=output_name(original)
            row,=[r for r in manifest['chunks'] if r['source'] in (original,dest)]
            code,pieces=render(REC,original,row,slots)
            assert pieces
            code=code.replace(b'\n; Script API declaration ',b'\n; Pascal string operand ')
            emitted.extend(pieces)
            if not write:assert row['source']==dest and (REC/dest).read_bytes()==code and row['source_sha256']==sha(code)
            path=work/dest;path.write_bytes(code)
            out=work/(path.stem+'.bin');rc,err=assemble(REC/'tools/nasm.exe',path,out)
            if rc:raise ValueError(err)
            built=out.read_bytes();lo=row['file_offset']
            assert sha(built)==row['baseline_sha256'] and len(built)==row['size'] and built==data[lo:lo+len(built)]
            chunks.append(dict(source=dest,source_sha256=sha(code),size=len(built),sha256=sha(built)))
            pending.append((dest,row,code))
        emitted.sort();i=0
        for r in slots:
            cursor=r['va']
            while i<len(emitted) and cursor<r['end']:
                a,b=emitted[i];assert a==cursor and a<b<=r['end'],(hex(cursor),hex(a),'incomplete opaque storage');cursor=b;i+=1
            assert cursor==r['end']
        assert i==len(emitted)
    result=dict(schema=1,reference_sha256=sha(data),physical_bytes=sum(r['size'] for r in intervals),
                text_bytes=sum(len(r['text']) for r in slots),strings=len(slots),code_credit=0,owners=owners,
                chunks=chunks,intervals=intervals,poisoned_old_string_storage=True,source_edit_tested=False,
                full_exe_tested=False,runtime_tested=False)
    if write:
        from project_manifest import canonical
        if (HERE/'proof.json').exists():raise FileExistsError('Existing constant proof')
        for dest,row,code in pending:
            (REC/dest).write_bytes(code);row.update(source=dest,source_sha256=sha(code))
        (REC/'project.json').write_bytes(canonical(manifest))
        (HERE/'proof.json').write_bytes((json.dumps(result,indent=2)+'\n').encode())
    else:assert read(HERE/'proof.json')==result
    print(result['strings'], 'strings;', result['physical_bytes'],'physical bytes;',len(chunks),'whole NASM chunks')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Verification requires assertions')
    ap=argparse.ArgumentParser();ap.add_argument('--install',action='store_true')
    verify(ap.parse_args().install)
