"""Rebuild native resource leaves from editable forms and localized string tables."""
import argparse
import json
import shutil
import struct
import subprocess
import sys
import tempfile
from pathlib import Path
import pefile
from dfm import Form,quoted

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2];REC=ROOT/'decomp/recovered';SRC=REC/'source-editor-resources'
sys.path.insert(0,str(ROOT/'decomp/toolchain/c3'))
sys.path.insert(0,str(ROOT/'tools'))
from fixed_image import assemble,digest
from project_manifest import canonical

def read(p):return json.loads(p.read_bytes())
def source_name(r):return 'asm/rsrc_'+format(r['va'],'08x')+'.asm'
def assemble_table(file,number):
    values=read(file);first=(number-1)*16
    if any(str(i) not in {str(first+j) for j in range(16)} for i in values):
        raise ValueError('Foreign resource string identifier')
    lines=['bits 32'];payload=bytearray()
    for i in range(first,first+16):
        text=values.get(str(i),'');raw=text.encode('utf-16le')
        size=len(raw)//2
        lines.append(f'    dw {size} ; string ID {i}')
        if text:
            lines.append('    db __utf16le__('+quoted(text)+')')
        payload.extend(struct.pack('<H',size)+raw)
    return ('\n'.join(lines)+'\n').encode('utf-8'),bytes(payload)

def form_bytes(tool,work,path):
    raw=path.read_bytes()
    if b'= {' in raw:raise ValueError('Embedded binary property needs separate asset ownership')
    out=work/'form.bin'
    subprocess.run([str(tool),'encode',str(path),str(out)],check=True,capture_output=True)
    obj=out.read_bytes()
    return Form(obj).render(),obj

def run(write):
    manifest=read(REC/'project.json')
    leaves=read(SRC/'resources.json')
    reference=(ROOT/'decomp/game/cossacks.exe').read_bytes()
    assert digest(reference)==manifest['original_sha256']
    pe=pefile.PE(data=reference);directory={}
    for typ in pe.DIRECTORY_ENTRY_RESOURCE.entries:
        for entry in typ.directory.entries:
            name=str(entry.name) if entry.name else str(entry.id)
            for lang in entry.directory.entries:
                d=lang.data.struct
                directory[typ.id,name,lang.id]=(d.OffsetToData+pe.OPTIONAL_HEADER.ImageBase,d.Size)
    sec,=[s for s in pe.sections if s.Name.rstrip(b'\0')==b'.rsrc']
    section=(sec.PointerToRawData,sec.PointerToRawData+sec.SizeOfRawData)
    pending=[];ranges=[];edits=[]
    chunknames={source_name(r) for r in leaves}
    regular=[r for r in manifest['chunks'] if r['source'] not in chunknames]
    occupied=[(r['file_offset'],r['file_offset']+r['size']) for r in regular]
    occupied+=[(r['file_offset'],r['file_offset']+r['size']) for l in [manifest['pascal'],*manifest['pascal_layers']] for r in l['functions']]
    rebuilt=bytearray(reference)
    for r in leaves:
        a=r['file_offset'];rebuilt[a:a+r['size']]=b'\xa5'*r['size']
    with tempfile.TemporaryDirectory(prefix='rf',dir=ROOT/'.local') as tmp:
        work=Path(tmp);tool=work/'FormResource.exe'
        shutil.copyfile(HERE/'FormResource.dpr',work/'FormResource.dpr')
        dcc=REC/'tools/Delphi7/bin/DCC32.EXE'
        subprocess.run([str(dcc),'-Q','-B','-U'+str(REC/'tools/Delphi7/lib'),'FormResource.dpr'],cwd=work,check=True,capture_output=True)
        for r in leaves:
            a=r['file_offset'];size=r['size'];b=a+size;va=r['va']
            assert directory[r['kind'],r['name'],r['language']]==(va,r['resource_size'])
            assert section[0]<=a<b<=section[1] and size<=r['resource_size'] and pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase)==a
            assert not any(l<b and a<h for l,h in occupied)
            occupied.append((a,b))
            source=SRC/r['file']
            asm,payload=form_bytes(tool,work,source) if r['kind']==10 else assemble_table(source,int(r['name']))
            assert payload==reference[a:b] and digest(payload)==r['sha256']
            if r['kind']==10:assert size==r['resource_size']
            else:assert not any(reference[b:a+r['resource_size']])
            dest=source_name(r);path=work/Path(dest).name;path.write_bytes(asm)
            out=work/'resource.bin';rc,err=assemble(REC/'tools/nasm.exe',path,out)
            if rc:raise ValueError(err)
            result=out.read_bytes();assert result==payload
            rebuilt[a:b]=result
            row=dict(source=dest,source_sha256=digest(asm),file_offset=a,va=va,size=size,baseline_sha256=digest(result),
                     instructions=0,reassembled_instructions=0,reassembled_bytes=0,opaque_instruction_bytes=0,fallbacks=[])
            if not write:
                installed,=[v for v in manifest['chunks'] if v['source']==dest]
                assert installed==row and (REC/dest).read_bytes()==asm
            ranges.append(dict(r,source_sha256=digest(source.read_bytes()),chunk=dest,chunk_sha256=digest(asm)))
            pending.append((row,asm))
            if r['name']=='TAIXARGSEDITOR' and r['kind']==10:
                changed=work/'edit.dfm';text=source.read_bytes();old=b"AIX Arguments Editor";assert text.count(old)==1
                changed.write_bytes(text.replace(old,b'AIX Arguments editor'))
                changed_asm,expected=form_bytes(tool,work,changed);path.write_bytes(changed_asm)
                rc,err=assemble(REC/'tools/nasm.exe',path,out);assert rc==0 and out.read_bytes()==expected and len(expected)==size
                found=[a+i for i,(x,y) in enumerate(zip(payload,expected)) if x!=y];assert len(found)==1;edits+=found
        assert len(edits)==1 and rebuilt==reference
    report=dict(schema=1,reference_sha256=digest(reference),physical_bytes=sum(r['size'] for r in ranges),
                forms=sum(r['kind']==10 for r in ranges),tables=sum(r['kind']==6 for r in ranges),
                code_credit=0,intervals=ranges,native_resource_directory_verified=True,source_edit_file_offsets=edits,
                whole_reference_with_all_owned_bytes_replaced=True,full_project_build=False,runtime_tested=False)
    if write:
        if (HERE/'proof.json').exists() or len(regular)!=len(manifest['chunks']):raise ValueError('Existing resources')
        for row,asm in pending:
            (REC/row['source']).write_bytes(asm);manifest['chunks'].append(row)
        (REC/'project.json').write_bytes(canonical(manifest))
        (HERE/'proof.json').write_bytes((json.dumps(report,indent=2)+'\n').encode())
    else:assert read(HERE/'proof.json')==report
    print(report['forms'],'editable forms,',report['tables'],'string tables,',report['physical_bytes'],'source bytes')

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Verification requires assertions')
    ap=argparse.ArgumentParser();ap.add_argument('--install',action='store_true');run(ap.parse_args().install)
