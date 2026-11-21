"""Compile initialized DATA, challenge the real template, and check the fixed-address build."""
import argparse
from collections import Counter,defaultdict
import json
import re
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import pefile
import additional
import codec_tables
import indy
import pascal
import residue
import runtime_tables
from objects import ROOT,REC,blob,require,sha

HERE=Path(__file__).resolve().parent
PREFIX='asm/initialized_data_'
sys.path.insert(0,str(ROOT/'tools'))
from project_manifest import canonical,ensure,pack

def read(path):return json.loads(path.read_bytes())

def json_bytes(obj):return (json.dumps(obj,indent=2)+'\n').encode('ascii')

def generate(objects,sec,base):
    groups=[]
    for obj in sorted(objects,key=lambda o:o.va):
        if not groups or groups[-1][-1].va+len(groups[-1][-1].data)!=obj.va:groups.append([])
        groups[-1].append(obj)
    chunks=[]
    for group in groups:
        va=group[0].va
        body=b''.join(o.asm() for o in group)
        data=b''.join(bytes(o.data) for o in group)
        row=dict(source=PREFIX+f'{va:08x}.asm',va=va,file_offset=sec.PointerToRawData+va-base,size=len(data),
                 source_sha256=sha(body),baseline_sha256=sha(data),instructions=0,reassembled_instructions=0,
                 reassembled_bytes=0,opaque_instruction_bytes=0,fallbacks=[])
        chunks.append((row,body,data))
    return chunks

def challenge(manifest,opaque,native,start,old,remaining,chunks,edited,edit_at):
    with tempfile.TemporaryDirectory(dir=ROOT/'.local',prefix='data-poison-') as temp:
        work=Path(temp);(work/'asm').mkdir()
        def run(template,expected,items,allow=False):
            (work/'opaque.bin').write_bytes(template)
            for row,asm,_ in items:(work/row['source']).write_bytes(asm)
            cfg=dict(manifest,chunks=[r for r,_,_ in items],pascal=None,pascal_layers=[],
                     opaque_sha256=sha(template),original_sha256=sha(expected))
            (work/'project.json').write_bytes(json_bytes(cfg))
            cmd=[sys.executable,'-B',str(ROOT/'decomp/decomp.py'),'mixed','build','--project',str(work),
                 '--nasm',str(REC/'tools/nasm.exe'),'--workers','2']
            if allow:cmd.append('--allow-changes')
            proc=subprocess.run(cmd,capture_output=True)
            require(proc.returncode==0,(proc.stdout+proc.stderr)[-1500:].decode(errors='replace'))
            return (work/'build/cossacks.exe').read_bytes()
        def poison(template,mask):
            result=bytearray(template)
            for i,flag in enumerate(mask):
                if flag:result[start+i]^=255
            return result
        all_poisoned=poison(opaque,old)
        observed=run(all_poisoned,opaque,chunks,True)
        require(observed==poison(opaque,remaining),'A byte failed the complete residual challenge')
        owned=[orig and not rest for orig,rest in zip(old,remaining)]
        require(run(poison(opaque,owned),opaque,chunks)==opaque,'Strict original-template comparison failed')
        image_input=poison(native,owned)
        require(run(image_input,native,chunks)==native,'Strict native-image challenge failed')
        changed=run(image_input,native,edited,True)
        delta=[i for i,(a,b) in enumerate(zip(changed,native)) if a!=b]
        require(delta==[edit_at] and changed[edit_at]==ord('p'),'Pascal edit changed unexpected bytes')
    return dict(inverted_in_real_template=sum(old),same_as_original=sum(owned),still_inverted=sum(remaining),
                edited_key_file_offset=edit_at,native_comparison_bytes=len(native),native_sha256=sha(native),
                outside_data_from_reference=True)

def verify(install,destination):
    ensure(REC)
    manifest=read(REC/'project.json')
    native=(ROOT/'decomp/game/cossacks.exe').read_bytes();opaque=(REC/'opaque.bin').read_bytes()
    require(sha(native)==manifest['original_sha256'] and sha(opaque)==manifest['opaque_sha256'],'Wrong executable or opaque.bin')
    pe=pefile.PE(data=native)
    sec,=[s for s in pe.sections if s.Name.rstrip(b'\0')==b'DATA']
    start=sec.PointerToRawData;size=sec.SizeOfRawData;base=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress
    require(opaque[start:start+size]==native[start:start+size],'DATA differs in original template')
    relocs={pe.OPTIONAL_HEADER.ImageBase+e.rva for d in pe.DIRECTORY_ENTRY_BASERELOC for e in d.entries if e.type==3}
    refs=defaultdict(list)
    for a in sorted(relocs):refs[int.from_bytes(blob(pe,a,4),'little')].append(a)
    authoring=destination is not None
    fixed=codec_tables.objects(pe,refs,authoring)+additional.objects(pe,sec,relocs,refs,authoring)+[indy.dispatch(pe,relocs)]
    fixed.extend(runtime_tables.objects(pe,relocs,refs))
    typed=pascal.objects(pe,relocs,authoring=authoring)
    objects=sorted(fixed+typed,key=lambda o:o.va)
    chunks=generate(objects,sec,base)
    if destination:
        layout=lambda rows:[(r['va'],r['size'],r['source']) for r in rows]
        require(layout(r for r,_,_ in chunks)==layout(read(HERE/'proof.json')['intervals']),'Edited DATA exceeds fixed layout')
        destination.mkdir(parents=True,exist_ok=False)
        for row,asm,_ in chunks:(destination/Path(row['source']).name).write_bytes(asm)
        return
    eps=read(REC/'source-data.json')['va']
    old=bytearray([1])*size
    installed=[]
    for r in manifest['chunks']:
        if r['source'].startswith(PREFIX):installed.append(r);continue
        if r['file_offset']<start+size and start<r['file_offset']+r['size']:
            lo=r['file_offset']-start;hi=lo+r['size']
            require(0<=lo<hi<=size and not re.search(rb'(?m)^\s*opaque\s+0x',(REC/r['source']).read_bytes()),'Unexpected prior DATA producer')
            old[lo:hi]=bytes(hi-lo)
    require(any(l.get('module')=='vcl-setdown-20261118' for l in manifest['pascal_layers']),'Missing SetDown producer')
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        for r in layer['functions']:
            require(r['file_offset']>=start+size or r['file_offset']+r['size']<=start,'Pascal body in DATA')
    old[0x8f39f0-base:0x8f39f8-base]=bytes(8)
    require(sum(old)==43744,'Starting copied DATA population changed')
    remaining=old.copy();categories=Counter();symbols=[]
    for o in objects:
        lo=o.va-base;n=len(o.data);hi=lo+n
        require(0<=lo<hi<=size and remaining.count(1,lo,hi)==n and (o.va+n<=eps or o.va>=eps+4),'DATA ownership overlap '+o.name)
        require(blob(pe,o.va,n)==o.data,'Incorrect source initializer '+o.name+' '+hex(o.va))
        remaining[lo:hi]=bytes(n);categories[o.family]+=n
        symbols.append(dict(va=o.va,size=n,name=o.name,source=o.source,witnesses=o.witnesses))
    reasons,tsv=residue.classify(pe,sec,remaining,relocs,refs,eps)
    require(sum(reasons.values())==sum(remaining),'Incomplete residual map')
    edited=generate(fixed+pascal.objects(pe,relocs,edit=True),sec,base)
    edit_at=start+0x8f796c-base+4
    test=challenge(manifest,opaque,native,start,old,remaining,chunks,edited,edit_at)
    inputs={o.source for o in objects}
    inputs.update(p.relative_to(ROOT).as_posix() for p in HERE.glob('*.py'))
    inputs.update((codec_tables.OBJ/(name+'.obj')).relative_to(ROOT).as_posix() for name in
                  ('jcparam','jutils','jquant1','jcdctmgr','jddctmgr','jdhuff','jdphuff'))
    proof=dict(image_sha256=sha(native),section_va=base,section_file_offset=start,section_size=size,
               originally_copied=sum(old),physical_bytes=sum(categories.values()),remaining=sum(remaining),
               bytes_by_kind=dict(categories),remaining_by_evidence=reasons,residual_map_sha256=sha(tsv),
               inputs={path:sha((ROOT/path).read_bytes()) for path in sorted(inputs)},
               symbols=symbols,intervals=[r for r,_,_ in chunks],mixed_test=test)
    if install:
        require(not installed and not (HERE/'proof.json').exists(),'DATA already installed')
        for row,asm,_ in chunks:(REC/row['source']).write_bytes(asm)
        manifest['chunks'].extend(r for r,_,_ in chunks)
        (REC/'project.json').write_bytes(canonical(manifest));pack(REC)
        (HERE/'residual.tsv').write_bytes(tsv);(HERE/'proof.json').write_bytes(json_bytes(proof))
    else:
        require(installed==proof['intervals'] and proof==read(HERE/'proof.json'),'Frozen DATA proof changed')
        require((HERE/'residual.tsv').read_bytes()==tsv,'Frozen residual map changed')
        for r,asm,_ in chunks:require((REC/r['source']).read_bytes()==asm,'Installed assembly changed')
    print(json.dumps({k:v for k,v in proof.items() if k not in ('inputs','symbols','intervals')},indent=2))
if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__);actions=parser.add_mutually_exclusive_group()
    actions.add_argument('--install',action='store_true');actions.add_argument('--emit-asm',type=Path)
    args=parser.parse_args();verify(args.install,args.emit_asm)
