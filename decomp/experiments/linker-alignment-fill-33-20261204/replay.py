"""Compile Delphi alignment witnesses and replay the production fill rule on poisoned slots."""
import argparse
import importlib.util
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import physical as p

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT / 'decomp/recovered'
sys.path[:0] = [str(ROOT/'tools'), str(ROOT/'decomp/toolchain/c3')]
import alignment_fill_install as rule
from project_manifest import encode, pack
from generate import reads


def read(path):
    return (ROOT/path).read_bytes()


def compile_fixtures():
    old = HERE.parent/'installed-pascal-alignment-20261124/verify.py'
    spec = importlib.util.spec_from_file_location('procedure_padding_witness',old)
    witness = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(witness)
    witness.fixture(ROOT)
    names = ['AlignmentFixture' + 'x'*i for i in range(1,14)]
    literals = ','.join("'" + text + "'" for text in names)
    program = ('program Padding; const Samples: array[1..13] of AnsiString = ('+literals+
               '); var I: Integer; begin for I:=1 to 13 do Write(Length(Samples[I])) end.')
    compiler = REC/'tools/Delphi7'
    with tempfile.TemporaryDirectory(prefix='padding-') as temp:
        work = Path(temp)
        (work/'Padding.dpr').write_text(program,encoding='ascii')
        subprocess.run([str(compiler/'bin/DCC32.EXE'),'-B','-Q','-U'+str(compiler/'lib'),'Padding.dpr'],
                       cwd=work,check=True,capture_output=True)
        image = (work/'Padding.exe').read_bytes()
    spans=[]
    for text in names:
        data = bytes([255])*4 + len(text).to_bytes(4,'little') + text.encode() + bytes(1)
        start=image.find(data)
        p.require(start>=0 and image.count(data)==1,'Missing unique fresh static string')
        spans.append((start,start+len(data)))
    spans.sort()
    found=set()
    for (_,end),(start,_) in zip(spans,spans[1:]):
        size=start-end
        if size in (1,2,3):
            p.require(start%4==0 and image[end:start]==bytes(size),'Different Delphi string alignment')
            found.add(size)
    p.require(found=={1,2,3},'Missing fresh string alignment witnesses')


def main(install):
    compile_fixtures()
    native=read('decomp/game/cossacks.exe')
    current=json.loads((REC/'project.json').read_bytes())
    manifest=current if install else p.prior_manifest(read,current)
    additions=json.loads((HERE/'additions.json').read_bytes())
    by_offset={r['file_offset']:r for r in manifest['chunks']}
    starts={a:k for a,b,k in rule.owners(manifest)}
    total=count=0
    for entry in additions['chunks']:
        start=entry['file_offset']
        chunk=by_offset[start]
        p.require(p.row_hash(chunk)==entry['prior_row_sha256'],'Changed predecessor row')
        chunk[p.TAG]=p.MODULE
        chunk[p.KEY]=sorted([*chunk.get(p.KEY,[]),*entry['fills']],key=lambda f:f['offset'])
        original=native[start:start+chunk['size']]
        damaged=bytearray(original)
        for f in entry['fills']:
            lo,n=f['offset'],f['size']
            if start+lo+n in starts:
                p.require(starts[start+lo+n]==f['next'],'Following item differs from source declaration')
            else:
                # batch 33: a following interface thunk is declared `code` (verify.py checks it against the inventory owner)
                p.require(f['next'] in ('struct','string','code'),'Following item is not a declared structure, string or thunk')
            damaged[lo:lo+n]=bytes(v^255 for v in damaged[lo:lo+n])
            count+=1
            total+=n
        restored=rule.emit(chunk,damaged,reads(chunk),lambda c,s,r:s)
        p.require(restored==original,'Poisoned chunk mismatch')
    rule.check(manifest)
    report=dict(module=p.MODULE,image_sha256=p.digest(native),additions_sha256=p.digest(read(p.ADDITIONS)),
                installer_sha256=p.digest(read(p.INSTALLER)),chunks=len(additions['chunks']),fills=count,physical_bytes=total)
    if install:
        p.require(not (HERE/'proof.json').exists(),'Already installed')
        (HERE/'proof.json').write_bytes(encode(report))
        (REC/'project.json').write_bytes(encode(manifest))
        pack(REC)
    else:
        p.require(manifest['chunks']==current['chunks'],'Installed row differs')
    p.require(json.loads(read(p.REPORT))==report and sum(r['size'] for r in p.owners(read,manifest,native))==total,'Changed proof')
    print(json.dumps(report))


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--install',action='store_true')
    main(parser.parse_args().install)
