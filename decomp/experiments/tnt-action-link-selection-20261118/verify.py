"""Verify the editable TNT Unicode ActionLink selector and its control methods."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
BASE = HERE.parent/'tnt-list-control-dispatch-20261118'
spec = importlib.util.spec_from_file_location('_tnt_control_dependencies',BASE/'verify.py')
previous = importlib.util.module_from_spec(spec)
spec.loader.exec_module(previous)
from address_link import address_fields,decode,image_bytes,relocation_types,replay_link
from graph_link import code_symbols

D,ROOT,vcl,read,sha = previous.D,previous.ROOT,previous.vcl,previous.read,previous.sha
prop,multi,DMT,FINALLY = previous.prop,previous.multi,previous.DMT,previous.FINALLY
carrier_contract,source_bodies = previous.carrier_contract,previous.source_bodies
MODULE='tnt-action-link-selection'
REPORT=HERE.relative_to(ROOT).as_posix()+'/proof.json'
SELECTOR=0x8D8EBC
SYSINIT=D/'reference/delphi7/Source/Rtl/Sys/SysInit.pas'
ISCLASS=0x40470C
NIL_CELL=0x8F20B8
PARENT_FACTORIES={0x48DB30:('TControl','TControlActionLink'),0x492E34:('TWinControl','TWinControlActionLink')}


def native_scope(native,index,manifest,contract):
    root,=[r for r in contract['methods'] if r['va']==SELECTOR]
    high=SELECTOR+root['size']
    for va,row in index['ranges'].items():
        if int(va)!=SELECTOR:
            assert not any(SELECTOR<c['end'] and c['start']<high for c in row['chunks'])
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        if layer.get('module')!=MODULE:
            assert not any(SELECTOR<r['va']+r['size'] and r['va']<high for r in layer['functions'])
    for row in read(ROOT/'recovery/accepted.json')['functions']:
        if row['va']==SELECTOR:
            assert REPORT in row['proof_sources'] and row['ranges']==[[SELECTOR,high]]
        else:
            assert not any(SELECTOR<hi and lo<high for lo,hi in row['ranges'])
    methods=[r for r in contract['methods'] if r['va']!=SELECTOR]
    assert all(r['va']+r['size']<=SELECTOR or r['va']>=high for r in methods)
    assert index['ranges'][str(SELECTOR)]['chunks']==root['native_chunks']==[dict(start=SELECTOR,end=high)]
    raw,graph=vcl.prior.managed.bounded(native,SELECTOR,high,0)
    assert len(raw)==root['size']
    selected=dict(root,native=raw.hex(),native_sha256=sha(raw),native_graph=graph,
                  indexed_bytes=len(raw),outside_index_bytes=0)
    metadata=multi.base.carrier.base.menu.routing.parent.metadata(native)
    batches=list(multi.native_batches(HERE,dict(contract,methods=methods),native,index,manifest,metadata))
    return selected,batches


def class_cell(pe,cell,expected,relocations):
    vmt=cell+76
    name=prop.ptr(pe,vmt-44)
    size=image_bytes(pe,name,1)[0]
    assert image_bytes(pe,name+1,size)==expected.encode('ascii')
    assert relocations.get(cell)==relocations.get(vmt-44)==3
    assert prop.ptr(pe,cell)==vmt
    return dict(name=expected,cell=cell,vmt=vmt,width=prop.ptr(pe,vmt-40))


def weak_class_storage(native,compiled,address,relc,reln):
    at=address('SysInit.PtrToNil',2)
    assert address('SysInit.TlsIndex',2)==at-4 and address('SysInit.Module',2)==at+4
    for pe,value in ((native,NIL_CELL),(compiled,at)):
        sec=pe.get_section_by_rva(value-pe.OPTIONAL_HEADER.ImageBase)
        assert sec.Name.rstrip(b'\0')==b'DATA'
        assert image_bytes(pe,value,28)==bytes(28)
    assert at not in relc and NIL_CELL not in reln
    raw,_=vcl.prior.managed.bounded(native,0x407D98,0x407DD9,0)
    offsets={i.address:i for i in decode(raw,0x407D98)}
    assert (offsets[0x407D9D].mnemonic,offsets[0x407D9D].op_str)==('mov','dword ptr [0x8f20b4], eax')
    assert (offsets[0x407DCB].mnemonic,offsets[0x407DCB].op_str)==('mov','edx, 0x8f20bc')
    assert reln.get(0x407D9E)==reln.get(0x407DCC)==3
    return dict(compiled=at,native=NIL_CELL,width=4,native_exe_startup=[0x407D9D,0x407DCB],
                typed_neighbors=['SysInit.TlsIndex','SysInit.Module'],source_data_installed=False)


def prove(compiled,native,map_text,manifest,contract,root,batches):
    names=defaultdict(set)
    for entry in vcl.base.b.b.b.map_entries(map_text,compiled):
        names[entry['symbol'],entry['segment']].add(entry['address'])

    def address(symbol,segment=1):
        va,=names[symbol,segment]
        return va

    relc,reln=relocation_types(compiled),relocation_types(native)
    installed={r['va']:r for layer in [manifest['pascal'],*manifest['pascal_layers']]
               if layer.get('module')!=MODULE for r in layer['functions']}
    rtl=read(previous.RTL)
    assert rtl['input_sha256']==sha(native.__data__)
    catalogue={(r['symbol'],int(r['address'],16)) for k in ('matches','identities') for r in rtl[k]}
    finally_c=address('System.@HandleFinally')
    bounds=code_symbols(map_text,compiled,'TntActnList',allow_methods=True)
    at=address(root['symbol'])
    code,graph=vcl.prior.managed.bounded(compiled,at,bounds[at]['upper_bound'],0)
    raw=bytes.fromhex(root['native'])
    assert len(code)==len(raw)==root['size']
    emitted={f.offset:f for f in address_fields(decode(code,at),at,compiled)}
    native_fields={f.offset:f for f in address_fields(decode(raw,SELECTOR),SELECTOR,native)}
    known={}
    widths=[]
    for offset,va,name,width in root['classes']:
        a,b=emitted[offset],native_fields[offset]
        assert a.kind==b.kind=='image_memory' and a.read_width==b.read_width==4 and b.target==va
        ca=class_cell(compiled,a.target,name,relc)
        na=class_cell(native,va,name,reln)
        assert ca['width']==na['width']==width
        known[a.target]=va
        widths.append(dict(offset=offset,compiled=ca,native=na))
    sentinel=weak_class_storage(native,compiled,address,relc,reln)
    assert (emitted[0x1F].kind,native_fields[0x1F].kind)==('image_memory','image_memory')
    assert emitted[0x1F].target==sentinel['compiled'] and native_fields[0x1F].target==sentinel['native']
    known[sentinel['compiled']]=sentinel['native']
    type_predicate=installed[ISCLASS]
    assert type_predicate['map_symbol']=='System.@IsClass'
    assert sha(image_bytes(native,ISCLASS,type_predicate['size']))==type_predicate['baseline_sha256']
    known[address('System.@IsClass')]=ISCLASS
    patches=vcl.base.p.prove_body(code,at,compiled,raw,SELECTOR,native,known)
    assert {p['native_target'] for p in patches if p['evidence']=='pinned_symbol_binding'}==set(known.values())
    root_proof=dict(root,name=root['method'],map_symbol=root['symbol'],compiled_va=at,code=code.hex(),
                    compiled_sha256=sha(code),graph=graph,patches=patches,instruction_sizes=[i.size for i in decode(code,at)],
                    compiled_finally_handlers=[],status='full_pascal_exact')
    assert replay_link(code,at,compiled,SELECTOR,vcl.proof(root_proof))==raw
    results=[root_proof]
    abi=dict(selector=dict(class_cells=widths,weak_class_storage=sentinel))
    for group,rows in batches:
        assert group['dispatch']=='dmt'
        owners=code_symbols(map_text,compiled,group['unit'],allow_methods=True)
        bindings={address(group['unit']+'.'+row['method']):row['va'] for row in rows}
        evidence=[]
        for w in group['bindings']:
            va,kind,args=w['va'],w['kind'],w['args']
            symbol,extra=args[0],{}
            ca=address(symbol)
            if kind=='selector':
                assert (va,ca,symbol)==(SELECTOR,at,root['symbol'])
            elif kind=='installed':
                saved=installed[va]
                assert (symbol,*args[1:])==(saved['map_symbol'],saved['size'],saved['baseline_sha256'])
                assert sha(image_bytes(native,va,saved['size']))==saved['baseline_sha256']
            elif kind=='catalog':
                assert (symbol,va) in catalogue
            elif kind=='parent_factory':
                owner,result_class=PARENT_FACTORIES[va]
                cv,nv=vcl.prior.class_identity(compiled,native,owner)
                left,right=DMT(compiled,cv,relc)[-39],DMT(native,nv,reln)[-39]
                assert (left['va'],right['va'])==(ca,va)
                a,b=image_bytes(compiled,ca,6),image_bytes(native,va,6)
                x,=address_fields(decode(a,ca),ca,compiled)
                y,=address_fields(decode(b,va),va,native)
                ca_type,na_type=class_cell(compiled,x.target,result_class,relc),class_cell(native,y.target,result_class,reln)
                assert ca_type['width']==na_type['width']
                proof=vcl.base.p.prove_body(a,ca,compiled,b,va,native,{x.target:y.target})
                assert len(proof)==1
                extra=dict(compiled_entry=left,native_entry=right,return_class=result_class,source_credit=0)
            else:
                raise ValueError(f'Unsupported ActionLink dependency {kind}')
            assert ca not in bindings or bindings[ca]==va
            bindings[ca]=va
            evidence.append(dict(w,compiled_va=ca,evidence=extra))
        abi[group['unit']+':dmt']=evidence
        for row in rows:
            va=row['va']
            sym=group['unit']+'.'+row['method']
            ca=address(sym)
            cv,nv=vcl.prior.class_identity(compiled,native,row['cls'])
            assert nv==row['vmt'] and prop.ptr(compiled,cv-40)==prop.ptr(native,nv-40)==row['width']
            cell=DMT(compiled,cv,relc)[row['slot']]
            assert cell['va']==ca
            code,graph=vcl.prior.managed.bounded(compiled,ca,owners[ca]['upper_bound'],finally_c)
            raw=bytes.fromhex(row['native'])
            patches=vcl.base.p.prove_body(code,ca,compiled,raw,va,native,bindings,finally_handlers=(FINALLY,))
            link=dict(row,name=row['method'],unit=group['unit'],map_symbol=sym,symbol=sym,compiled_va=ca,
                      compiled_dmt_cell=cell['cell'],compiled_sha256=sha(code),code=code.hex(),graph=graph,patches=patches,
                      instruction_sizes=[i.size for i in decode(code,ca)],
                      compiled_finally_handlers=[finally_c] if graph['frames'] else [],status='full_pascal_exact')
            assert replay_link(code,ca,compiled,va,vcl.proof(link))==raw
            results.append(link)
    results.sort(key=lambda r:r['va'])
    size,indexed=sum(r['size'] for r in results),sum(r['indexed_bytes'] for r in results)
    return dict(schema=1,module=MODULE,functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=indexed,outside_index_bytes=size-indexed,abi=abi,source_edit_completed=False,runtime_tested=False)


def main():
    here = HERE
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence',type=Path)
    phase.add_argument('--freeze-install',action='store_true')
    args = parser.parse_args()
    contract_file = here/'contract.json'
    contract = read(contract_file)
    native,index,manifest,_ = vcl.base.p.inputs()
    root, batches = native_scope(native,index,manifest,contract)
    if args.native_evidence:
        with args.native_evidence.open('xb') as out:
            out.write(vcl.ENC([root,*[row for _,rows in batches for row in rows]]))
        return
    sysinit = SYSINIT.read_text(encoding='latin1')
    assert 'PtrToNil: Pointer = nil;' in sysinit and 'Module: TLibModule = (' in sysinit
    source_dir = contract['source_directory']
    carrier, carrier_proof, upstream = carrier_contract(source_dir)
    unit_dir = D/'recovered'/source_dir
    origin = read(upstream)['sources'] if upstream else None
    units = sorted({'TntActnList',*(group['unit'] for group,_ in batches)})
    seed, = [row for row in manifest['pascal_layers'] if row.get('module') == carrier.MODULE]
    pinned_units = {r['path']:r['sha256'] for r in seed['sources']}
    parsed = {}
    paths = {HERE/'verify.py',BASE/'verify.py',BASE/'inputs-sha256.json',SYSINIT,contract_file,
             carrier_proof/'inputs-sha256.json'}
    if upstream:
        paths.add(upstream)
    for unit in units:
        filename = unit+'.pas'
        source = unit_dir/filename
        digest = sha(source.read_bytes())
        assert digest == pinned_units[f'{source_dir}/{filename}']
        if origin:
            assert not origin[filename]['modified'] and digest == origin[filename]['sha256']
        else:
            original = D/'reference/delphi7/Source/Rtl/Common'/filename
            assert source.read_bytes() == original.read_bytes()
            paths.add(original)
        parsed[unit] = source_bodies(source)
        paths.add(source)
    for group,rows in batches:
        paths.update(ROOT/r['args'][1] for r in group['bindings'] if r['kind'] == 'historical')
        for row in rows:
            body, = parsed[group['unit']][row['method']]
            assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)

    selector, = parsed['TntActnList'][root['method']]
    assert 'InheritedLinkClass' in selector and 'Result := TTntControlActionLink;' in selector
    assert not re.search(r'(?im)^\s*(asm|assembler)\b', selector)
    inherited = {}
    for proof in (carrier_proof,BASE):
        for path,digest in read(proof/'inputs-sha256.json').items():
            assert path not in inherited or inherited[path]==digest, path
            inherited[path]=digest
    def pins():
        for path,digest in inherited.items():
            assert sha((D/path).read_bytes())==digest,path
        return {**inherited,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}
    before = pins()
    if not args.freeze_install:
        assert before==read(here/'inputs-sha256.json')
    archives = ROOT/'.local'/contract['module']
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    shutil.copytree(unit_dir,out/source_dir,ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
    settings = carrier.settings(manifest)
    compiled = carrier.base.carrier_compile.compile_carrier(out,settings)
    for unit in units:
        assert any(path.stat().st_size > 1024 for path in out.rglob(unit+'.dcu'))
    map_text = (out/source_dir/'build'/Path(settings['entry_point']).with_suffix('.map')).read_text()
    report = prove(compiled,native,map_text,manifest,contract,root,batches)
    assert report['matched_count']==len(contract['methods'])
    encoded = vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer = multi.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=contract['module'],claim=contract['claim'])
    for row,body in zip(layer['functions'],report['functions']):
        row['unit']=body['unit']
    installed = [r for r in manifest['pascal_layers'] if r.get('module')==contract['module']]
    if args.freeze_install:
        assert not installed
        for filename,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (here/filename).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (here/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=report['matched_count'],bytes=report['full_native_bytes'],archive=str(out))))


if __name__ == '__main__':
    main()
