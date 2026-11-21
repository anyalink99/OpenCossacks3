"""Prove installed shader data, including reconstruction with every old string poisoned."""
import argparse
import json
import shutil
import struct
import sys
import tempfile
from pathlib import Path
from shader_chunks import (HERE, ROOT, REC, SELECTORS, SHADERS, ORIGINALS, generated_path,
                           make, render, sha, strings)
sys.path.insert(0,str(ROOT/'decomp/toolchain/c3'))
from fixed_image import assemble
from pefile import PE

def read(path):
    return json.loads(path.read_bytes())

def run():
    slots = make()
    manifest = read(REC/'project.json')
    ledger = read(ROOT/'recovery/accepted.json')
    reference = (ROOT/'decomp/game/cossacks.exe').read_bytes()
    if sha(reference)!=manifest['original_sha256'] or ledger['binary_sha256']!=sha(reference):
        raise ValueError('Unexpected reference image')
    pe=PE(data=reference)
    selected=read(SELECTORS/'proof.json')['functions']
    layer,=[layer for layer in manifest['pascal_layers'] if layer.get('module')==SELECTORS.name]
    assert {(f['va'],f['size']) for f in selected}=={(f['va'],f['size']) for f in layer['functions']}
    cases=read(SELECTORS/'cases.json')
    assert len(cases)==len(selected)==len(slots)==40
    intervals=[]; covered=[]
    forbidden=[(a,b) for row in ledger['functions'] for a,b in row['ranges']]
    forbidden+=[(f['va'],f['va']+f['size']) for ls in [manifest['pascal'],*manifest['pascal_layers']] for f in ls['functions']]
    forbidden+=[(pe.OPTIONAL_HEADER.ImageBase+rel.rva,pe.OPTIONAL_HEADER.ImageBase+rel.rva+4)
                for page in pe.DIRECTORY_ENTRY_BASERELOC for rel in page.entries if rel.type]
    protected = read(REC/'source-data.json')
    forbidden.append((protected['va'],protected['va']+protected['size']))
    for src in cases:
        proof,=[f for f in selected if f['va']==src['va']]
        owner=proof['ownership']
        assert owner['literal_pointer']==src['ptr'] and owner['shader']==src['file']
        assert len([p for p in proof['patches'] if p['native_target']==src['ptr'] and p['width']==4])==1
    for a,b,source,path in slots:
        assert not any(lo<b and a<hi for lo,hi in forbidden)
        off=pe.get_offset_from_rva(a-pe.OPTIONAL_HEADER.ImageBase)
        assert pe.get_offset_from_rva(b-1-pe.OPTIONAL_HEADER.ImageBase)==off+(b-a)-1
        expected=struct.pack('<iI',-1,len(source))+source+b'\x00'
        assert expected==reference[off:off+len(expected)]
        intervals.append(dict(va=a,file_offset=off,size=len(expected),text_size=len(source),
                              shader=SHADERS+'/'+path,sha256=sha(expected)))
        covered.append((off,off+len(expected)))
    assert all(i[1]<=j[0] for i,j in zip(covered,covered[1:]))
    module=REC/SHADERS
    with tempfile.TemporaryDirectory(prefix='hdr-',dir=ROOT/'.local') as tmp:
        work=Path(tmp);(work/'asm').mkdir()
        opaque=bytearray((REC/'opaque.bin').read_bytes())
        assert sha(opaque)==manifest['opaque_sha256']
        for lo,hi in covered: opaque[lo:hi]=b'\xa5'*(hi-lo)
        (work/'opaque.bin').write_bytes(opaque)
        chunks=[]
        def assemble_bytes(path, row):
            target=work/(path.stem+'.bin')
            code,log=assemble(REC/'tools/nasm.exe',path,target)
            if code: raise ValueError(log)
            data=target.read_bytes()
            assert len(data)==row['size']
            return data
        scope={}
        for original in ORIGINALS:
            dest=generated_path(original)
            row,=[r for r in manifest['chunks'] if r['source']==dest]
            scope[original]=row
            path=work/dest
            shutil.copyfile(REC/dest,path)
            data=assemble_bytes(path,row)
            off=row['file_offset']
            assert data==reference[off:off+len(data)] and sha(data)==row['baseline_sha256']
            chunks.append(dict(source=dest,source_sha256=sha(path.read_bytes()),bytes=len(data),sha256=sha(data)))
        # Fragment variant 6 physically crosses the NASM chunk boundary.
        split=scope[list(ORIGINALS)[1]]['va']
        start,end,raw,rel=next(item for item in slots if item[0]<split<item[1])
        changed=bytearray(raw)
        first=changed.index(b'sampler2D')
        second=changed.rindex(b'gl_FragColor')
        assert start+8+first<split<=start+8+second
        changed[first]=ord('S');changed[second]=ord('G')
        (work/SHADERS).mkdir()
        shutil.copytree(module/'shaders',work/SHADERS/'shaders')
        file=work/SHADERS/rel
        file.write_bytes(bytes(changed).replace(b'\r\n',b'\n'))
        edited=strings(work/SHADERS,cases)
        changes=[]
        for original,row in scope.items():
            source,parts=render(REC,original,row,edited)
            target=work/generated_path(original);target.write_bytes(source)
            data=assemble_bytes(target,row);lo=row['file_offset']
            changes.extend(lo+i for i,(a,b) in enumerate(zip(data,reference[lo:lo+len(data)])) if a!=b)
        ptrfile=pe.get_offset_from_rva(start+8-pe.OPTIONAL_HEADER.ImageBase)
        assert changes==[ptrfile+first,ptrfile+second]
        file.write_bytes(file.read_bytes()+b' ')
        try: strings(work/SHADERS,cases)
        except ValueError as exc: assert 'changed size' in str(exc)
        else: raise ValueError('Unsupported growth accepted')
    total=sum(b-a for a,b in covered)
    return dict(schema=1,reference_sha256=sha(reference),owner_layer=SELECTORS.name,
                selector_proof_sha256=sha((SELECTORS/'proof.json').read_bytes()),
                code_credit=0,physical_bytes=total,shader_text_bytes=sum(r['text_size'] for r in intervals),
                intervals=intervals,chunks=chunks,poisoned_original_bytes=total,
                edit_changed_file_offsets=changes,rejected_slot_growth=True,full_exe_tested=False,runtime_tested=False)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true')
    result=run();out=HERE/'proof.json'
    if ap.parse_args().freeze:
        if out.exists(): raise FileExistsError(out)
        out.write_bytes((json.dumps(result,indent=2)+'\n').encode())
    elif read(out)!=result:
        raise ValueError('Different shader storage proof')
    print('Verified physical source data bytes',result['physical_bytes'],'including GLSL text bytes',result['shader_text_bytes'])
