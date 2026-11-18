"""Verify editable TNT list methods and their independently bound native dependencies."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
BASE = HERE.parent/'tnt-wide-controls-and-classes-20261118'
spec = importlib.util.spec_from_file_location('_tnt_list_carrier',BASE/'verify.py')
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
from address_link import address_fields,decode,image_bytes,relocation_types,replay_link
from graph_link import code_symbols

D,ROOT,vcl,read,sha = base.D,base.ROOT,base.vcl,base.read,base.sha
MODULE = 'tnt-list-control-dispatch'
WIDE = HERE.parent/'fast-tnt-131/runtime.py'
PROPERTY = HERE.parent/'vcl-property-and-named-methods-20261118'
prop = base.load('_tnt_semantic_accessors',PROPERTY/'verify.py')
wide = base.load('_tnt_wide_intrinsic',WIDE)
CLASSES = D/'reference/delphi7/Source/Rtl/Common/Classes.pas'
RTL = D/'reference/library_matches.json'
OBSERVATIONS = HERE.parent/'native-index-audit-20261116/entries/entries.json'
FINALLY = base.multi.base.NATIVE_FINALLY
DMT = base.multi.winapi.dynamic.dmt
FIELDS = {0x8DE714:('TTntCustomComboBox',688,0x298),0x8DE824:('TTntListBoxStrings',32,0x1C)}


def pool_boundary(native,compiled,map_text,address,native_index):
    at,va=address('Classes.FreeObjectInstance'),0x42F4FC
    compiled_cell,native_cell=address('Classes.InstFreeList',2),0x8FFD48
    assert native_index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+19)]
    ids = defaultdict(set)
    for row in read(OBSERVATIONS)['records']:
        if row['source']=='idr' and row['valid_name'] and row['offset_consistent']:
            ids[row['name'].casefold()].add(row['address'])
    assert ids['classes.freeobjectinstance']=={va}
    assert ids['classes.makeobjectinstance']=={0x42F464}
    upper=code_symbols(map_text,compiled,'Classes',allow_methods=True)
    code,graph=vcl.prior.managed.bounded(compiled,at,upper[at]['upper_bound'],0)
    raw,native_graph=vcl.prior.managed.bounded(native,va,va+19,0)
    assert len(raw)==len(code)==19
    make=address('Classes.MakeObjectInstance')
    for pe,root,limit,cell in ((native,0x42F464,va,native_cell),
                               (compiled,make,upper[make]['upper_bound'],compiled_cell)):
        section=pe.get_section_by_rva(cell-pe.OPTIONAL_HEADER.ImageBase)
        assert section.Name.rstrip(b'\0')==b'BSS' and section.Characteristics&0x80000000
        blob,_=vcl.prior.managed.bounded(pe,root,limit,0)
        instructions=list(decode(blob,root))
        references=[r for r in address_fields(instructions,root,pe) if r.target==cell]
        pointer,=references
        assert pointer.kind=='image_immediate' and pointer.offset==7 and pointer.width==4
        assert [(i.address-root,i.mnemonic,i.op_str) for i in instructions if '[edi]' in i.op_str]==[
            (0x0B,'cmp','dword ptr [edi], 0'),(0x61,'mov','eax, dword ptr [edi]'),
            (0x66,'mov','dword ptr [edi], ebx'),(0x7C,'mov','eax, dword ptr [edi]'),
            (0x7E,'mov','ebx, dword ptr [edi]'),(0x83,'mov','dword ptr [edi], edx')]
    span=dict(rebuilt=compiled_cell,native=native_cell,size=4)
    patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,{},spans=(span,))
    data=[p for p in patches if p['evidence']=='typed_symbol_span_4']
    assert len(data)==2 and {p['literal_read'] for p in data}=={False,True}
    return dict(kind='retained_callback_pool',native_graph=native_graph,compiled_graph=graph,
                data=span,patches=patches,source_credit=0)


def prove_groups(compiled,native,map_text,manifest,index,contract,batches):
    entries=defaultdict(set)
    for r in vcl.base.b.b.b.map_entries(map_text,compiled):
        entries[r['symbol'],r['segment']].add(r['address'])

    def address(symbol,segment=1):
        at,=entries[symbol,segment]
        return at

    def class_pair(name,width):
        cv,nv=vcl.prior.class_identity(compiled,native,name)
        assert prop.ptr(native,nv-40)==prop.ptr(compiled,cv-40)==width
        return cv,nv

    relc,reln=relocation_types(compiled),relocation_types(native)
    finally_c=address('System.@HandleFinally')
    installed={r['va']:r for layer in [manifest['pascal'],*manifest['pascal_layers']]
               if layer.get('module')!=MODULE for r in layer['functions']}
    rtl=read(RTL)
    assert rtl['input_sha256']==sha(native.__data__)
    catalogue={(r['symbol'],int(r['address'],16)) for kind in ('matches','identities') for r in rtl[kind]}
    std_symbols=code_symbols(map_text,compiled,'TntStdCtrls',allow_methods=True)
    map_bounds=dict(std_symbols)
    map_bounds.update(code_symbols(map_text,compiled,'TntControls',allow_methods=True))
    results, all_evidence = [], {}
    for group, rows in batches:
        known={address(group['unit']+'.'+r['method']):r['va'] for r in rows}
        evidence=[]
        for entry in group['bindings']:
            target,kind,args=entry['va'],entry['kind'],entry['args']
            symbol=args[0]
            at=address(symbol)
            detail={}
            if kind=='installed':
                _,size,digest=args
                item=installed[target]
                assert (item['map_symbol'],item['size'],item['baseline_sha256'])==(symbol,size,digest)
                assert sha(image_bytes(native,target,size))==digest
            elif kind=='catalog':
                assert (symbol,target) in catalogue
            elif kind=='historical':
                assert vcl.historical_pair(args[1],symbol,target)
            elif kind=='import_thunk':
                _,dll,export=args
                bound, detail=vcl.prior.terminals(compiled,native,{symbol:at},dict(terminals=[
                    dict(symbol=symbol,va=target,evidence=[
                        dict(kind='complete6byte_import_thunk_identity',dll=dll,entry=export)])]))
                assert bound=={at:target}
            elif kind=='existing_field':
                owner,width,offset=FIELDS[target]
                cv,nv=class_pair(owner,width)
                prior=installed[target]
                assert prior['unit']=='C3NativePrimitives'
                blob,graph=vcl.prior.managed.bounded(compiled,at,std_symbols[at]['upper_bound'],0)
                assert len(blob)==prior['size'] and sha(blob)==prior['baseline_sha256']
                raw=image_bytes(native,target,prior['size'])
                assert raw==blob and not vcl.base.p.prove_body(blob,at,compiled,raw,target,native,{})
                read_field,ret=decode(blob,at)
                assert read_field.mnemonic=='mov' and read_field.op_str==f'eax, dword ptr [eax + {offset:#x}]'
                assert ret.mnemonic=='ret' and offset+4<=width
                detail=dict(native_class=nv,compiled_class=cv,field_offset=offset,borrowed_pointer_bytes=4,graph=graph,source_credit=0)
                if target==0x8DE714:
                    combo_c,combo_n=class_pair('TTntComboBox',688)
                    role=dict(unit='TntStdCtrls',cls='TTntComboBox',property='Items',accessor='get',property_type=[7,'TTntStrings'])
                    ma,mc=prop.property_slot(compiled,combo_c,role,relc)
                    na,nc=prop.property_slot(native,combo_n,role,reln)
                    assert (ma,na)==(at,target)
                    detail.update(compiled_rtti_cell=mc,native_rtti_cell=nc)
            elif kind=='retained_wide':
                bound,detail=wide.pin(compiled,native,{symbol:at},index)
                assert bound=={at:target}
            elif kind=='retained_listbox':
                class_name='TCustomListBox'
                cv,nv=vcl.prior.class_identity(compiled,native,class_name)
                assert prop.ptr(compiled,cv-40)==prop.ptr(native,nv-40)
                left,right=DMT(compiled,cv,relc)[393],DMT(native,nv,reln)[393]
                assert (left['va'],right['va'])==(at,target)
                detail=dict(selector=393,compiled=left,native=right,source_credit=0)
            elif kind=='retained_pool':
                detail=pool_boundary(native,compiled,map_text,address,index)
            else:
                raise ValueError(f'Unsupported TNT dependency {kind}')
            assert at not in known or known[at]==target
            known[at]=target
            evidence.append(dict(entry,compiled_va=at,evidence=detail))
        all_evidence[f'{group["unit"]}:{group["dispatch"]}']=evidence

        for row in rows:
            va=row['va']
            symbol=group['unit']+'.'+row['method']
            at=address(symbol)
            cv,nv=class_pair(row['cls'],row['width'])
            assert nv==row['vmt']
            if group['dispatch']=='dmt':
                slot=DMT(compiled,cv,relc)[row['slot']]
                assert slot['va']==at
                cell=slot['cell']
            else:
                cell=cv+row['slot']
                assert relc.get(cell)==3 and prop.ptr(compiled,cell)==at
            blob,graph=vcl.prior.managed.bounded(compiled,at,map_bounds[at]['upper_bound'],finally_c)
            raw=bytes.fromhex(row['native'])
            patches=vcl.base.p.prove_body(blob,at,compiled,raw,va,native,known,finally_handlers=(FINALLY,))
            link=dict(row,name=row['method'],unit=group['unit'],dispatch=group['dispatch'],symbol=symbol,
                      map_symbol=symbol,compiled_va=at,compiled_dispatch_cell=cell,graph=graph,code=blob.hex(),
                      compiled_sha256=sha(blob),patches=patches,instruction_sizes=[i.size for i in decode(blob,at)],
                      compiled_finally_handlers=[finally_c] if graph['frames'] else [],status='full_pascal_exact')
            assert replay_link(blob,at,compiled,va,vcl.proof(link))==raw
            results.append(link)
    results.sort(key=lambda r:r['va'])
    size,indexed=sum(r['size'] for r in results),sum(r['indexed_bytes'] for r in results)
    return dict(schema=1,module=contract['module'],functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=indexed,outside_index_bytes=size-indexed,abi=all_evidence,source_edit_completed=False,runtime_tested=False)


multi, MULTI = base.multi, base.MULTI
carrier_contract, source_bodies = base.carrier_contract, base.source_bodies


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
    metadata = multi.base.carrier.base.menu.routing.parent.metadata(native)
    batches = list(multi.native_batches(here,contract,native,index,manifest,metadata))
    if args.native_evidence:
        with args.native_evidence.open('xb') as out:
            out.write(vcl.ENC([row for _,rows in batches for row in rows]))
        return
    declarations = CLASSES.read_text(encoding='latin1')
    assert 'PObjectInstance(ObjectInstance)^.Next := InstFreeList;' in declarations
    assert 'InstFreeList := ObjectInstance;' in declarations
    source_dir = contract['source_directory']
    carrier, carrier_proof, upstream = carrier_contract(source_dir)
    unit_dir = D/'recovered'/source_dir
    origin = read(upstream)['sources'] if upstream else None
    units = sorted({group['unit'] for group,_ in batches})
    seed, = [row for row in manifest['pascal_layers'] if row.get('module') == carrier.MODULE]
    pinned_units = {r['path']:r['sha256'] for r in seed['sources']}
    parsed = {}
    paths = {HERE/'verify.py',BASE/'verify.py',BASE/'inputs-sha256.json',WIDE,CLASSES,OBSERVATIONS,PROPERTY/'verify.py',
             PROPERTY/'inputs-sha256.json',contract_file,
             MULTI/'inputs-sha256.json',carrier_proof/'inputs-sha256.json'}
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

    inherited = {}
    for proof in (MULTI,carrier_proof,BASE,PROPERTY):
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
    report = prove_groups(compiled,native,map_text,manifest,index,contract,batches)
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
