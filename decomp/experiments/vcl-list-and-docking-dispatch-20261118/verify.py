"""Verify Delphi list-box text, page docking and drag dispatch."""
import argparse
from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
BASE = HERE.parent/'vcl-winapi-dispatch-20261118'
spec = importlib.util.spec_from_file_location('_vcl_list_dispatch',BASE/'verify.py')
multi = importlib.util.module_from_spec(spec)
spec.loader.exec_module(multi)
from address_link import decode,image_bytes,relocation_types,replay_link
from graph_link import code_symbols
import rtl_catalog

D,ROOT,vcl,read,sha = multi.D,multi.ROOT,multi.vcl,multi.read,multi.sha
FINALLY = multi.base.NATIVE_FINALLY
PROPERTY = HERE.parent/'vcl-property-and-named-methods-20261118'
OBSERVATIONS = HERE.parent/'native-index-audit-20261116/entries/entries.json'
prop_spec = importlib.util.spec_from_file_location('_vcl_tabsheet_property',PROPERTY/'verify.py')
prop = importlib.util.module_from_spec(prop_spec)
prop_spec.loader.exec_module(prop)
ROLE = dict(unit='ComCtrls',cls='TTabSheet',property='TabVisible',accessor='set',property_type=[3,'Boolean'])


def prove_batches(compiled,native,map_text,manifest,index,contract,batches):
    names=defaultdict(set)
    for row in vcl.base.b.b.b.map_entries(map_text,compiled):
        if row['segment']==1:
            names[row['symbol']].add(row['address'])

    def address(symbol):
        at,=names[symbol]
        return at

    def class_pair(name,width):
        cv,nv=vcl.prior.class_identity(compiled,native,name)
        assert prop.ptr(compiled,cv-40)==prop.ptr(native,nv-40)==width
        return cv,nv

    relc,reln=relocation_types(compiled),relocation_types(native)
    finally_c=address('System.@HandleFinally')
    installed={r['va']:r for layer in [manifest['pascal'],*manifest['pascal_layers']]
               if layer.get('module')!=contract['module'] for r in layer['functions']}
    results, witnesses = [], {}
    for group, rows in batches:
        owners=code_symbols(map_text,compiled,group['unit'],allow_methods=True)
        bindings={address(group['unit']+'.'+row['method']):row['va'] for row in rows}
        proven=[]
        for witness in group['bindings']:
            va,kind,args=witness['va'],witness['kind'],witness['args']
            symbol=args[0]
            at=address(symbol)
            detail={}
            if kind=='installed':
                _,size,digest=args
                old=installed[va]
                assert (old['map_symbol'],old['size'],old['baseline_sha256'])==(symbol,size,digest)
                assert sha(image_bytes(native,va,size))==digest
            elif kind=='historical':
                assert vcl.historical_pair(args[1],symbol,va)
            elif kind=='import_thunk':
                _,dll,export=args
                bound,detail=vcl.prior.terminals(compiled,native,{symbol:at},dict(terminals=[
                    dict(symbol=symbol,va=va,evidence=[
                        dict(kind='complete6byte_import_thunk_identity',dll=dll,entry=export)])]))
                assert bound=={at:va}
            elif kind=='rtl_copy':
                assert (symbol,va)==('SysUtils.StrCopy',0x40D6CC)
                assert index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+40)]
                limit=code_symbols(map_text,compiled,'SysUtils',allow_methods=True)[at]['upper_bound']
                labels={r['address'] for r in read(OBSERVATIONS)['records'] if r['source']=='idr' and
                        r['name'].casefold()=='sysutils.strcopy' and r['valid_name'] and r['offset_consistent']}
                assert at+40<=limit and labels=={va}
                code,raw=image_bytes(compiled,at,40),image_bytes(native,va,40)
                assert code==raw and len(raw)==40
                for pe,root in ((compiled,at),(native,va)):
                    ranges=[]
                    for section in pe.sections:
                        start=pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress
                        ranges.append((start,start+section.Misc_VirtualSize))
                    assert rtl_catalog.cfg(raw,root,ranges)==(True,[])
                assert not vcl.base.p.prove_body(code,at,compiled,raw,va,native,{})
                detail=dict(size=40,sha256=sha(raw),parameter_types=['PChar','PChar'],source_credit=0)
            elif kind=='accepted_tab_visible':
                cv,nv=class_pair('TTabSheet',552)
                ca,cell_c=prop.property_slot(compiled,cv,ROLE,relc)
                na,cell_n=prop.property_slot(native,nv,ROLE,reln)
                assert (ca,na)==(at,va)
                item=installed[va]
                assert sha(image_bytes(native,va,item['size']))==item['baseline_sha256']
                detail=dict(role=ROLE,compiled_cell=cell_c,native_cell=cell_n,installed_symbol=item['map_symbol'])
            else:
                raise ValueError(f'Unsupported binding {kind}')
            assert at not in bindings or bindings[at]==va
            bindings[at]=va
            proven.append(dict(witness,compiled_va=at,evidence=detail))
        witnesses[f'{group["unit"]}:{group["dispatch"]}']=proven
        for row in rows:
            va=row['va']
            symbol=group['unit']+'.'+row['method']
            at=address(symbol)
            cv,nv=class_pair(row['cls'],row['width'])
            assert nv==row['vmt']
            if group['dispatch']=='dmt':
                entry=multi.winapi.dynamic.dmt(compiled,cv,relc)[row['slot']]
                assert entry['va']==at
                cell=entry['cell']
            else:
                cell=cv+row['slot']
                assert relc.get(cell)==3 and prop.ptr(compiled,cell)==at
            code,graph=vcl.prior.managed.bounded(compiled,at,owners[at]['upper_bound'],finally_c)
            raw=bytes.fromhex(row['native'])
            patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,bindings,finally_handlers=(FINALLY,))
            link=dict(row,name=row['method'],unit=group['unit'],dispatch=group['dispatch'],symbol=symbol,
                      map_symbol=symbol,compiled_va=at,compiled_dispatch_cell=cell,graph=graph,code=code.hex(),
                      compiled_sha256=sha(code),patches=patches,instruction_sizes=[i.size for i in decode(code,at)],
                      compiled_finally_handlers=[finally_c] if graph['frames'] else [],status='full_pascal_exact')
            assert replay_link(code,at,compiled,va,vcl.proof(link))==raw
            results.append(link)
    results.sort(key=lambda r:r['va'])
    size,indexed=sum(r['size'] for r in results),sum(r['indexed_bytes'] for r in results)
    return dict(schema=1,module=contract['module'],functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=indexed,outside_index_bytes=size-indexed,abi=witnesses,source_edit_completed=False,runtime_tested=False)


base, winapi, native_batches = multi.base, multi.winapi, multi.native_batches


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence',type=Path)
    phase.add_argument('--freeze-install',action='store_true')
    args = parser.parse_args()
    contract_file = HERE/'contract.json'
    contract = read(contract_file)
    native,index,manifest,_ = vcl.base.p.inputs()
    metadata = base.carrier.base.menu.routing.parent.metadata(native)
    batches = list(native_batches(HERE,contract,native,index,manifest,metadata))
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC([row for _,rows in batches for row in rows]))
        return
    unit_names = sorted({group['unit'] for group,_ in batches})
    source_catalog = {unit:base.bodies_for_unit(unit) for unit in unit_names}
    for group,rows in batches:
        _,bodies = source_catalog[group['unit']]
        for row in rows:
            body, = bodies[row['method']]
            assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)

    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == winapi.dynamic.full.SEED]
    prior_pins = read(BASE/'inputs-sha256.json')
    paths = {HERE/'verify.py',BASE/'inputs-sha256.json',BASE/'verify.py',contract_file,
             PROPERTY/'verify.py',OBSERVATIONS,Path(rtl_catalog.__file__)}
    paths.update(original for original,_ in source_catalog.values())
    for group,_ in batches:
        paths.update(ROOT/r['args'][1] for r in group['bindings'] if r['kind'] == 'historical')
    def pins():
        for relative,expected in prior_pins.items():
            assert sha((D/relative).read_bytes()) == expected, relative
        return {**prior_pins,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(HERE/'inputs-sha256.json')
    archives = ROOT/'.local'/contract['module']
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    source = seed['source_directory']
    for name in sorted({source,*seed['unit_directories']}):
        shutil.copytree(D/'recovered'/name,out/name,
                        ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
    settings = vcl.settings(manifest)
    settings.update({key:seed[key] for key in ('source_directory','unit_directories','entry_point','output_image')})
    compiled = vcl.base.carrier_compile.compile_carrier(out,settings)
    for unit in unit_names:
        assert any(path.stat().st_size>1024 for path in out.rglob(unit+'.dcu'))
    map_path = out/source/'build'/Path(seed['entry_point']).with_suffix('.map')
    report = prove_batches(compiled,native,map_path.read_text(),manifest,index,contract,batches)
    assert report['matched_count']==len(contract['methods'])
    encoded = vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    layer=base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=contract['module'],claim=contract['claim'])
    for row,body in zip(layer['functions'],report['functions']):
        row['unit']=body['unit']
    installed=[r for r in manifest['pascal_layers'] if r.get('module')==contract['module']]
    if args.freeze_install:
        assert not installed
        for filename,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/filename).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=report['matched_count'],bytes=report['full_native_bytes'],archive=str(out))))


if __name__ == '__main__':
    main()
