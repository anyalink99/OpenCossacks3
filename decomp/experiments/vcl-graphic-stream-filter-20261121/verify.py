"""Recover the VCL TGraphic streaming decision and its nested-call owner."""
import argparse
import dataclasses
import importlib.util
import json
from pathlib import Path
import shutil
from uuid import uuid4

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
D=ROOT/'decomp'
PROJECT=D/'recovered'
OLD=HERE.parent/'official-vcl-121'
SOURCE=PROJECT/'pascal-vcl-121/Graphics.pas'
RTL=D/'reference/library_matches.json'
MODULE=HERE.name
SYMBOL,PARENT='Graphics.DoWrite','Graphics.TGraphic.DefineProperties'
VA,SIZE,OUTER=0x43421C,87,0x434274
spec=importlib.util.spec_from_file_location('_graphic_filter_vcl121',OLD/'build.py')
old=importlib.util.module_from_spec(spec)
spec.loader.exec_module(old)
from graph_link import bounded_body

image,sha,encode=old.image_bytes,old.sha,old.ENC


def read(path):
    return json.loads(path.read_bytes())


def inputs():
    inventory=OLD/'inputs-sha256.json'
    pins=read(inventory)
    for relative,digest in pins.items():
        assert sha((D/relative).read_bytes())==digest
    pins.update({p.relative_to(D).as_posix():sha(p.read_bytes()) for p in (inventory,RTL,Path(__file__).resolve())})
    return pins


def compiler(home,seed,manifest):
    home.mkdir()
    for row in seed['sources']:
        target=home/row['path']
        target.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(PROJECT/row['path'],target)
        assert sha(target.read_bytes())==row['sha256']
    config=old.settings(manifest)
    for key in ('compiler_sha256','compiler_profile','source_directory','unit_directories','output_image','entry_point'):
        assert config[key]==seed[key]
    compiled=old.base.carrier_compile.compile_carrier(home,config)
    text=(home/old.UNIT/'build/VCLProbe121.map').read_text()
    return compiled,text,old.s.base.b.b.b.map_entries(text,compiled)


def graph(value):
    return value if isinstance(value,dict) else [dataclasses.asdict(row) for row in value]


def recover(native,index,manifest,pins,home):
    seed, = [l for l in manifest['pascal_layers'] if l.get('module')==old.MODULE]
    compiled,text,entries=compiler(home,seed,manifest)
    names={r['symbol']:r['address'] for r in entries}
    parent=names[PARENT]
    ca, = {q['address'] for q in entries if q['symbol']==SYMBOL and q['segment']==1 and q['address']+88==parent}
    bounds=old.code_symbols(text,compiled,'Graphics',allow_methods=True)
    assert bounds[ca]['upper_bound']==parent and OUTER-VA==88
    cv,nv=old.s.class_identity(compiled,native,'TGraphic')
    root=[]
    for pe,table,outer,child in ((compiled,cv,parent,ca),(native,nv,OUTER,VA)):
        assert old.relocation_types(pe).get(table+4)==3 and old.s.ptr(pe,table+4)==outer
        site=outer+34
        assert image(pe,site-12,12)==bytes.fromhex('508b45f8508b008b40445055')
        call,=old.decode(image(pe,site,5),site)
        assert call.mnemonic=='call' and call.operands[0].imm==child
        assert image(pe,site+5,3)==bytes.fromhex('598bc8')
        root.append(dict(vmt=table,vmt_slot=4,parent=outer,callee=child,call=site))
    class_cell=old.scene.class_cell(compiled,cv-76,native,nv-76)
    assert class_cell['native_class']['name']=='TGraphic'
    catalog=read(RTL)
    assert catalog['input_sha256']==sha(native.__data__)
    isclass, = {int(q['address'],16) for q in catalog['matches']+catalog['identities'] if q['symbol']=='System.@IsClass'}
    bindings={cv-76:nv-76,names['System.@IsClass']:isclass}
    code,cg=bounded_body(compiled,ca,parent,profile='recovery')
    raw,ng=bounded_body(native,VA,OUTER,profile='recovery')
    assert len(code)==len(raw)==SIZE
    patches=old.prove_body(code,ca,compiled,raw,VA,native,bindings)
    link=dict(schema=1,native_va=VA,compiled_va=ca,size=SIZE,compiled_sha256=sha(code),native_sha256=sha(raw),
              instruction_sizes=[q.size for q in old.decode(code,ca)],patches=patches,compiled_finally_handlers=[])
    assert old.replay_link(code,ca,compiled,VA,link)==raw
    lines=SOURCE.read_text(encoding='latin1').splitlines()
    decl, = [i for i,line in enumerate(lines,1) if line.startswith('procedure TGraphic.DefineProperties(')]
    assert lines[decl+1].strip()=='function DoWrite: Boolean;'
    assert any('not Equals(TGraphic(Filer.Ancestor))' in line for line in lines[decl:decl+12])
    owned=sorted({line for at,line in old.scene.line_table(text,compiled,'Graphics') if ca<=at<ca+SIZE})
    assert owned and all(decl+2<=line<=decl+9 for line in owned)
    end=VA+SIZE
    chunks=index['ranges'][str(VA)]['chunks']
    assert chunks==[dict(start=VA,end=end)]
    assert not any(row['va']<end and VA<row['va']+row['size'] for l in [manifest['pascal'],*manifest['pascal_layers']]
                   if l.get('module')!=MODULE for row in l['functions'])
    receipt=(HERE/'proof.json').relative_to(ROOT).as_posix()
    assert all(q['va']==VA and q['ranges']==[[VA,end]] and receipt in q['proof_sources']
               for q in read(ROOT/'recovery/accepted.json')['functions'] if any(lo<end and VA<hi for lo,hi in q['ranges']))
    row=dict(unit='Graphics',name='DoWrite',map_symbol=SYMBOL,va=VA,size=SIZE,indexed_bytes=SIZE,
             instructions=len(link['instruction_sizes']),link_proof=link,baseline_sha256=sha(raw),
             file_offset=native.get_offset_from_rva(VA-manifest['image_base']))
    layer=dict(seed,module=MODULE,origin='recovered_pascal',claim='Original VCL graphical stream property decision.',functions=[row])
    body=dict(**link,va=VA,name=row['name'],symbol=SYMBOL,map_symbol=SYMBOL,owner_calls=root,class_cell=class_cell,
              code=code.hex(),native=raw.hex(),compiled_graph=graph(cg),native_graph=graph(ng),source_lines=owned,
              native_chunks=chunks,indexed_bytes=SIZE,outside_index_bytes=0,status='full_pascal_exact')
    doc=dict(module=MODULE,functions=[body],accepted_count=1,full_native_bytes=SIZE,indexed_bytes=SIZE,outside_index_bytes=0,
             sources={q['path']:q['sha256'] for q in seed['sources']},pins={k:v for k,v in pins.items() if k!='manifest_sha256'},
             source_edit_tested=False,runtime_tested=False)
    print(SYMBOL,SIZE,'bytes verified',flush=True)
    return layer,doc


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    args=parser.parse_args()
    native,index,manifest,pins=old.s.base.p.inputs()
    before=inputs()
    layer,doc=recover(native,index,manifest,pins,ROOT/'.local'/('gfx-'+uuid4().hex[:7]))
    assert before==inputs()
    proof,inventory=HERE/'proof.json',HERE/'inputs-sha256.json'
    current=[l for l in manifest['pascal_layers'] if l.get('module')==MODULE]
    if args.install:
        assert not current and not proof.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT/'project.json').write_bytes(encode(manifest))
        proof.write_bytes(encode(doc))
        inventory.write_bytes(encode(before))
    else:
        assert current==[layer] and encode(doc)==proof.read_bytes() and encode(before)==inventory.read_bytes()


if __name__=='__main__':
    main()
