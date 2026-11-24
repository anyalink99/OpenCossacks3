"""Recover complete lexical SynEdit Pascal keyword AnsiString records."""
import argparse
from collections import defaultdict
from pathlib import Path
import re
import shutil
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
EXP=HERE.parent
ROOT=HERE.parents[2]
D=ROOT/'decomp'
REC=D/'recovered'
ARCHIVE=REC/'pascal-synedit78/upstream/SynHighlighterPas.pas'
MIXED=EXP/'fixed-map-bindings-127/mixed_data_image.py'
TOTAL=1682
CHUNK='asm/00_008b1033.asm'
TAG='source_typed_proof'

sys.path[:0]=[str(ROOT/'tools'),str(D/'toolchain/c3'),str(MIXED.parent)]
from address_link import ansi_literal, image_bytes, relocation_types, sha
from fixed_image import inside
from mixed_data_image import opaque_reads,validate_string_ownership
from operand_storage_fields import validate as validate_operand_fields
from project_manifest import encode
from recovery_opaque_audit import dependencies
from recovery_carriers import EXCLUDED,compile_workspace
from recovery_scan_engine import load_image,map_entries
from recovery_scan_inputs import Intervals,read
from typed_opaque_fields import KEY,validate as validate_typed_fields

def source_functions(text):
    methods=list(re.finditer(r'(?im)^(?:function|procedure|constructor|destructor)\s+TSynPasSyn\.(\w+)\b',text))
    return {left[1].lower():text[left.end():right.start()] for left,right in zip(methods,methods[1:])}


def predict(work,project,native,ledger,cases):
    layers={layer['module']:layer for layer in project['pascal_layers'] if layer.get('module')}
    modules=sorted({r['layer'] for r in cases})
    copies=[{k:v for k,v in layers[name].items() if k not in EXCLUDED} for name in modules]
    settings=copies[0]
    assert all(item==settings for item in copies)
    source,=[REC/r['path'] for r in settings['sources'] if Path(r['path']).name=='SynHighlighterPas.pas']
    assert source==ARCHIVE
    stock=source.read_text(encoding='latin1')
    assert re.search(r'function\s+KeyComp\s*\(\s*const\s+\w+\s*:\s*String\s*\)\s*:\s*Boolean',stock,re.I)
    lex=source_functions(stock)
    compiled,mp=compile_workspace(work,settings)
    symbols=defaultdict(set)
    for row in map_entries(mp.read_text(encoding='latin1'),compiled):
        if row['segment']==1:
            symbols[row['symbol'].lower()].add(row['address'])
    c_rel=relocation_types(compiled)
    n_rel=relocation_types(native)
    n_proofs={}
    c_proofs={}
    chunk,=[r for r in project['chunks'] if r['source']==CHUNK]
    available=opaque_reads(REC/CHUNK,chunk)
    pins={REC/r['path'] for r in settings['sources']}
    output=[]
    for case in cases:
        name=case['method'].lower()
        old,=[r for r in layers[case['layer']]['functions'] if r['va']==case['caller']]
        native_va=old['va']
        p=old['link_proof']
        assert old['map_symbol'].lower()==name
        dcc_va,=symbols[name]
        assert p['compiled_va']==dcc_va
        token,=[x for x in re.findall(r"\bKeyComp\s*\(\s*'([^']+)'\s*\)",lex[name.split('.')[-1]])
                if x==case['text']]
        assert case['symbol']==case['method']+'.'+token
        assert ledger[native_va]['ranges']==[[native_va,native_va+old['size']]]
        if native_va not in n_proofs:
            native_sha=sha(image_bytes(native,native_va,old['size']))
            assert native_sha==old['baseline_sha256']==p['native_sha256']
            references=[]
            for path in ledger[native_va]['proof_sources']:
                if not path.startswith('decomp/experiments/') or not path.endswith('/proof.json'):
                    continue
                proof=ROOT/path
                if proof not in c_proofs:
                    c_proofs[proof]=read(proof).get('functions',())
                if any(r['va']==native_va and r.get('native_sha256')==native_sha for r in c_proofs[proof]):
                    references.append(path)
                    pins.add(proof)
            assert references
            assert sha(image_bytes(compiled,dcc_va,old['size']))==p['compiled_sha256']
            n_proofs[native_va]=dict(native_body_sha256=native_sha,compiled_body_sha256=p['compiled_sha256'],
                                     checked_proof_sources=references)
        operand=case['witness']
        edge,=[r for r in p['patches'] if r['offset']==operand]
        assert edge['kind']=='image_immediate' and edge['width']==4 and not edge['relative']
        cp,np=edge['compiled_target'],edge['native_target']
        assert np-8==case['va']
        b=token.encode('ascii')
        generated=struct.pack('<iI',-1,len(b))+b+b'\0'
        assert len(generated)==case['size']
        for pe,at,address,reloc in [(compiled,dcc_va,cp,c_rel),(native,native_va,np,n_rel)]:
            assert struct.unpack('<I',image_bytes(pe,at+operand,4))[0]==address
            assert reloc.get(at+operand)==3 and ansi_literal(pe,address)==generated
            assert not any(address-8<=a<address-8+len(generated) for a in reloc)
        file_offset=native.get_offset_from_rva(case['va']-project['image_base'])
        start=file_offset-chunk['file_offset']
        assert any(lo<=start and start+case['size']<=hi for lo,hi in available)
        typed=dict(type='AnsiString',offset=start,size=case['size'],text=token)
        output.append(dict(case,file_offset=file_offset,field=typed,source=source.relative_to(ROOT).as_posix(),
                           compiled_header=cp-8,compiled_caller=dcc_va,retained_proof=n_proofs[native_va]))
    return output,chunk,pins

def kept_chunk(project,old,records):
    before=dict(old)
    ordered=sorted([r['field'] for r in records],key=lambda r:r['offset'])
    if before.get(TAG)==HERE.name:
        assert before[KEY]==ordered
        del before[TAG],before[KEY]
    else:
        assert KEY not in before and TAG not in before
    after=dict(before,**{TAG:HERE.name,KEY:ordered})
    group={CHUNK:ordered}
    clean=dict(project,chunks=[before if r['source']==CHUNK else r for r in project['chunks']])
    installed=dict(project,chunks=[after if r['source']==CHUNK else r for r in project['chunks']])
    validate_operand_fields(installed,lambda m:validate_typed_fields(m,validate_string_ownership))
    return clean,installed,before,after,group


def poison(work,project,before,after,records,native):
    work.mkdir()
    control=bytearray(native)
    for row in records:
        a=row['file_offset'];b=a+row['size']
        control[a:b]=bytes(x^255 for x in native[a:b])
    assert sum(x!=y for x,y in zip(control,native,strict=True))==TOTAL
    (work/'opaque.bin').write_bytes(control)
    leaf=inside(work,CHUNK)
    leaf.parent.mkdir(parents=True,exist_ok=True)
    shutil.copyfile(REC/CHUNK,leaf)
    args=[sys.executable,'-B',str(D/'decomp.py'),'mixed','build','--project',str(work),
          '--nasm',str(REC/'tools/nasm.exe'),'--workers','2']
    def build(image,chunk):
        off=chunk['file_offset']
        chunk=dict(chunk,baseline_sha256=sha(image[off:off+chunk['size']]))
        fixture=dict(project,pascal=None,pascal_layers=[],chunks=[chunk],
                     original_sha256=sha(image),opaque_sha256=sha(control))
        (work/'project.json').write_bytes(encode(fixture))
        done=subprocess.run(args,capture_output=True,text=True,encoding='utf8',errors='replace')
        if done.returncode:
            raise ValueError((done.stderr+done.stdout)[-3000:])
        assert (work/'build/cossacks.exe').read_bytes()==image
        return sha(image)
    return dict(inverted_bytes=TOTAL,control_sha256=build(control,before),restored_sha256=build(native,after))


def verify(install,preview):
    assert not sys.flags.optimize and not (install and preview)
    manifest_path=REC/'project.json'
    project=read(manifest_path)
    native=load_image()
    snapshot=bytes(native.__data__)
    assert sha(snapshot)==project['original_sha256']
    ledger={r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    claimed=read(HERE/'declarations.json')['targets']
    assert [{k:r[k] for k in ('symbol','va','size')} for r in claimed]==read(HERE/'cases.json')['targets']
    assert sum(r['size'] for r in claimed)==TOTAL
    old_code=Intervals([tuple(p) for r in ledger.values() for p in r['ranges']])
    assert not any(old_code.overlaps(r['va'],r['va']+r['size']) for r in claimed)
    with TemporaryDirectory(prefix='syn-keyword-proof-',dir=ROOT/'.local') as tmp:
        stage=Path(tmp)
        objects,chunk,pins=predict(stage/'carrier',project,native,ledger,claimed)
        prior,after,before,changed,group=kept_chunk(project,chunk,objects)
        assert project==(prior if install or preview else after)
        low,_=dependencies(prior,snapshot,2,False)
        high,_=dependencies(after,snapshot,2,False)
        assert sum(low)-sum(high)==TOTAL
        for obj in objects:
            off=obj['file_offset'];end=off+obj['size']
            assert all(low[off:end]) and not any(high[off:end])
        evidence=poison(stage/'fixture',project,before,changed,objects,snapshot)
    pins.update({Path(__file__),HERE/'cases.json',HERE/'physical.py',HERE/'declarations.json',ARCHIVE,MIXED,REC/CHUNK,REC/'tools/nasm.exe',D/'decomp.py',
                 D/'toolchain/c3/typed_opaque_fields.py',D/'toolchain/c3/operand_storage_fields.py',
                 ROOT/'tools/recovery_carriers.py',ROOT/'tools/recovery_opaque_audit.py'})
    report=dict(module=HERE.name,functions=[],image_sha256=sha(snapshot),physical_bytes=TOTAL,
                objects=objects,groups=group,substitution=evidence,
                inputs={p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(pins)},
                pins=dict(index_sha256=sha((D/'reference/native_ranges.json').read_bytes())))
    output=HERE/'proof.json'
    if install:
        assert not output.exists()
        manifest_path.write_bytes(encode(after))
        output.write_bytes(encode(report))
    elif not preview:
        assert output.read_bytes()==encode(report)
    print(f'{TOTAL} unique bytes of source-owned SynEdit keyword strings; 111 complete Delphi AnsiStrings.',flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    args=parser.parse_args()
    verify(args.install,args.prove_only)
