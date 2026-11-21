"""Assemble all four data recoveries together through the normal mixed build entry."""
import json
import hashlib
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
REC=ROOT/'decomp/recovered'
def read(path):return json.loads(path.read_bytes())
def sha(raw):return hashlib.sha256(raw).hexdigest()
def check(extra_experiments=()):
    m=read(REC/'project.json');native=(ROOT/'decomp/game/cossacks.exe').read_bytes()
    assert sha(native)==m['original_sha256']
    exps=['hdr-glsl-storage-20261121','script-declaration-storage-20261121','pascal-constant-storage-20261121',HERE.name,*extra_experiments]
    selected=set();ranges=[]
    for name in exps:
        p=read(HERE.parent/name/'proof.json')
        selected.update(r['source'] for r in p.get('chunks',[]))
        selected.update(r['chunk'] for r in p['intervals'] if 'chunk' in r)
        ranges.extend((r['file_offset'],r['file_offset']+r['size']) for r in p['intervals'])
    ranges.sort();assert all(a[1]<=b[0] for a,b in zip(ranges,ranges[1:]))
    source=bytearray(native)
    for a,b in ranges:source[a:b]=b'\xa5'*(b-a)
    chunks=[r for r in m['chunks'] if r['source'] in selected]
    assert len(chunks)==len(selected)
    # Unchanged inputs outside the tested data interval union are supplied by the reference.
    with tempfile.TemporaryDirectory(prefix='dm',dir=ROOT/'.local') as tmp:
        stage=Path(tmp);(stage/'asm').mkdir();(stage/'opaque.bin').write_bytes(source)
        for r in chunks:shutil.copyfile(REC/r['source'],stage/r['source'])
        cfg={**m,'pascal':None,'pascal_layers':[],'chunks':chunks,'opaque_sha256':sha(source)}
        (stage/'project.json').write_text(json.dumps(cfg),encoding='ascii')
        cmd=[sys.executable,'-B',str(ROOT/'decomp/decomp.py'),'mixed','build','--project',str(stage),
                '--nasm',str(REC/'tools/nasm.exe'),'--workers','2']
        subprocess.run(cmd,check=True)
        out=(stage/'build/cossacks.exe').read_bytes()
        report=read(stage/'build/report.json')
        assert out==native and report['whole_file_byte_exact'] and report['assembly_chunks_built']==len(chunks)
    return dict(mixed_cli=True,physical_data_bytes=sum(b-a for a,b in ranges),intervals=len(ranges),
                assembled_chunks=len(chunks),size=len(native),sha256=sha(native),untested_bytes_supplied_from_reference=True,
                canonical_checkpoint=False,runtime_tested=False)
if __name__=='__main__':
    r=check();file=HERE/'mixed-check.json'
    if '--freeze' in sys.argv:
        if file.exists():raise FileExistsError(file)
        file.write_bytes((json.dumps(r,indent=2)+'\n').encode())
    else:assert read(file)==r
    print(r)
