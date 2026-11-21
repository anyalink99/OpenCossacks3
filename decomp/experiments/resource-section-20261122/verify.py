"""Generate and verify the remaining resource section from editable data and PNG artwork."""
import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import pefile
import marker
import raster
from section import build,read
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2];REC=ROOT/'decomp/recovered';SRC=REC/'source-resource-section'
PREFIX='asm/resource_fields_'
sys.path.insert(0,str(ROOT/'tools'))
from project_manifest import canonical,ensure,pack

def sha(data):return hashlib.sha256(data).hexdigest()
def expect(value,reason):
    if not value:raise ValueError(reason)
def dump(p,obj):p.write_bytes((json.dumps(obj,indent=2,ensure_ascii=True)+'\n').encode('ascii'))

def chunks(rec,source,start,va):
    section,offsets=build(rec,source)
    runs=[]
    for offset,raw,assembly in section.parts:
        if not runs or offset!=runs[-1][0]+len(runs[-1][1]):
            runs.append((offset,bytearray(),['; Generated from editable PNG and resource descriptions.','bits 32']))
        runs[-1][1].extend(raw);runs[-1][2].append(assembly)
    result=[]
    for offset,raw,lines in runs:
        name=PREFIX+f'{va+offset:08x}.asm'
        asm=('\n'.join(lines)+'\n').encode('ascii');payload=bytes(raw)
        row=dict(source=name,va=va+offset,file_offset=start+offset,size=len(payload),
                 source_sha256=sha(asm),baseline_sha256=sha(payload),instructions=0,reassembled_instructions=0,
                 reassembled_bytes=0,opaque_instruction_bytes=0,fallbacks=[])
        result.append((row,asm,payload))
    return result,offsets

def compare_directories(pe,entries,offsets,sec):
    locations={}
    for t in pe.DIRECTORY_ENTRY_RESOURCE.entries:
        for n in t.directory.entries:
            for l in n.directory.entries:
                item=l.data.struct;k=t.id,str(n.name) if n.name is not None else n.id,l.id
                locations[k]=(item.OffsetToData-sec.VirtualAddress,item.Size,item.CodePage)
    expected={(r['type'],r['name'],r['language']):(offsets[r['type'],r['name'],r['language']],r['size'],r['codepage']) for r in entries}
    expect(expected==locations,'Reconstructed PE tree differs in an identity, location, size or language')

def mixed_test(manifest,prior,new,sec,rva,start,poison_at,native,opaque):
    size=sec.SizeOfRawData
    rows=[r for r,_,_ in new]
    with tempfile.TemporaryDirectory(dir=ROOT/'.local',prefix='rsrc-proof-') as tmp:
        stage=Path(tmp);(stage/'asm').mkdir()
        for c in prior:shutil.copyfile(REC/c['source'],stage/c['source'])
        for r,asm,_ in new:(stage/r['source']).write_bytes(asm)
        cli=[sys.executable,'-B',str(ROOT/'decomp/decomp.py'),'mixed','build','--project',str(stage),
             '--nasm',str(REC/'tools/nasm.exe'),'--workers','2']
        def run(template,expected,rows,allow=False):
            (stage/'opaque.bin').write_bytes(template)
            cfg=dict(manifest,pascal=None,pascal_layers=[],chunks=prior+rows,opaque_sha256=sha(template),original_sha256=sha(expected))
            dump(stage/'project.json',cfg)
            proc=subprocess.run(cli+(['--allow-changes'] if allow else []),capture_output=True)
            if proc.returncode:raise ValueError((proc.stderr+proc.stdout)[-1200:].decode(errors='replace'))
            return (stage/'build/cossacks.exe').read_bytes()
        def invert(template):
            result=bytearray(template)
            result[start:start+size]=bytes(v^255 for v in template[start:start+size])
            return result
        # The unmodified opaque.bin is the actual project template, including its zeroed instructions.
        poisoned=invert(opaque)
        observed=run(poisoned,opaque,rows,True)
        difference=[i for i,(a,b) in enumerate(zip(observed,opaque)) if a!=b]
        expect(difference==list(range(poison_at,poison_at+16)),'Whole-section challenge changed other bytes')
        poisoned[poison_at:poison_at+16]=opaque[poison_at:poison_at+16]
        expect(run(poisoned,opaque,rows)==opaque,'Strict reconstruction against the real project template failed')
        # Supply the pinned reference outside the tested section to obtain a native whole-image comparison.
        whole=invert(native);whole[poison_at:poison_at+16]=native[poison_at:poison_at+16]
        expect(run(whole,native,rows)==native,'Native whole-file challenge failed')
        edited=stage/'artwork';shutil.copytree(SRC,edited)
        artwork=edited/'icon-1.png'
        w,h,mode,lines,palette=raster.load(artwork)
        expect(mode==6,'Unexpected icon format')
        pixels=bytearray(lines[0]);pixels[0]^=1;lines[0]=pixels
        raster.save(artwork,w,lines,4,palette)
        editable,_=chunks(REC,edited,start,rva)
        for r,asm,_ in editable:(stage/r['source']).write_bytes(asm)
        changed=run(whole,native,[r for r,_,_ in editable],True)
        differences=[i for i,(a,b) in enumerate(zip(changed,native)) if a!=b]
        entry=next(e for t in sec_pe(native) if t.id==3 for n in t.directory.entries for e in n.directory.entries)
        expected_edit=start+entry.data.struct.OffsetToData-sec.VirtualAddress+40+(h-1)*w*4+2
        expect(differences==[expected_edit],'Source-pixel edit changed an unexpected output byte')
        return dict(real_opaque_inverted_bytes=size,remaining_changed_bytes=len(difference),remaining_offset=poison_at,
                    native_comparison_bytes=len(native),native_sha256=sha(native),outside_section_from_reference=True,
                    asm_chunks=len(prior)+len(rows),edited_pixel_file_offset=expected_edit)

def sec_pe(data):return pefile.PE(data=data).DIRECTORY_ENTRY_RESOURCE.entries

def emit_edit(source,destination):
    proof=read(HERE/'proof.json')
    new,_=chunks(REC,source,proof['section_file_offset'],proof['section_va'])
    def layout(rows):return [(r['source'],r['file_offset'],r['size']) for r in rows]
    expect(layout(r for r,_,_ in new)==layout(proof['intervals']),'Edit changed fixed layout')
    destination.mkdir(parents=True,exist_ok=False)
    for row,asm,_ in new:
        (destination/Path(row['source']).name).write_bytes(asm)
    print(f'{len(new)} resource assembler inputs written to {destination}')

def verify(install):
    ensure(REC)
    manifest=read(REC/'project.json');native=(ROOT/'decomp/game/cossacks.exe').read_bytes()
    opaque=(REC/'opaque.bin').read_bytes()
    expect(sha(native)==manifest['original_sha256'] and sha(opaque)==manifest['opaque_sha256'],'Executable or original template changed')
    pe=pefile.PE(data=native)
    sec,=[s for s in pe.sections if s.Name.rstrip(b'\0')==b'.rsrc']
    a=sec.PointerToRawData;n=sec.SizeOfRawData;va=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress
    expect(opaque[a:a+n]==native[a:a+n],'Resource section differs in template and native image')
    entries=read(SRC/'resources.json')['leaves']
    new,offsets=chunks(REC,SRC,a,va);compare_directories(pe,entries,offsets,sec)
    prior=[r for r in manifest['chunks'] if r['file_offset']<a+n and a<r['file_offset']+r['size'] and not r['source'].startswith(PREFIX)]
    installed=[r for r in manifest['chunks'] if r['source'].startswith(PREFIX)]
    mask=bytearray(n)
    def mark(row,tag):
        l=row['file_offset']-a;h=l+row['size']
        expect(0<=l<h<=n and not any(mask[l:h]),'Resource ownership overlap')
        mask[l:h]=bytes([tag])*(h-l)
    for c in prior:mark(c,1)
    expect(mask.count(0)==68479,'Starting dependency map changed')
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        expect(all(not(r['file_offset']<a+n and a<r['file_offset']+r['size']) for r in layer['functions']),'Overlapping Pascal function')
    for r,_,payload in new:
        mark(r,2);off=r['file_offset']
        expect(native[off:off+len(payload)]==payload,'Source serialization differs at '+hex(off))
    pos=offsets[10,'DVCLAL',0]
    expect([i for i,v in enumerate(mask) if v==0]==list(range(pos,pos+16)),'Unaccounted section bytes')
    categories=Counter();leaf_counts=Counter()
    for r in entries:
        t,name,l=r['type'],r['name'],r['language'];b=offsets[t,name,l]
        count=mask.count(2,b,b+r['size'])
        if count:
            kind={1:'cursor',2:'bitmap',3:'icon',5:'dialog',6:'string_table_capacity',12:'cursor_group',14:'icon_group',16:'version'}.get(t,'')
            if t==10:kind='package_info' if name=='PACKAGEINFO' else 'form_image_list'
            categories[kind]+=count;leaf_counts[kind]+=1
    categories['directory_names_and_alignment']=mask.count(2)-sum(categories.values())
    test=mixed_test(manifest,prior,new,sec,va,a,a+pos,native,opaque)
    probes=marker.check(REC,ROOT/'.local',native)
    expect(all(v['size']==16 and not v['identical'] for v in probes.values()),'Re-evaluate compiler metadata ownership')
    sources=[*sorted(p for p in SRC.iterdir() if p.suffix.lower() in ('.png','.json')),
             REC/'source-editor-resources/resources.json',REC/'source-editor-layouts/forms.json']
    proof=dict(image_sha256=sha(native),section_file_offset=a,section_va=va,section_size=n,
               old_owned=mask.count(1),physical_bytes=mask.count(2),remaining=mask.count(0),
               bytes_by_kind=dict(categories),leaf_counts=dict(leaf_counts),
               inputs={p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sources},
               intervals=[r for r,_,_ in new],compiler_probes=probes,mixed_test=test)
    if install:
        expect(not installed and not (HERE/'proof.json').exists(),'Resources already installed')
        for r,asm,_ in new:(REC/r['source']).write_bytes(asm)
        manifest['chunks'].extend(r for r,_,_ in new)
        (REC/'project.json').write_bytes(canonical(manifest));pack(REC);dump(HERE/'proof.json',proof)
    else:
        expect(installed==proof['intervals'] and proof==read(HERE/'proof.json'),'Installed source proof changed')
        for r,asm,_ in new:expect((REC/r['source']).read_bytes()==asm,'Compiler input differs from editable description')
    print(json.dumps({k:v for k,v in proof.items() if k not in ('inputs','intervals')},indent=2),flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    action=p.add_mutually_exclusive_group()
    action.add_argument('--install',action='store_true')
    action.add_argument('--emit-asm',type=Path,help='Write source-derived assembly into a new directory')
    p.add_argument('--source',type=Path,help='Editable resource directory for --emit-asm')
    args=p.parse_args()
    if args.emit_asm:emit_edit(args.source or SRC,args.emit_asm)
    elif args.source:p.error('--source requires --emit-asm')
    else:verify(args.install)
