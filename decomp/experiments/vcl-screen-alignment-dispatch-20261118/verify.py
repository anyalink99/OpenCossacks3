"""Verify the editable screen work-area alignment protocol."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import sys
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
PARENT = HERE.parent/'imagelist-construction-20261118'
DRAG = HERE.parent/'vcl-listview-drag-images-20261118'
spec = importlib.util.spec_from_file_location('_imagelist_handle_contract',DRAG/'verify.py')
drag = importlib.util.module_from_spec(spec)
spec.loader.exec_module(drag)
from address_link import address_fields, decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, read, sha = drag.D, drag.ROOT, drag.vcl, drag.read, drag.sha
PROP, FINALLY = drag.PROP, drag.FINALLY
MODULE = 'vcl-screen-alignment-dispatch'
REPORT = HERE.relative_to(ROOT).as_posix()+'/proof.json'
CARRIER = 'pascal-vcl-142'
ENTRY = 'VCLProbe142.dpr'
OBSERVATIONS = drag.workarea.queries.OBSERVATIONS
RTL = drag.CATALOG
GEOMETRY = drag.workarea.queries.geometry
SEED = HERE.parent/'vcl-screen-alignment-core-20261118'
spec = importlib.util.spec_from_file_location('_alignment_runtime',PARENT/'verify.py')
construction = importlib.util.module_from_spec(spec)
spec.loader.exec_module(construction)
CURSOR = HERE.parent/'vcl-drag-cursor-20261118'
spec = importlib.util.spec_from_file_location('_screen_lifecycle_boundary',CURSOR/'verify.py')
cursor = importlib.util.module_from_spec(spec)
spec.loader.exec_module(cursor)
DMT = drag.workarea.queries.dmt
REQUEST_ALIGN = -48


def import_identity(native,compiled,symbol,at,va,dll,name):
    bound,proof=vcl.prior.terminals(compiled,native,{symbol:at},dict(terminals=[
        dict(symbol=symbol,va=va,evidence=[dict(kind='complete6byte_import_thunk_identity',dll=dll,entry=name)])]))
    assert bound=={at:va}
    return proof


def realign_boundary(native,compiled,at,upper,align_compiled):
    va=0x47AA28
    raw,ng=vcl.prior.managed.bounded(native,va,0x47AA30,0)
    code,cg=vcl.prior.managed.bounded(compiled,at,upper,0)
    assert len(raw)==len(code)==8
    for body,root,target in ((raw,va,0x47AE6C),(code,at,align_compiled)):
        a,b,c=decode(body,root)
        assert (a.mnemonic,a.op_str,b.mnemonic,b.op_str,c.mnemonic)==('xor','edx, edx','call',hex(target),'ret')
    patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,{align_compiled:0x47AE6C})
    assert [p['native_target'] for p in patches]==[0x47AE6C]
    return dict(native_graph=ng,compiled_graph=cg,forwarded_parameter='AForm=nil',patches=patches,source_credit=0)


def native_evidence(native,index,manifest,methods):
    spans = {r['va']:r['va']+r['size'] for r in methods}
    ordered = sorted(spans.items())
    assert len(spans)==len(methods) and all(end<=lo for (_,end),(lo,_) in zip(ordered,ordered[1:]))

    def overlaps(lo,hi,owner=None):
        return any(lo<end and va<hi for va,end in ordered if va!=owner)

    for va,r in index['ranges'].items():
        assert not any(overlaps(c['start'],c['end'],int(va)) for c in r['chunks'])
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        if layer.get('module')!=MODULE:
            assert not any(overlaps(r['va'],r['va']+r['size']) for r in layer['functions'])
    for r in read(ROOT/'recovery/accepted.json')['functions']:
        va = r['va']
        if va in spans:
            assert REPORT in r['proof_sources'] and r['ranges']==[[va,spans[va]]]
        else:
            assert not any(overlaps(lo,hi) for lo,hi in r['ranges'])
    observations = read(OBSERVATIONS)['records']
    data = {r['record_id']:r for r in observations}
    reloc = relocation_types(native)
    rows = []
    for method in methods:
        va,size = method['va'],method['size']
        end,upper = va+size,method['native_bound']
        entry,next_entry = data[method['observation']],data[method['next_observation']]
        for witness in (entry,next_entry):
            assert witness['source']=='idr' and witness['offset_consistent'] and witness['valid_name']
        assert (entry['address'],entry['name'])==(va,method['symbol'])
        assert (next_entry['address'],next_entry['name'])==(upper,method['next_symbol'])
        assert not any(va<r['address']<upper for r in observations)
        chunks = index['ranges'].get(str(va),{}).get('chunks',[])
        assert chunks==method['native_chunks'] and all(va<=c['start']<c['end']<=end for c in chunks)
        raw,graph = vcl.prior.managed.bounded(native,va,upper,FINALLY)
        assert len(raw)==size and sha(raw)==method['native_sha256']
        padding = image_bytes(native,end,upper-end).hex() if upper>end else ''
        assert padding==method['padding'] and padding in ('','90','8bc0','8d4000')
        assert not chunks
        native_dmt=None
        permitted={(f['registration']+4,f['handler']) for f in graph['frames']}
        permitted.update((f['cleanup']-4,f['continuation']) for f in graph['frames'])
        if method['dispatch']=='dmt':
            native_dmt=DMT(native,0x471DD8,reloc)[REQUEST_ALIGN]
            assert native_dmt['va']==va
            permitted.add((native_dmt['cell'],va))
        for at,kind in reloc.items():
            if kind==3 and va<=(target:=PROP.ptr(native,at))<end:
                assert (at,target) in permitted
        indexed = sum(c['end']-c['start'] for c in chunks)
        rows.append(dict(method,native=raw.hex(),native_graph=graph,
                         boundary=dict(next_entry=upper,dmt=native_dmt),
                         indexed_bytes=indexed,outside_index_bytes=size-indexed))
    return rows


def prove(native,compiled,map_text,manifest,rows):
    names=defaultdict(set)
    for entry in vcl.base.b.b.b.map_entries(map_text,compiled):
        names[entry['symbol'],entry['segment']].add(entry['address'])

    def address(symbol,segment=1):
        at,=names[symbol,segment]
        return at

    def class_pair(cls,width):
        cv,nv=vcl.prior.class_identity(compiled,native,cls)
        assert PROP.ptr(native,nv-40)==PROP.ptr(compiled,cv-40)==width
        return cv,nv

    owners=code_symbols(map_text,compiled,'Forms',allow_methods=True)
    relc,reln=relocation_types(compiled),relocation_types(native)
    screen_c,screen_n=class_pair('TScreen',160)
    assert screen_n==0x4730AC
    form_c,form_n=class_pair('TCustomForm',760)
    assert form_n==0x471DD8
    fch=address('System.@HandleFinally')
    installed={r['va']:r for layer in [manifest['pascal'],*manifest['pascal_layers']]
               if layer.get('module')!=MODULE for r in layer['functions']}
    library=read(RTL)
    assert library['input_sha256']==sha(native.__data__)
    catalog={(r['symbol'],int(r['address'],16)) for key in ('matches','identities') for r in library[key]}
    batch={r['va']:r['symbol'] for r in rows}
    boundaries={}
    results=[]
    for row in rows:
        va,at=row['va'],address(row['symbol'])
        code,graph = vcl.prior.managed.bounded(compiled,at,owners[at]['upper_bound'],fch)
        raw=bytes.fromhex(row['native'])
        assert len(code)==len(raw)
        known={}
        for target,kind,*args in row['dependencies']:
            if target in boundaries:
                ca=boundaries[target]['compiled_va']
                assert boundaries[target]['kind']==kind and boundaries[target]['arguments']==args
            else:
                if kind=='batch':
                    symbol,=args
                    assert batch[target]==symbol
                    ca=address(symbol)
                    evidence={}
                elif kind=='installed':
                    symbol,size,digest=args
                    saved=installed[target]
                    assert (saved['map_symbol'],saved['size'],saved['baseline_sha256'])==(symbol,size,digest)
                    assert sha(image_bytes(native,target,size))==digest
                    ca=address(symbol)
                    evidence=dict(size=size,sha256=digest)
                elif kind=='catalog':
                    symbol,=args
                    assert (symbol,target) in catalog
                    ca=address(symbol)
                    evidence={}
                elif kind=='import_thunk':
                    symbol,dll,name=args
                    ca=address(symbol)
                    evidence=import_identity(native,compiled,symbol,ca,target,dll,name)
                elif kind=='retained_realign':
                    symbol,=args
                    ca=address(symbol)
                    evidence=realign_boundary(native,compiled,ca,owners[ca]['upper_bound'],
                                              address('Forms.TScreen.AlignForm'))
                elif kind=='forms_screen':
                    ca=address('Forms.Screen',2)
                    p=dict(native=cursor.screen_cell(native,0x8FCD5C,reln,screen_n,
                                                     0x479FA4,0x497140,0x4970B8,0x404574))
                    init=address('Controls.InitControls')
                    ccell=PROP.ptr(compiled,init+0xFC)
                    p['compiled']=cursor.screen_cell(compiled,ccell,relc,screen_c,address('Forms.TScreen.Create'),
                                init,address('Controls.DoneControls'),address('System.TObject.Free'))
                    assert p['native']['storage']==target and p['compiled']['storage']==ca
                    evidence=dict(p,variable='Forms.Screen',storage_width=4)
                else:
                    raise ValueError(f'Unknown relocation boundary {kind}')
                boundaries[target]=dict(kind=kind,arguments=args,compiled_va=ca,native_va=target,evidence=evidence)
            assert ca not in known
            known[ca]=target
        compiled_dmt=None
        if row['dispatch']=='dmt':
            compiled_dmt=DMT(compiled,form_c,relc)[REQUEST_ALIGN]
            assert compiled_dmt['va']==at
        patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,known,finally_handlers=(FINALLY,))
        assert {r['native_target'] for r in patches if r['evidence']=='pinned_symbol_binding'}==set(known.values())
        link=dict(row,name=row['method'],map_symbol=row['symbol'],compiled_va=at,code=code.hex(),
                  compiled_sha256=sha(code),graph=graph,patches=patches,compiled_dmt=compiled_dmt,
                  instruction_sizes=[i.size for i in decode(code,at)],
                  compiled_finally_handlers=[fch] if graph['frames'] else [],status='full_pascal_exact')
        assert replay_link(code,at,compiled,va,vcl.proof(link))==raw
        results.append(link)
    size,indexed=sum(r['size'] for r in results),sum(r['indexed_bytes'] for r in results)
    return dict(schema=1,module=MODULE,functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=indexed,outside_index_bytes=size-indexed,
                abi=dict(boundaries=list(boundaries.values())),
                source_edit_completed=False,runtime_tested=False)


def main():
    parser=argparse.ArgumentParser()
    phase=parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence',type=Path)
    phase.add_argument('--freeze-install',action='store_true')
    args=parser.parse_args()
    contract_file=HERE/'contract.json'
    contract=read(contract_file)
    native,index,manifest,_=vcl.base.p.inputs()
    rows=native_evidence(native,index,manifest,contract['methods'])
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return

    recover=D/'recovered'
    source=recover/CARRIER/'Forms.pas'
    data=source.read_text(encoding='latin1')
    for row in rows:
        body,=re.findall(rf'(?ms)^procedure {re.escape(row["method"])}\b.*?(?=^end;)',data)
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
    assert 'SystemParametersInfo(SPI_GETWORKAREA, 0, @Rect, 0);' in data
    assert 'Screen.AlignForm(Self)' in data
    assert 'AlignForm(nil);' in data
    seed,=[r for r in manifest['pascal_layers'] if r.get('module')=='vcl-screen-alignment-core']
    sources=[recover/r['path'] for r in seed['sources']]
    inherited=read(SEED/'inputs-sha256.json')
    paths={HERE/'verify.py',contract_file,SEED/'inputs-sha256.json',CURSOR/'verify.py',
           CURSOR/'inputs-sha256.json',*sources}

    def pins():
        for key,digest in inherited.items():
            assert sha((D/key).read_bytes())==digest,key
        return {**inherited,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}

    before=pins()
    if not args.freeze_install:
        assert before==read(HERE/'inputs-sha256.json')
    archives=ROOT/'.local'/MODULE
    archives.mkdir(exist_ok=True)
    out=Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    for path in sources:
        destination=out/path.relative_to(recover)
        destination.parent.mkdir(exist_ok=True)
        shutil.copyfile(path,destination)
    settings=vcl.settings(manifest)
    settings.update({key:seed[key] for key in ('source_directory','unit_directories','entry_point','output_image')})
    compiled=vcl.base.carrier_compile.compile_carrier(out,settings)
    assert any(p.stat().st_size>1024 for p in out.rglob('Forms.dcu'))
    report=prove(native,compiled,(out/CARRIER/'build/VCLProbe142.map').read_text(),manifest,rows)
    encoded=vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer=PROP.core.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=MODULE,claim=contract['claim'])
    for row in layer['functions']:
        row['unit']='Forms'
    installed=[r for r in manifest['pascal_layers'] if r.get('module')==MODULE]
    if args.freeze_install:
        assert not installed
        for filename,contents in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/filename).open('xb') as output:
                output.write(contents)
        manifest['pascal_layers'].append(layer)
        (recover/'project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=len(rows),bytes=report['full_native_bytes'],archive=str(out))))


if __name__=='__main__':
    main()
