"""Recover typed Delphi ordinal arrays and explicitly initialized storage."""
import argparse
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
from importlib.util import spec_from_file_location,module_from_spec
import json
from pathlib import Path
import re
import sys
import struct
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
ROOT = HERE.parents[2]
REC = ROOT/'decomp/recovered'
SHARED = EXP/'delphi-library-resource-table-storage-20261124/resource_tables.py'
FIXTURE = EXP/'delphi-resource-array-initial-storage-20261124/verify.py'
sys.path[:0] = [str(HERE),str(ROOT/'tools'),str(ROOT/'decomp/toolchain/c3'),
                str(EXP/'fixed-map-bindings-127')]
from address_link import image_bytes, relocation_types
from project_manifest import encode
from recovery_opaque_audit import dependencies
import physical


def load(name,path):
    spec = spec_from_file_location(name,path)
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


shared = load('_vcl_initial_compiler',SHARED)
fixture = load('_vcl_initial_fixture',FIXTURE)
read = shared.read
sha = physical.sha

SCALAR = re.compile(r"(?im)^  ([a-z_][a-z0-9_, ]*)\s*:\s*(\w+)\s*=\s*(0|False|True|nil|'');")
ARRAY = re.compile(r'(?ims)^  ([a-z_][a-z0-9_]*)\s*:\s*array\s*\[([^\]]+)\]\s*of\s*(\w+)\s*=\s*\((.*?)\)\s*;')


def check_declaration(text,case):
    symbol=case['symbol'].rsplit('.',1)[1]
    typ=case['type'].lower()
    expect=case['value']
    width=case['width']
    if case['storage_type']=='scalar':
        matched=[value for group,key,value in SCALAR.findall(text) if key.lower()==typ
                 and symbol in [v.strip().lower() for v in group.split(',')]]
        assert expect.lower() in [m.lower() for m in matched]
        size=8 if typ=='tnotifyevent' else 1 if typ in ('boolean','byte') else 2 if typ in ('word','atom','tatom') else 4
        assert case['size']==size and size%width==0
        little=int(expect.lower()=='true').to_bytes(size,'little')
        return little
    values=[]
    for actual,bounds,kind,body in ARRAY.findall(text):
        if actual.lower()!=symbol or kind.lower()!=typ:
            continue
        source=re.sub(r'\{.*?\}|\(\*.*?\*\)|//[^\n]*','',body,flags=re.S)
        values.append([item.strip() for item in source.split(',')])
    assert expect in values and case['size']==len(expect)*width
    return None


def compiler(work,manifest,label):
    layer,=[r for r in manifest['pascal_layers'] if r.get('module')==label]
    cfg={k:v for k,v in layer.items() if k not in shared.EXCLUDED}
    pe,mp=shared.compile_workspace(work,cfg)
    entries=shared.map_entries(mp.read_text(encoding='latin1'),pe)
    mapped=defaultdict(set)
    for row in entries:
        mapped[row['segment'],row['symbol'].lower()].add(row['address'])
    return pe,mapped,{REC/r['path'] for r in cfg['sources']}


def accepted_witness(manifest,native,compiled,mapped,case,ledger):
    annotation=case['witness']
    va,offset=annotation['caller'],annotation['operand']
    layer,=[r for r in manifest['pascal_layers'] if r.get('module')==annotation['layer']]
    body,=[r for r in layer['functions'] if r['va']==va]
    proof=body['link_proof']
    parent=ledger[va]
    assert parent['ranges']==[[va,va+body['size']]]
    n_sha=sha(image_bytes(native,va,body['size']))
    assert n_sha==body['baseline_sha256']==proof['native_sha256']
    available=[]
    for key in parent['proof_sources']:
        if not key.startswith('decomp/experiments/') or not key.endswith('/proof.json'):
            continue
        doc=read(ROOT/key)
        for witness in doc.get('functions',()):
            if witness['va']==va and witness.get('native_sha256')==n_sha:
                available.append(ROOT/key)
    assert available,(case['symbol'],hex(va),parent['proof_sources'])
    ca=proof['compiled_va']
    symbol=(body.get('map_symbol') or body['name']).lower()
    unit=body['unit'].lower()
    if not symbol.startswith(unit+'.'):
        symbol=unit+'.'+symbol
    if symbol=='classes.classes':
        assert case['symbol']=='classes.synclist'
        assert 'finalization' in (ROOT/annotation['stock']).read_text(encoding='latin1')
        symbol='classes.finalization'
    assert ca in mapped[1,symbol]
    assert sha(image_bytes(compiled,ca,body['size']))==proof['compiled_sha256']
    field,=[p for p in proof['patches'] if p['offset']==offset]
    n,cp=field['native_target'],field['compiled_target']
    assert n==case['va'] and not field['relative'] and field['width']==4
    assert cp in mapped[2,case['symbol']]
    assert shared.pointer(compiled,ca+offset)==cp and shared.pointer(native,va+offset)==n
    return cp,set(available),dict(accepted_caller=va,offset=offset,compiled_caller=ca,
                                  native_sha256=n_sha,compiled_sha256=proof['compiled_sha256'],compiled_symbol=symbol,
                                  proof_sources=[p.relative_to(ROOT).as_posix() for p in sorted(available)])


def predict(work,manifest,cases,native,ledger):
    seeds=sorted({r['witness']['carrier'] for r in cases})
    assert len(seeds)<=7
    with ThreadPoolExecutor(2) as workers:
        compilers=dict(zip(seeds,workers.map(lambda label:compiler(work/label,manifest,label),seeds),strict=True))
    pins=set()
    output=[]
    nrel=relocation_types(native)
    carrier_relocs={label:relocation_types(v[0]) for label,v in compilers.items()}
    for case in cases:
        annotation=case['witness']
        pe,mapped,sources=compilers[annotation['carrier']]
        active=ROOT/annotation['source']
        source=ROOT/annotation['stock']
        assert active in sources and active.read_bytes()==source.read_bytes()
        expected=check_declaration(source.read_text(encoding='latin1'),case)
        ca,refs,binding=accepted_witness(manifest,native,pe,mapped,case,ledger)
        va,size=case['va'],case['size']
        compiled_bytes=image_bytes(pe,ca,size)
        assert compiled_bytes==image_bytes(native,va,size)
        if expected is not None:
            assert expected==compiled_bytes
        cr=carrier_relocs[annotation['carrier']]
        assert not any(ca<=off<ca+size for off in cr) and not any(va<=off<va+size for off in nrel)
        fmt={1:'B',2:'H',4:'I'}[case['width']]
        values=[value for value, in struct.iter_unpack('<'+fmt,compiled_bytes)]
        at=native.get_offset_from_rva(va-manifest['image_base'])
        scoped=dict(symbol=case['symbol'],va=va,size=size,values=values,width=case['width'],compiled_va=ca,
                    source=active.relative_to(REC).as_posix(),file_offset=at,typed_declaration=case,
                    witnesses=[binding])
        assert physical.emit(scoped)[2]==compiled_bytes
        pins.update(sources|refs|{source})
        output.append(scoped)
    return output,pins

def verify(install,preview):
    assert not sys.flags.optimize and not (install and preview)
    path = REC/'project.json'
    project = read(path)
    prior = dict(project,chunks=[r for r in project['chunks'] if not r['source'].startswith(physical.ASM)])
    native = shared.load_image()
    baseline = bytes(native.__data__)
    opaque = (REC/'opaque.bin').read_bytes()
    assert sha(baseline)==project['original_sha256'] and sha(opaque)==project['opaque_sha256']
    ledger = {r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    occupied = [x for r in ledger.values() for x in r['ranges']]
    occupied.extend((r['va'],r['va']+r['size'])
                    for l in [project['pascal'],*project['pascal_layers']] for r in l['functions'])
    cases = read(HERE/'declarations.json')['targets']
    assert [{k:row[k] for k in ('symbol','va','size')} for row in cases]==read(HERE/'cases.json')['targets']
    low,_ = dependencies(prior,baseline,2,False)
    assert sum(r['size'] for r in cases)==112
    for case in cases:
        va,size = case['va'],case['size']
        at = native.get_offset_from_rva(va-project['image_base'])
        assert not any(a<va+size and va<b for a,b in occupied)
        assert not any(r['file_offset']<at+size and at<r['file_offset']+r['size'] for r in prior['chunks'])
        assert sum(low[at:at+size])==size
    with TemporaryDirectory(prefix='vcl-initial-',dir=ROOT/'.local') as scratch:
        work = Path(scratch)
        tables,pins=predict(work/'carrier',project,cases,native,ledger)
        rows=[physical.emit(t) for t in tables]
        fixtures = work/'fixtures'
        fixtures.mkdir()
        checked = fixture.challenge(fixtures,project,tables,rows,opaque)
    pins.update({Path(__file__),HERE/'physical.py',HERE/'cases.json',HERE/'declarations.json',SHARED,FIXTURE,
                ROOT/'tools/recovery_carriers.py',ROOT/'tools/recovery_opaque_audit.py',
                ROOT/'decomp/toolchain/c3/fixed_image.py',ROOT/'decomp/toolchain/c3/address_link.py',
                EXP/'fixed-map-bindings-127/mixed_data_image.py'})
    proof = dict(module=HERE.name,functions=[],physical_bytes=112,image_sha256=sha(baseline),
                 tables=tables,substitution=checked,
                 inputs={p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(pins)},
                 pins=dict(index_sha256=sha((ROOT/'decomp/reference/native_ranges.json').read_bytes())))
    report = HERE/'proof.json'
    data = (json.dumps(proof,sort_keys=True,indent=2)+'\n').encode()
    after = dict(prior,chunks=[*prior['chunks'],*[r for r,_,_ in rows]])
    if install:
        assert not report.exists() and project==prior
        for row,asm,_ in rows:
            assert not (REC/row['source']).exists()
            (REC/row['source']).write_bytes(asm)
        report.write_bytes(data)
        path.write_bytes(encode(after))
    elif not preview:
        assert report.read_bytes()==data and after==project
    if not preview:
        high,_=dependencies(after,baseline,2,False)
        assert sum(low)-sum(high)==112
        assert sum(r['size'] for r in physical.owners(lambda p:(ROOT/p).read_bytes(),after,baseline))==112
    print('112 unique VCL ordinal and initial-state bytes restored from typed Pascal declarations.',flush=True)


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    option = parser.parse_args()
    verify(option.install,option.prove_only)
