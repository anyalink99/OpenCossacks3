"""Recover the Controls.Cursors AnsiString names from stock Delphi declarations."""
import argparse
from importlib.util import module_from_spec,spec_from_file_location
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
COLORS=EXP/'delphi-graphics-identifier-names-20261124/verify.py'
STOCK=D/'reference/delphi7/Source/Vcl/Controls.pas'
TABLE='asm/initialized_data_008f3e64.asm'
TOTAL=380
CHUNK='asm/00_00481002_library_resources.asm'
TAG='source_typed_proof'

spec=spec_from_file_location('_graphics_ident_carrier',COLORS)
g=module_from_spec(spec)
spec.loader.exec_module(g)
from address_link import ansi_literal, image_bytes, relocation_types, sha
from fixed_image import inside
from mixed_data_image import opaque_reads,validate_string_ownership
from operand_storage_fields import validate as validate_operand_fields
from project_manifest import encode
from recovery_opaque_audit import dependencies
from recovery_scan_engine import load_image
from recovery_scan_inputs import Intervals,read
from typed_opaque_fields import KEY,validate as validate_typed_fields


def proven_cursor_table(project,native):
    table_proof=read(g.DATA)
    assert table_proof['image_sha256']==project['original_sha256']
    archived,=[r for r in table_proof['intervals'] if r['source']==TABLE]
    installed,=[r for r in project['chunks'] if r['source']==TABLE]
    fresh=(REC/TABLE).read_bytes()
    assert archived==installed and archived['size']==176
    assert archived['source_sha256']==sha(fresh)
    data=[int(n)&0xffffffff for n in re.findall(rb'^[ \t]+dd[ \t]+(-?\d+)[ \t]+;',fresh,re.M)]
    assert len(data)==44
    raw=struct.pack('<44I',*data)
    assert sha(raw)==archived['baseline_sha256']
    assert raw==image_bytes(native,archived['va'],176)
    owner,=[r for r in table_proof['symbols'] if r['va']==archived['va']]
    assert owner['name']=='Cursors' and owner['size']==176
    assert owner['source']==STOCK.relative_to(ROOT).as_posix()
    return archived['va'],raw


def predict(work,project,native,ledger,cases):
    compiled,mapped,sources=g.read_carrier(work,project)
    src=sources['Controls.pas']
    assert src.read_bytes()==STOCK.read_bytes()
    names=g.names_in_source(src.read_text(encoding='latin1'),'Cursors')
    assert len(names)==len(cases)==22
    n_base,table=proven_cursor_table(project,native)
    c_base,=mapped[2,'controls.cursors']
    c_reloc,n_reloc=relocation_types(compiled),relocation_types(native)
    witnesses=[]
    for va,fn in [(0x488bb8,'cursortoident'),(0x488bc8,'identtocursor')]:
        old,=[r for r in read(g.CONSUMERS)['functions'] if r['va']==va]
        assert g.CONSUMERS.relative_to(ROOT).as_posix() in ledger[va]['proof_sources']
        assert ledger[va]['ranges']==[[va,va+old['size']]]
        assert sha(image_bytes(native,va,old['size']))==old['native_sha256']
        span,=[p for p in old['patches'] if p['offset']==3]
        assert span['kind']=='image_immediate' and span['native_target']==n_base
        ca,=mapped[1,'controls.'+fn]
        for pe,start,rel,mapped_value in [(compiled,ca,c_reloc,c_base),(native,va,n_reloc,n_base)]:
            assert image_bytes(pe,start+2,1)==b'\xb9'
            assert g.pointer(pe,start+3)==mapped_value and rel.get(start+3)==3
        witnesses.append(dict(symbol='Controls.'+fn,native=va,operand=3,compiled_table=c_base,
                              native_table=n_base,sha256=old['native_sha256']))
    expected={}
    for i,label in enumerate(names):
        n_base_i=n_base+i*8
        c_base_i=c_base+i*8
        n_val,n_ptr=struct.unpack_from('<II',table,i*8)
        c_val,c_ptr=struct.unpack('<II',image_bytes(compiled,c_base_i,8))
        assert c_val==n_val and c_reloc.get(c_base_i+4)==n_reloc.get(n_base_i+4)==3
        text=label.encode('ascii')
        data=struct.pack('<iI',-1,len(text))+text+b'\0'
        assert ansi_literal(compiled,c_ptr)==ansi_literal(native,n_ptr)==data
        assert g.no_reloc(c_reloc,c_ptr-8,c_ptr-8+len(data))
        assert g.no_reloc(n_reloc,n_ptr-8,n_ptr-8+len(data))
        expected['Controls.Cursors.'+label]=dict(va=n_ptr-8,size=len(data),text=label,
                                                 compiled_header=c_ptr-8,value=n_val,ordinal=i)
    chunk,=[r for r in project['chunks'] if r['source']==CHUNK]
    closed=opaque_reads(REC/CHUNK,chunk)
    result=[]
    for c in cases:
        info=expected.pop(c['symbol'])
        assert (c['va'],c['size'])==(info['va'],info['size'])
        area=native.get_offset_from_rva(info['va']-project['image_base'])
        off=area-chunk['file_offset']
        assert any(a<=off and off+info['size']<=b for a,b in closed)
        field=dict(type='AnsiString',offset=off,size=info['size'],text=info['text'])
        result.append(dict(info,symbol=c['symbol'],field=field,chunk=CHUNK,file_offset=area,
                           source=src.relative_to(ROOT).as_posix()))
    assert not expected
    return result,chunk,set(sources.values()),witnesses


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
    claimed=read(HERE/'cases.json')['targets']
    assert sum(r['size'] for r in claimed)==TOTAL
    old_code=Intervals([tuple(p) for r in ledger.values() for p in r['ranges']])
    assert not any(old_code.overlaps(r['va'],r['va']+r['size']) for r in claimed)
    with TemporaryDirectory(prefix='cursor-names-proof-',dir=ROOT/'.local') as tmp:
        stage=Path(tmp)
        objects,chunk,pins,peers=predict(stage/'carrier',project,native,ledger,claimed)
        prior,after,before,changed,group=kept_chunk(project,chunk,objects)
        assert project==(prior if install or preview else after)
        low,_=dependencies(prior,snapshot,2,False)
        high,_=dependencies(after,snapshot,2,False)
        assert sum(low)-sum(high)==TOTAL
        for obj in objects:
            off=obj['file_offset'];end=off+obj['size']
            assert all(low[off:end]) and not any(high[off:end])
        evidence=poison(stage/'fixture',project,before,changed,objects,snapshot)
    pins.update({Path(__file__),HERE/'cases.json',HERE/'physical.py',COLORS,STOCK,g.STOCK,g.CLASSES,g.DATA,
                 g.CONSUMERS,g.MIXED,REC/TABLE,REC/CHUNK,REC/'tools/nasm.exe',D/'decomp.py',
                 D/'toolchain/c3/typed_opaque_fields.py',D/'toolchain/c3/operand_storage_fields.py',
                 ROOT/'tools/recovery_carriers.py',ROOT/'tools/recovery_opaque_audit.py'})
    report=dict(module=HERE.name,functions=[],image_sha256=sha(snapshot),physical_bytes=TOTAL,
                objects=objects,groups=group,substitution=evidence,table_witnesses=peers,
                inputs={p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(pins)},
                pins=dict(index_sha256=sha((D/'reference/native_ranges.json').read_bytes())))
    output=HERE/'proof.json'
    if install:
        assert not output.exists()
        manifest_path.write_bytes(encode(after))
        output.write_bytes(encode(report))
    elif not preview:
        assert output.read_bytes()==encode(report)
    print(f'{TOTAL} unique bytes of source-owned Controls cursor names; 22 complete Delphi AnsiStrings.',flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    args=parser.parse_args()
    verify(args.install,args.prove_only)
