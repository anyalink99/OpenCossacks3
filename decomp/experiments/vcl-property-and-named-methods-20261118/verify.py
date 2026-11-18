"""Verify VCL accessors with emitted RTTI and other methods with frozen IDR evidence."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
PARENT = HERE.parent/'vcl-winapi-dispatch-20261118'
spec=importlib.util.spec_from_file_location('_vcl_metadata_core',PARENT/'verify.py')
core=importlib.util.module_from_spec(spec)
spec.loader.exec_module(core)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, read, sha = core.D, core.ROOT, core.vcl, core.read, core.sha
ptr = core.base.ptr
IDR = HERE.parent/'official-vcl-142/native-idr-evidence.map'
RTL = D/'reference/library_matches.json'
TYPINFO = D/'reference/delphi7/Source/Rtl/Common/TypInfo.pas'
ROLE = {'get':4,'set':8,'stored':12}


def short(image, at):
    size = image_bytes(image,at,1)[0]
    return image_bytes(image,at+1,size).decode('ascii'),at+1+size


def property_slot(image,vmt,row,reloc):
    rtti = ptr(image,vmt-60)
    assert reloc.get(vmt-60)==3 and image_bytes(image,rtti,1)==b'\x07'
    name,at = short(image,rtti+1)
    assert name==row['cls'] and ptr(image,at)==vmt and reloc.get(at)==3
    unit,at = short(image,at+10)
    assert unit.lower()==row['unit'].lower()
    count=int.from_bytes(image_bytes(image,at,2),'little')
    assert 0<count<=600
    at+=2
    found=[]
    for _ in range(count):
        name,end=short(image,at+26)
        if name==row['property']:
            kindcell=ptr(image,at)
            info=ptr(image,kindcell)
            kind=image_bytes(image,info,1)[0]
            type_name,_=short(image,info+1)
            target_cell=at+ROLE[row['accessor']]
            assert [kind,type_name]==row['property_type']
            assert reloc.get(target_cell)==3 and reloc.get(at)==3 and reloc.get(kindcell)==3
            found.append((ptr(image,target_cell),target_cell))
        at=end
    result, = found
    return result


def idr_entries():
    result = defaultdict(set)
    pattern = re.compile(r'^\s*0001:([\da-f]+)\s+(\S+)_([\da-f]{8})$',re.I)
    for line in IDR.read_text().splitlines():
        match=pattern.fullmatch(line)
        if match:
            offset,symbol,address=match.groups()
            va=int(address,16)
            assert int(offset,16)+0x401000==va
            result[symbol.lower()].add(va)
    return result


def native_evidence(here,contract,native,index,manifest):
    methods=contract['methods']
    spans = {r['va']:r['va']+r['size'] for r in methods}
    ordered=sorted(spans.items())
    assert len(spans)==len(methods) and all(end<=hi for (_,end),(hi,_) in zip(ordered,ordered[1:]))
    def overlaps(start,end,va):
        return start<spans[va] and va<end
    for key,record in index['ranges'].items():
        assert not any(overlaps(c['start'],c['end'],va) for c in record['chunks'] for va in spans if va!=int(key))
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        if layer.get('module')!=contract['module']:
            assert not any(overlaps(r['va'],r['va']+r['size'],va) for r in layer['functions'] for va in spans)
    report=(here/'proof.json').relative_to(ROOT).as_posix()
    for r in read(ROOT/'recovery/accepted.json')['functions']:
        if r['va'] in spans:
            assert report in r['proof_sources'] and r['ranges']==[[r['va'],spans[r['va']]]]
        else:
            assert not any(overlaps(lo,hi,va) for lo,hi in r['ranges'] for va in spans)
    meta=core.base.carrier.base.menu.routing.parent.metadata(native)
    for cls in meta.values():
        for item in cls['virtual_methods']+cls['dynamic_methods']:
            assert all(not va<item['address']<end for va,end in ordered)
    idr = idr_entries()
    native_reloc=relocation_types(native)
    rows=[]
    for item in methods:
        va,size,vmt=item['va'],item['size'],item['vmt']
        cls=meta[item['cls']]
        assert cls['unit'].lower()==item['unit'].lower() and (cls['vmt'],cls['size'])==(vmt,item['width'])
        chunks=index['ranges'].get(str(va),{}).get('chunks',[])
        assert chunks==item['native_chunks']
        assert all(va<=c['start']<c['end']<=va+size for c in chunks)
        cell=None
        if item['dispatch']=='rtti':
            entry,cell=property_slot(native,vmt,item,native_reloc)
            assert entry==va
        else:
            assert item['dispatch']=='named' and chunks==[dict(start=va,end=va+size)]
            symbol=(item['unit']+'.'+item['slot']).lower()
            assert symbol==(item['unit']+'.'+item['method']).lower()
            assert idr[symbol]=={va}
        raw, graph=vcl.prior.managed.bounded(native,va,va+size,core.base.NATIVE_FINALLY)
        assert len(raw)==size
        indexed=sum(c['end']-c['start'] for c in chunks)
        rows.append(dict(item,native=raw.hex(),native_sha256=sha(raw),native_graph=graph,
                         native_accessor_cell=cell,indexed_bytes=indexed,outside_index_bytes=size-indexed))
    return rows


def prove(native,compiled,map_text,manifest,contract,rows):
    names=defaultdict(set)
    for entry in vcl.base.b.b.b.map_entries(map_text,compiled):
        if entry['segment']==1:
            names[entry['symbol']].add(entry['address'])
    def address(symbol):
        at, = names[symbol]
        return at
    cn = {sym:next(iter(addresses)) for sym,addresses in names.items() if len(addresses)==1}
    relc,reln = relocation_types(compiled),relocation_types(native)
    classes={}
    def checked_class(name):
        if name not in classes:
            cv,nv=vcl.prior.class_identity(compiled,native,name)
            width = ptr(native,nv-40)
            assert ptr(compiled,cv-40)==width
            assert ptr(compiled,cv-76)==cv and ptr(native,nv-76)==nv
            assert relc.get(cv-76)==reln.get(nv-76)==3
            classes[name]=dict(compiled_vmt=cv,native_vmt=nv,size=width)
        return classes[name]
    known={}
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        for rec in layer['functions']:
            known[rec['va'],rec.get('map_symbol')]=rec
    catalog=read(RTL)
    assert catalog['input_sha256']==sha(native.__data__)
    rtl_pairs={(r['symbol'],int(r['address'],16)) for kind in ('matches','identities') for r in catalog[kind]}
    recipes = {(r['unit'],r['dispatch']) for r in rows}
    assert {f'{unit}:{dispatch}' for unit,dispatch in recipes}==set(contract['group_bindings'])
    report=[]
    evidence={}
    finally_c=address('System.@HandleFinally')
    for unit,dispatch in sorted(recipes):
        key=f'{unit}:{dispatch}'
        group=[r for r in rows if (r['unit'],r['dispatch'])==(unit,dispatch)]
        bindings={}
        evidence[key]=[]
        for r in contract['group_bindings'][key]:
            va,kind,args=r['va'],r['kind'],r['args']
            detail={}
            if kind=='installed':
                symbol,size,digest=args
                q=known[va,symbol]
                assert (q['size'],q['baseline_sha256'])==(size,digest)
                assert sha(image_bytes(native,va,size))==digest
                at=address(symbol)
            elif kind=='catalog':
                symbol,=args
                assert (symbol,va) in rtl_pairs
                at=address(symbol)
            elif kind=='historical':
                symbol,path=args
                assert vcl.historical_pair(path,symbol,va)
                at=address(symbol)
            elif kind=='class_cell':
                name,width=args
                cls=checked_class(name)
                assert cls['size']==width and cls['native_vmt']-76==va
                at=cls['compiled_vmt']-76
            elif kind=='import_thunk':
                symbol,dll,name=args
                at=address(symbol)
                checked,detail=vcl.prior.terminals(compiled,native,cn,dict(terminals=[
                    dict(symbol=symbol,va=va,evidence=[dict(kind='complete6byte_import_thunk_identity',dll=dll,entry=name)])
                ]))
                assert checked=={at:va}
            else:
                raise ValueError(f'Unsupported property or named dependency {kind}')
            assert at not in bindings or bindings[at]==va
            bindings[at]=va
            evidence[key].append(dict(r,compiled_va=at,check=detail))
        symbols=code_symbols(map_text,compiled,unit,allow_methods=True)
        for row in group:
            va=row['va']
            symbol=f'{unit}.{row["method"]}'
            at=address(symbol)
            ident=checked_class(row['cls'])
            assert ident['native_vmt']==row['vmt'] and ident['size']==row['width']
            cell=None
            if dispatch=='rtti':
                found,cell=property_slot(compiled,ident['compiled_vmt'],row,relc)
                assert found==at
            code,graph=vcl.prior.managed.bounded(compiled,at,symbols[at]['upper_bound'],finally_c)
            raw=bytes.fromhex(row['native'])
            patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,bindings,
                                           finally_handlers=(core.base.NATIVE_FINALLY,))
            handlers=[finally_c] if any(p['compiled_target']==finally_c for p in patches) else []
            link=dict(row,name=row['method'],symbol=symbol,map_symbol=symbol,compiled_va=at,
                      compiled_accessor_cell=cell,code=code.hex(),compiled_sha256=sha(code),graph=graph,
                      patches=patches,instruction_sizes=[i.size for i in decode(code,at)],
                      compiled_finally_handlers=handlers,status='full_pascal_exact')
            assert replay_link(code,at,compiled,va,vcl.proof(link))==raw
            report.append(link)
    report.sort(key=lambda row:row['va'])
    size=sum(r['size'] for r in report)
    indexed=sum(r['indexed_bytes'] for r in report)
    return dict(schema=1,module=contract['module'],functions=report,matched_count=len(report),
                full_native_bytes=size,indexed_bytes=indexed,outside_index_bytes=size-indexed,
                abi=dict(classes=classes,bindings=evidence),source_edit_completed=False,runtime_tested=False)


def main():
    parser=argparse.ArgumentParser()
    phase=parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence',type=Path)
    phase.add_argument('--freeze-install',action='store_true')
    args=parser.parse_args()
    contract_file=HERE/'contract.json'
    contract=read(contract_file)
    native,index,manifest,_=vcl.base.p.inputs()
    rows=native_evidence(HERE,contract,native,index,manifest)
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return
    units=sorted({r['unit'] for r in rows})
    src={unit:core.base.bodies_for_unit(unit) for unit in units}
    for row in rows:
        body,=src[row['unit']][1][row['method']]
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
    seed,=[r for r in manifest['pascal_layers'] if r.get('module')==core.winapi.dynamic.full.SEED]
    pinned=read(PARENT/'inputs-sha256.json')
    paths={HERE/'verify.py',contract_file,PARENT/'inputs-sha256.json',IDR,RTL,TYPINFO}
    paths.update(original for original,_ in src.values())
    paths.update(ROOT/r['args'][1] for group in contract['group_bindings'].values()
                 for r in group if r['kind']=='historical')
    def pins():
        for key,digest in pinned.items():
            assert sha((D/key).read_bytes())==digest,key
        return {**pinned,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}
    before=pins()
    if not args.freeze_install:
        assert before==read(HERE/'inputs-sha256.json')
    archives=ROOT/'.local'/contract['module']
    archives.mkdir(exist_ok=True)
    out=Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    source=seed['source_directory']
    for subdir in sorted({source,*seed['unit_directories']}):
        shutil.copytree(D/'recovered'/subdir,out/subdir,
                        ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
    settings=vcl.settings(manifest)
    settings.update({k:seed[k] for k in ('source_directory','unit_directories','entry_point','output_image')})
    compiled=vcl.base.carrier_compile.compile_carrier(out,settings)
    for unit in units:
        assert any(p.stat().st_size>1024 for p in out.rglob(unit+'.dcu'))
    map_text=(out/source/'build'/Path(seed['entry_point']).with_suffix('.map')).read_text()
    report=prove(native,compiled,map_text,manifest,contract,rows)
    encoded=vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer=core.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=contract['module'],claim=contract['claim'])
    for row,body in zip(layer['functions'],report['functions']):
        row['unit']=body['unit']
    installed=[r for r in manifest['pascal_layers'] if r.get('module')==contract['module']]
    if args.freeze_install:
        assert not installed
        for name,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/name).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=len(rows),bytes=report['full_native_bytes'],archive=str(out))))


if __name__=='__main__':
    main()
