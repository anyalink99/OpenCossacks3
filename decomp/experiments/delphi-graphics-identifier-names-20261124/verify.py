"""Generate the stock Graphics color and charset names from their Pascal records."""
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
ROOT=HERE.parents[2]
EXP=HERE.parent
D=ROOT/'decomp'
REC=D/'recovered'
C3=D/'toolchain/c3'
MIXED=EXP/'fixed-map-bindings-127/mixed_data_image.py'
STOCK=D/'reference/delphi7/Source/Vcl/Graphics.pas'
CLASSES=D/'reference/delphi7/Source/Rtl/Common/Classes.pas'
DATA=EXP/'data-section-20261122/proof.json'
CONSUMERS=EXP/'vcl-property-writes-and-identifiers-20261120/proof.json'
TABLES='asm/initialized_data_008f3240.asm'
SEED='vcl-property-writes-and-identifiers-20261120'
TOTAL=1414
TAG='source_typed_proof'
sys.path[:0]=[str(ROOT/'tools'),str(C3),str(MIXED.parent)]
from address_link import ansi_literal, image_bytes, relocation_types, sha
from fixed_image import inside
from mixed_data_image import opaque_reads,validate_string_ownership
from operand_storage_fields import validate as validate_operand_fields
from project_manifest import encode
from recovery_carriers import EXCLUDED,compile_workspace
from recovery_opaque_audit import dependencies
from recovery_scan_engine import load_image,map_entries
from recovery_scan_inputs import Intervals,read
from typed_opaque_fields import KEY,validate as validate_typed_fields


def names_in_source(src,table):
    size,rows = re.findall(r'\b'+table+r':\s*array\[0\.\.(\d+)\]\s*of\s*TIdentMapEntry\s*=\s*\((.*?)\);',
                           src,flags=re.S)[0]
    labels=re.findall(r"\(Value:\s*[^;]+;\s*Name:\s*'([^']+)'\)",rows)
    assert len(labels)==int(size)+1 and len(set(labels))==len(labels)
    return labels


def pointer(pe,addr):
    return struct.unpack('<I',image_bytes(pe,addr,4))[0]


def no_reloc(relocs,start,end):
    return not any(start<=a<end for a in relocs)


def decode_installed_table(project,native):
    original=read(DATA)
    assert original['image_sha256']==project['original_sha256']
    source=REC/TABLES
    descriptor,=[r for r in original['intervals'] if r['source']==TABLES]
    current,=[r for r in project['chunks'] if r['source']==TABLES]
    assert descriptor==current and sha(source.read_bytes())==descriptor['source_sha256']
    numbers=[int(value)&0xffffffff for value in re.findall(rb'^[ \t]+dd[ \t]+(-?\d+)[ \t]+;',
                                                          source.read_bytes(),re.M)]
    assert len(numbers)==140
    layout=struct.pack('<140I',*numbers)
    assert sha(layout)==descriptor['baseline_sha256']
    assert layout==image_bytes(native,descriptor['va'],descriptor['size'])
    labels={r['name']:r for r in original['symbols'] if descriptor['va']<=r['va']<descriptor['va']+560}
    assert set(labels)=={'Colors','FontCharsets'}
    for label,r in labels.items():
        assert r['source']==STOCK.relative_to(ROOT).as_posix()
    return descriptor['va'],layout,labels


def read_carrier(work,project):
    old,=[r for r in project['pascal_layers'] if r.get('module')==SEED]
    cfg={k:v for k,v in old.items() if k not in EXCLUDED}
    sources={Path(r['path']).name:REC/r['path'] for r in cfg['sources']}
    assert sources['Graphics.pas'].read_bytes()==STOCK.read_bytes()
    p=sources.get('Classes.pas')
    if p is not None:
        assert p.read_bytes()==CLASSES.read_bytes()
    pe,mp=compile_workspace(work,cfg)
    symbols=defaultdict(set)
    for r in map_entries(mp.read_text(encoding='latin1'),pe):
        symbols[r['segment'],r['symbol'].casefold()].add(r['address'])
    return pe,symbols,sources


def assert_consumer(native,compiled,ledger,mapped,which,va,c_table,n_table):
    old,=[r for r in read(CONSUMERS)['functions'] if r['va']==va]
    assert ledger[va]['ranges']==[[va,va+old['size']]]
    assert CONSUMERS.relative_to(ROOT).as_posix() in ledger[va]['proof_sources']
    assert sha(image_bytes(native,va,old['size']))==old['native_sha256']
    p,=[q for q in old['patches'] if q['offset']==3]
    assert p['kind']=='image_immediate' and p['native_target']==n_table
    c,=mapped[1,'graphics.'+which.lower()]
    for pe,at,table in [(compiled,c,c_table),(native,va,n_table)]:
        assert image_bytes(pe,at+2,1)==b'\xb9'
        assert pointer(pe,at+3)==table and relocation_types(pe).get(at+3)==3
    return dict(symbol='Graphics.'+which,body=va,operand=3,compiled_table=c_table,native_table=n_table,
                accepted_proof=CONSUMERS.relative_to(ROOT).as_posix(),body_sha256=old['native_sha256'])


def objects(work,project,cases,native,ledger):
    record=CLASSES.read_text(encoding='latin1')
    assert re.search(r'TIdentMapEntry\s*=\s*record\s+Value:\s*Integer;\s+Name:\s*string;\s+end;',record,re.I)
    compiled,mapped,sources=read_carrier(work,project)
    base,tables,definitions=decode_installed_table(project,native)
    c_reloc,n_reloc=relocation_types(compiled),relocation_types(native)
    src=sources['Graphics.pas']
    src_text=src.read_text(encoding='latin1')
    predicted={}
    references=[]
    for topic,method,caller in [('Colors','ColorToIdent',0x43139c),('FontCharsets','CharsetToIdent',0x4315a4)]:
        labels=names_in_source(src_text,topic)
        n_base=definitions[topic]['va']
        assert definitions[topic]['size']==len(labels)*8
        c_base,=mapped[2,'graphics.'+topic.lower()]
        references.append(assert_consumer(native,compiled,ledger,mapped,method,caller,c_base,n_base))
        payloads=set()
        for i,name in enumerate(labels):
            n_pos=n_base+i*8
            c_pos=c_base+i*8
            n_val,n_ptr=struct.unpack_from('<2I',tables,n_pos-base)
            c_val,c_ptr=struct.unpack('<2I',image_bytes(compiled,c_pos,8))
            assert c_val==n_val
            assert c_reloc.get(c_pos+4)==n_reloc.get(n_pos+4)==3
            assert c_ptr not in payloads
            payloads.add(c_ptr)
            encoded=name.encode('ascii')
            payload=struct.pack('<iI',-1,len(encoded))+encoded+b'\0'
            assert ansi_literal(compiled,c_ptr)==ansi_literal(native,n_ptr)==payload
            assert no_reloc(c_reloc,c_ptr-8,c_ptr-8+len(payload))
            assert no_reloc(n_reloc,n_ptr-8,n_ptr-8+len(payload))
            predicted['Graphics.'+topic+'.'+name]=dict(va=n_ptr-8,size=len(payload),text=name,
                                                      compiled_header=c_ptr-8,table_index=i,value=n_val,
                                                      source=src.relative_to(ROOT).as_posix())
    assert len(predicted)==70 and len(cases)==69
    checked=[]
    paths=set(sources.values())
    for case in cases:
        row=predicted.pop(case['symbol'])
        assert row['va']==case['va'] and row['size']==case['size']
        off=native.get_offset_from_rva(case['va']-project['image_base'])
        r,=[r for r in project['chunks'] if r['file_offset']<=off and off+case['size']<=r['file_offset']+r['size']]
        offset=off-r['file_offset']
        leaf=REC/r['source']
        assert any(a<=offset and offset+row['size']<=b for a,b in opaque_reads(leaf,r))
        paths.add(leaf)
        row.update(symbol=case['symbol'],file_offset=off,chunk=r['source'],
                   field=dict(type='AnsiString',offset=offset,size=row['size'],text=row['text']))
        checked.append(row)
    unresolved,=predicted.items()
    sym,r=unresolved
    at=native.get_offset_from_rva(r['va']-project['image_base'])
    chunks=[c for c in project['chunks'] if c['file_offset']<at+r['size'] and at<c['file_offset']+c['size']]
    assert len(chunks)==2 and r['size']==15
    omitted=dict(symbol=sym,va=r['va'],size=r['size'],reason='existing_assembly_chunk_boundary')
    return checked,paths,references,omitted


def plan(project,records):
    grouped=defaultdict(list)
    for row in records:
        grouped[row['chunk']].append(row['field'])
    old=[]
    new=[]
    for desc in project['chunks']:
        before=dict(desc)
        if desc['source'] in grouped:
            fields=sorted(grouped[desc['source']],key=lambda r:r['offset'])
            if desc.get(TAG)==HERE.name:
                assert desc[KEY]==fields
                del before[TAG],before[KEY]
            else:
                assert KEY not in desc and TAG not in desc
            after=dict(before,**{KEY:fields,TAG:HERE.name})
        else:
            after=before
        old.append(before)
        new.append(after)
    prior=dict(project,chunks=old)
    after=dict(project,chunks=new)
    validate_operand_fields(after,lambda m:validate_typed_fields(m,validate_string_ownership))
    return prior,after,{key:sorted(values,key=lambda r:r['offset']) for key,values in grouped.items()}


def poison(work,prior,after,records,grouped,native):
    work.mkdir()
    control=bytearray(native)
    for row in records:
        a=row['file_offset'];b=a+row['size']
        control[a:b]=bytes(v^255 for v in native[a:b])
    assert sum(x!=y for x,y in zip(control,native,strict=True))==TOTAL
    (work/'opaque.bin').write_bytes(control)
    for path in grouped:
        leaf=inside(work,path)
        leaf.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(REC/path,leaf)
    cmd=[sys.executable,'-B',str(D/'decomp.py'),'mixed','build','--project',str(work),
         '--nasm',str(REC/'tools/nasm.exe'),'--workers','2']
    def build(image,project):
        chunks=[]
        for row in project['chunks']:
            if row['source'] in grouped:
                at=row['file_offset']
                chunks.append(dict(row,baseline_sha256=sha(image[at:at+row['size']])))
        fixture=dict(project,opaque_sha256=sha(control),original_sha256=sha(image),
                     pascal=None,pascal_layers=[],chunks=chunks)
        (work/'project.json').write_bytes(encode(fixture))
        result=subprocess.run(cmd,capture_output=True,text=True,encoding='utf8',errors='replace')
        if result.returncode:
            raise ValueError((result.stderr+result.stdout)[-3000:])
        assert (work/'build/cossacks.exe').read_bytes()==image
        return sha(image)
    return dict(inverted_bytes=TOTAL,control_sha256=build(control,prior),restored_sha256=build(native,after))


def verify(install,preview):
    assert not sys.flags.optimize and not (install and preview)
    manifesto=REC/'project.json'
    project=read(manifesto)
    ledger={r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    native=load_image()
    image=bytes(native.__data__)
    assert sha(image)==project['original_sha256']
    cases=read(HERE/'cases.json')['targets']
    occupied=Intervals([tuple(x) for row in ledger.values() for x in row['ranges']])
    assert sum(r['size'] for r in cases)==TOTAL
    assert not any(occupied.overlaps(c['va'],c['va']+c['size']) for c in cases)
    with TemporaryDirectory(prefix='graphics-names-proof-',dir=ROOT/'.local') as temp:
        work=Path(temp)
        rows,pins,witness,omitted=objects(work/'carrier',project,cases,native,ledger)
        prior,after,groups=plan(project,rows)
        assert project==(prior if install or preview else after)
        low,_=dependencies(prior,image,2,False)
        high,_=dependencies(after,image,2,False)
        assert sum(low)-sum(high)==TOTAL
        for row in rows:
            at=row['file_offset'];size=row['size']
            assert sum(low[at:at+size])==size and not any(high[at:at+size])
        evidence=poison(work/'fixtures',prior,after,rows,groups,image)
    pins.update({Path(__file__),HERE/'physical.py',HERE/'cases.json',DATA,CONSUMERS,STOCK,CLASSES,REC/TABLES,
                 MIXED,D/'decomp.py',C3/'typed_opaque_fields.py',C3/'operand_storage_fields.py',
                 ROOT/'tools/recovery_carriers.py',ROOT/'tools/recovery_opaque_audit.py',REC/'tools/nasm.exe'})
    report=dict(module=HERE.name,functions=[],physical_bytes=TOTAL,image_sha256=sha(image),
                inputs={p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(pins)},
                objects=rows,groups=groups,table_witnesses=witness,uninstalled=omitted,substitution=evidence,
                pins=dict(index_sha256=sha((D/'reference/native_ranges.json').read_bytes())))
    output=HERE/'proof.json'
    if install:
        assert not output.exists()
        manifesto.write_bytes(encode(after))
        output.write_bytes(encode(report))
    elif not preview:
        assert output.read_bytes()==encode(report)
    print('1414 unique source-owned Graphics bytes from 69 typed Delphi AnsiStrings.',flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    flags=parser.parse_args()
    verify(flags.install,flags.prove_only)
