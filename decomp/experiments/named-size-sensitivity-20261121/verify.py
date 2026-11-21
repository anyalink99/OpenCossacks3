"""Verify the stock TControl parent property, dynamic selector and exact body."""
import argparse
from pathlib import Path
import tempfile
import sys

HERE=Path(__file__).resolve().parent
PRIOR=HERE.parent/'variants-array-info-owner-20261121'
sys.path.insert(0,str(PRIOR))
import importlib.util
spec=importlib.util.spec_from_file_location('gap_compiler',PRIOR/'verify.py')
base=importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
require=base.require
VA=0x48ADAC
NAME='Controls.TControl.GetParentComponent'
SRC=Path('pascal-vcl-142/Controls.pas')
REF=base.ROOT/'decomp/reference/delphi7/Source/Vcl/Controls.pas'

def verify(work, install):
    native=base.engine.load_image()
    project=base.read(base.PROJECT/'project.json')
    layers=[project['pascal'],*project['pascal_layers']]
    seed,=[l for l in layers if l.get('module')=='delphi-toolbar-rtl-and-control-abi-20261121-04']
    layer={k:v for k,v in seed.items() if k not in ('module','claim','skipped','functions')}
    compiled,text=base.shared.compile_owned(base.helper,work,layer)
    methods=base.MapBounds(text,compiled,base.map_entries(text,compiled)).for_unit('controls')
    ca,=[at for at,r in methods.items() if r['name'].lower()=='tcontrol.getparentcomponent']
    names,owners,spans,_=base.names_and_bounds()
    va,=names[NAME.lower()]
    require(va==VA,'Different native identity')
    code,cg=base.graph(compiled,ca,methods[ca]['upper_bound'])
    raw,ng=base.graph(native,va,owners[va])
    size=len(raw)
    require(len(code)==size==4 and va+size==owners[va],'Different extent')
    require(not any(o!=va and a<va+size and b>va for a,b,o in spans),'Overlapping index owners')
    report_path=(HERE/'proof.json').relative_to(base.ROOT).as_posix()
    occupied=[(a,b) for r in base.read(base.ROOT/'recovery/accepted.json')['functions'] if report_path not in r['proof_sources'] for a,b in r['ranges']]
    occupied.extend((f['va'],f['va']+f['size']) for l in layers if l.get('module')!=HERE.name for f in l['functions'])
    require(not any(a<va+size and b>va for a,b in occupied),'Overlapping installed interval')
    decl=base.engine.declarations.source_owner(base.engine.declarations.source_index(work/SRC),
        base.engine.line_tables(text,compiled)['controls'],NAME.lower(),ca,size)
    src=(work/SRC).read_bytes()
    require(src==REF.read_bytes(),'Different stock source')
    source_lines=src.decode('latin1').splitlines()
    require(any(source_lines[i-1].strip()=='Result := Parent;' for i in decl['map_lines']),'Different getter source')
    require('property Parent: TWinControl read FParent write SetParent;' in src.decode('latin1'),'Different Parent property')
    selector_source=HERE.parent/'glscene-osw-filers-20261121/filer_witness.py'
    selector=base.v.load('_parent_dmt',selector_source)
    chain=[]
    for image,entry,data in ((compiled,ca,code),(native,va,raw)):
        vm,=base.v.s.base.meta.vmts(image,'TControl')
        require(selector.dynamic(image,vm,-14)==entry,'Different dynamic selector')
        chain.append(base.paired.class_chain(base.v,image,vm))
        require([(i.mnemonic,i.op_str) for i in base.decode(data,entry)]==[('mov','eax, dword ptr [eax + 0x30]'),('ret','')],'Different parent getter ABI')
    require(chain[0]==chain[1] and chain[0][0]==('TControl',348),'Different VMT layout')
    patches=base.prove_body(code,ca,compiled,raw,va,native,{})
    proof=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=base.digest(code),native_sha256=base.digest(raw),
               instruction_sizes=[i.size for i in base.decode(code,ca)],compiled_finally_handlers=[],patches=patches)
    require(base.replay_link(code,ca,compiled,va,proof)==raw,'Different replay')
    row=dict(proof,va=va,symbol=NAME,graph=cg,native_graph=ng,code=code.hex(),native=raw.hex(),source=dict(decl,path=SRC.as_posix()),
             ownership=dict(dynamic_selector=-14,class_chain=[list(c) for c in chain[0]],self_field=48),
             native_chunks=[dict(start=va,end=va+size)],profile='ordinary',status='full_pascal_exact',indexed_bytes=size,outside_index_bytes=0)
    layer.update(module=HERE.name,claim='Editable stock parent getter with named native entry, dynamic selector and matching object layout.',
        functions=[dict(unit='Controls',name='TControl.GetParentComponent',map_symbol=NAME,va=va,size=size,indexed_bytes=size,
            baseline_sha256=base.digest(raw),file_offset=native.get_offset_from_rva(va-project['image_base']),
            instructions=len(proof['instruction_sizes']),link_proof=proof)])
    report=dict(module=HERE.name,functions=[row],accepted_count=1,full_native_bytes=size,indexed_bytes=size,outside_index_bytes=0,
                pins=dict(binary_sha256=base.BASELINE,index_sha256=base.digest((base.ROOT/'decomp/reference/native_ranges.json').read_bytes())),
                sources={s['path']:s['sha256'] for s in layer['sources']},source_edit_completed=False,runtime_tested=False)
    hashes=base.read(PRIOR/'inputs-sha256.json')
    for path in (Path(__file__),REF,selector_source,PRIOR/'verify.py',*(base.PROJECT/r['path'] for r in layer['sources'])):
        hashes[path.relative_to(base.ROOT).as_posix()]=base.digest(path.read_bytes())
    present=[l for l in layers if l.get('module')==HERE.name]
    if install:
        require(not present and not (HERE/'proof.json').exists(),'Already staged')
        project['pascal_layers'].append(layer)
        (base.PROJECT/'project.json').write_bytes(base.v.ENC(project))
        (HERE/'proof.json').write_bytes(base.encode(report))
        (HERE/'inputs-sha256.json').write_bytes(base.encode(hashes))
    else:
        require(present==[layer] and base.read(HERE/'proof.json')==report and base.read(HERE/'inputs-sha256.json')==hashes,'Different fresh proof')
    print('Verified',hex(va),size,flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--install',action='store_true')
    args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='parent-getter-') as temp:
        verify(Path(temp)/'fresh',args.install)
