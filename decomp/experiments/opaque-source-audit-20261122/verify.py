"""Regenerate the selected source data, build with poisoned inputs, and check ownership."""
import argparse
from collections import Counter, defaultdict
import copy
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import pefile
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
REC=ROOT/'decomp/recovered'
sys.path.insert(0,str(ROOT/'tools'))
from project_manifest import ensure, pack
import recovery_opaque_audit as audit
from literals import prove, require
import imports
import rtti_names
import delphi_names
import tables
import storage

PREFIX='asm/owned_opaque_audit_'

def save(path,value):audit.put(path,value)

def make_chunk(name,va,offset,size,rows,native):
    asm=storage.asm_source(va,offset,size,rows)
    return dict(source=PREFIX+name+'.asm',va=va,file_offset=offset,size=size,
                baseline_sha256=audit.sha(native[offset:offset+size]),source_sha256=audit.sha(asm),
                instructions=0,reassembled_instructions=0,reassembled_bytes=0,opaque_instruction_bytes=0,
                fallbacks=[]),asm

def restore_prior(manifest):
    existing=HERE/'proof.json'
    if not existing.exists():return
    old=audit.read(existing);removed=set(old['new_chunks'])
    manifest['chunks']=[c for c in manifest['chunks'] if c['source'] not in removed]
    for c in manifest['chunks']:
        if c['source'] in old['string_chunks']:c.pop('source_strings',None)

def poison(manifest,generated,rows,native):
    with tempfile.TemporaryDirectory(prefix='oa-build-',dir=ROOT/'.local') as folder:
        stage=Path(folder);(stage/'asm').mkdir()
        template=bytearray(native);changed={r['producer'] for r in rows}
        for r in rows:
            a=r['offset'];b=a+r['size']
            template[a:b]=bytes(v^255 for v in template[a:b])
        (stage/'opaque.bin').write_bytes(template)
        chunks=[c for c in manifest['chunks'] if c['source'] in changed]
        private=dict(manifest,pascal=None,pascal_layers=[],chunks=chunks,opaque_sha256=audit.sha(template))
        for c in chunks:
            name=c['source']
            if name in generated:(stage/name).write_bytes(generated[name])
            else:shutil.copyfile(REC/name,stage/name)
        save(stage/'project.json',private)
        args=[sys.executable,'-B',str(ROOT/'decomp/decomp.py'),'mixed','build','--project',str(stage),
              '--nasm',str(REC/'tools/nasm.exe'),'--workers','2']
        def build():return subprocess.run(args,capture_output=True,text=True)
        result=build()
        require(result.returncode==0,'Mixed build failed: '+(result.stderr+result.stdout)[-2000:])
        require((stage/'build/cossacks.exe').read_bytes()==native,'Poison challenge changed final EXE')
        # Same-length, valid text in a real producer must affect the baseline.
        field=next(c for c in chunks if c.get('source_strings'))['source_strings'][0]
        original=field['text'];field['text']=('X' if original[0]!='X' else 'Y')+original[1:]
        save(stage/'project.json',private);field['text']=original
        negative=build()
        require(negative.returncode!=0 and 'differs from verified baseline' in negative.stderr,
                'Changed source string escaped production hash guard: '+negative.stderr[-600:])
        return len(chunks)

def verify(write):
    ensure(REC);manifest=audit.read(REC/'project.json');installed=copy.deepcopy(manifest['chunks'])
    restore_prior(manifest)
    native=(ROOT/'decomp/game/cossacks.exe').read_bytes()
    require(audit.sha(native)==manifest['original_sha256'],'Unexpected native image')
    pe=pefile.PE(data=native)
    before,_=audit.dependencies(manifest,native,2,False)
    selection=audit.read(HERE/'selection.json')
    rows,deferred=prove(manifest,selection['modules'],pe)
    require(not deferred,'Selected compiler binding failed: '+str(deferred[:2]))
    base=pe.OPTIONAL_HEADER.ImageBase
    for row in rows:row['offset']=pe.get_offset_from_rva(row['va']-base)
    selected=set(audit.read(HERE/'rtti-selection.json'))
    names=[r for r in rtti_names.targets(ROOT,pe,before) if r['va'] in selected]
    require(len(names)==len(selected),'RTTI declaration disappeared')
    rows+=names
    import_names,unresolved=imports.targets(ROOT,pe,before)
    chosen=set(selection['imports'])
    imports_owned=[r for r in import_names if r['offset'] in chosen]
    require(len(imports_owned)==len(chosen),'Import declaration disappeared')
    for r in imports_owned:r['va']=pe.get_rva_from_offset(r['offset'])+base
    compiled_names=delphi_names.check(ROOT,manifest,names,imports_owned)
    arrays=tables.recover(ROOT,pe,manifest)
    require(sorted((r['va'],r['size']) for r in arrays)==sorted(map(tuple,selection['tables'])),'Different table selection')
    by_chunk=defaultdict(list)
    for r in rows:
        a=r['offset'];b=a+r['size']
        c,=[c for c in manifest['chunks'] if c['file_offset']<=a<b<=c['file_offset']+c['size']]
        r['producer']=c['source']
        by_chunk[c['source']].append(storage.string_field(r,c))
    for c in manifest['chunks']:
        if c['source'] in by_chunk:
            require(not c.get('source_strings'),'Conflict with existing source string owner')
            c['source_strings']=sorted(by_chunk[c['source']],key=lambda f:f['offset'])
    new={}
    def add(name,va,off,size,parts):
        chunk,content=make_chunk(name,va,off,size,parts,native)
        require(all(off+size<=c['file_offset'] or c['file_offset']+c['size']<=off for c in manifest['chunks']),
                'New producer overlaps another chunk')
        manifest['chunks'].append(chunk);new[chunk['source']]=content
        for r in parts:r['producer']=chunk['source']
        rows.extend(parts)
    sec,=[s for s in pe.sections if s.Name.rstrip(b'\0')==b'.idata']
    add('imports',base+sec.VirtualAddress,sec.PointerToRawData,sec.SizeOfRawData,imports_owned)
    for row in arrays:add(row['symbol'],row['va'],row['offset'],row['size'],[row])
    rows.sort(key=lambda r:r['offset'])
    end=0;totals=Counter();counts=Counter();input_hashes={}
    for r in rows:
        a=r['offset'];b=a+r['size'];data=storage.payload(r)
        require(end<=a and audit.full(before,a,len(data)) and data==native[a:b],'Not independently emitted or overlapping')
        end=b;r['sha256']=audit.sha(data);totals[r['kind']]+=len(data);counts[r['kind']]+=1
        source=r['source']
        if source not in input_hashes:input_hashes[source]=audit.sha((ROOT/source).read_bytes())
    built=poison(manifest,new,rows,native)
    proof=dict(image_sha256=audit.sha(native),physical_bytes=sum(totals.values()),bytes_by_kind=dict(totals),
               records_by_kind=dict(counts),mixed_poison_chunks=built,whole_image_bytes=len(native),
               compiled_names=compiled_names,input_mutation_rejected=True,original_copied_bytes=sum(before),new_chunks=sorted(new),
               string_chunks=sorted(by_chunk),unresolved_import_references=len(unresolved),inputs=input_hashes,rows=rows)
    if write:
        for path,content in new.items():(REC/path).write_bytes(content)
        save(REC/'project.json',manifest);pack(REC);save(HERE/'proof.json',proof)
    else:
        require(installed==manifest['chunks'] and audit.read(HERE/'proof.json')==proof,'Frozen proof/manifest differs')
        for path,content in new.items():require((REC/path).read_bytes()==content,'ASM changed: '+path)
    print(json.dumps({k:v for k,v in proof.items() if k in ('physical_bytes','bytes_by_kind','records_by_kind','mixed_poison_chunks')}))
if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--install',action='store_true')
    verify(ap.parse_args().install)
