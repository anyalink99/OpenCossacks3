"""Recover Delphi common-control ListView message wrappers from source."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE=Path(__file__).resolve().parent
BASE=HERE.parent/'vcl-property-and-named-methods-20261118'
spec=importlib.util.spec_from_file_location('_commctrl_pinned_proofs',BASE/'verify.py')
base=importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
from address_link import decode,image_bytes,replay_link
from graph_link import code_symbols

D,ROOT,vcl,read,sha=base.D,base.ROOT,base.vcl,base.read,base.sha
MODULE='commctrl-listview-methods'
REPORT=HERE.relative_to(ROOT).as_posix()+'/proof.json'
CARRIER='pascal-commctrl-listview'
ENTRY='CommCtrlListViewProbe.dpr'
ORIGINAL=D/'reference/delphi7/Source/Rtl/Win/CommCtrl.pas'
WINDOWS=D/'reference/delphi7/Source/Rtl/Win/Windows.pas'
FROZEN=HERE.parent/'official-vcl-142/proof.json'
SEND=0x408D2C
MAKE_LONG=0x408F18


def native_evidence(native,index,manifest,contract):
    spans={row['va']:row['va']+row['size'] for row in contract['methods']}
    ordered=sorted(spans.items())
    assert len(spans)==len(contract['methods'])
    assert all(end<=lo for (_,end),(lo,_) in zip(ordered,ordered[1:]))
    def overlaps(lo,hi,va):
        return lo<spans[va] and va<hi
    for owner,info in index['ranges'].items():
        assert not any(overlaps(r['start'],r['end'],va) for r in info['chunks'] for va in spans if int(owner)!=va)
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        if layer.get('module')!=MODULE:
            assert not any(overlaps(r['va'],r['va']+r['size'],va) for r in layer['functions'] for va in spans)
    for r in read(ROOT/'recovery/accepted.json')['functions']:
        if r['va'] in spans:
            assert REPORT in r['proof_sources'] and r['ranges']==[[r['va'],spans[r['va']]]]
        else:
            assert not any(overlaps(lo,hi,va) for lo,hi in r['ranges'] for va in spans)
    frozen=read(FROZEN)['zero_credit_dependencies']
    rows={}
    for method in contract['methods']:
        va,size,symbol=method['va'],method['size'],method['symbol']
        assert symbol=='CommCtrl.'+method['method']
        archive,=[r for r in frozen if r['symbol']==symbol and {x['va'] for x in r['hits']}=={va}]
        chunks=index['ranges'][str(va)]['chunks']
        assert chunks==method['native_chunks']==[dict(start=va,end=va+size)]
        raw,graph=vcl.prior.managed.bounded(native,va,va+size,base.core.base.NATIVE_FINALLY)
        assert len(raw)==size==archive['full_size'] and raw.hex()==archive['native']
        targets={p['native_target'] for p in archive['patches'] if p['evidence']=='pinned_symbol_binding'}
        assert SEND in targets and targets<={SEND,MAKE_LONG}
        rows[symbol]=dict(method,native=raw.hex(),native_sha256=sha(raw),native_graph=graph,
                          indexed_bytes=size,outside_index_bytes=0)
    return rows


def prove(native,compiled,map_text,rows):
    entries=vcl.base.b.b.b.map_entries(map_text,compiled)
    def address(*names):
        at,={r['address'] for r in entries if r['symbol'] in names and r['segment']==1}
        return at
    send=address('Windows.SendMessage','Windows.SendMessageA')
    known,term=vcl.prior.terminals(compiled,native,{'Windows.SendMessageA':send},dict(terminals=[
        dict(symbol='Windows.SendMessageA',va=SEND,evidence=[
            dict(kind='complete6byte_import_thunk_identity',dll='user32.dll',entry='SendMessageA')])
    ]))
    make=address('Windows.MakeLong')
    original,=[r for r in read(FROZEN)['zero_credit_dependencies']
               if r['symbol']=='Windows.MakeLong' and {x['va'] for x in r['hits']}=={MAKE_LONG}]
    helper_size=original['full_size']
    helper_native,helper_graph=vcl.prior.managed.bounded(native,MAKE_LONG,MAKE_LONG+helper_size,
                                                        base.core.base.NATIVE_FINALLY)
    helper_compiled,_=vcl.prior.managed.bounded(compiled,make,make+helper_size,base.core.base.NATIVE_FINALLY)
    assert len(helper_native)==len(helper_compiled)==helper_size and helper_native.hex()==original['native']
    assert helper_native==helper_compiled
    assert vcl.base.p.prove_body(helper_compiled,make,compiled,helper_native,MAKE_LONG,native,{})==[]
    known[make]=MAKE_LONG
    helper=dict(symbol='Windows.MakeLong',native_va=MAKE_LONG,compiled_va=make,size=helper_size,
                sha256=sha(helper_native),native_graph=helper_graph,source_credit=0)

    symbols=code_symbols(map_text,compiled,'CommCtrl',allow_methods=True)
    results=[]
    for symbol,row in rows.items():
        at,va=address(symbol),row['va']
        code,graph=vcl.prior.managed.bounded(compiled,at,symbols[at]['upper_bound'],base.core.base.NATIVE_FINALLY)
        raw=bytes.fromhex(row['native'])
        patches=vcl.base.p.prove_body(code,at,compiled,raw,va,native,known)
        assert SEND in {r['native_target'] for r in patches if r['evidence']=='pinned_symbol_binding'}
        link=dict(row,name=row['method'],map_symbol=symbol,compiled_va=at,graph=graph,code=code.hex(),
                  compiled_sha256=sha(code),patches=patches,instruction_sizes=[i.size for i in decode(code,at)],
                  compiled_finally_handlers=[],status='full_pascal_exact')
        assert replay_link(code,at,compiled,va,vcl.proof(link))==raw
        results.append(link)
    size=sum(r['size'] for r in results)
    return dict(schema=1,module=MODULE,functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=size,outside_index_bytes=0,abi=dict(call_thunk=term,retained_helper=helper),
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
    rows=native_evidence(native,index,manifest,contract)
    if args.native_evidence:
        with args.native_evidence.open('xb') as output:
            output.write(vcl.ENC(rows))
        return
    recovered=D/'recovered'
    directory=recovered/CARRIER
    source=directory/'CommCtrl.pas'
    assert source.read_bytes()==ORIGINAL.read_bytes()
    code=re.split(r'(?im)^implementation\s*$',source.read_text(encoding='latin1'),maxsplit=1)[1]
    for r in rows.values():
        body,=re.findall(rf'(?ims)^(?:function|procedure) {re.escape(r["method"])}\b.*?(?=^end;)',code)
        assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
    windows=WINDOWS.read_text(encoding='latin1')
    assert 'function MakeLong(A, B: Word): Longint;\nbegin\n  Result := A or B shl 16;' in windows

    pins_parent=read(BASE/'inputs-sha256.json')
    carrier_paths=[source,directory/ENTRY,directory/'.gitattributes']
    paths=[HERE/'verify.py',BASE/'inputs-sha256.json',contract_file,FROZEN,ORIGINAL,WINDOWS,*carrier_paths]
    def pins():
        for key,digest in pins_parent.items():
            assert sha((D/key).read_bytes())==digest,key
        return {**pins_parent,**{p.relative_to(D).as_posix():sha(p.read_bytes()) for p in paths}}
    before=pins()
    if not args.freeze_install:
        assert before==read(HERE/'inputs-sha256.json')
    archives=ROOT/'.local'/MODULE
    archives.mkdir(exist_ok=True)
    out=Path(tempfile.mkdtemp(prefix='proof-',dir=archives))
    shutil.copytree(directory,out/CARRIER,ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
    settings=vcl.settings(manifest)
    settings.update(source_directory=CARRIER,unit_directories=[CARRIER],
                    entry_point=ENTRY,output_image='CommCtrlListViewProbe.dll')
    compiled=vcl.base.carrier_compile.compile_carrier(out,settings)
    assert any(p.stat().st_size>1024 for p in out.rglob('CommCtrl.dcu'))
    text=(out/CARRIER/'build/CommCtrlListViewProbe.map').read_text()
    report=prove(native,compiled,text,rows)
    encoded=vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    seed,=[r for r in manifest['pascal_layers'] if r.get('module')=='official-vcl-142']
    layer=base.core.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=MODULE,claim=contract['claim'],source_directory=CARRIER,
                 unit_directories=[CARRIER],entry_point=ENTRY,output_image='CommCtrlListViewProbe.dll',
                 sources=[dict(path=p.relative_to(recovered).as_posix(),sha256=sha(p.read_bytes()))
                          for p in carrier_paths])
    for row in layer['functions']:
        row['unit']='CommCtrl'
    installed=[r for r in manifest['pascal_layers'] if r.get('module')==MODULE]
    if args.freeze_install:
        assert not installed
        for filename,data in [('inputs-sha256.json',vcl.ENC(before)),('proof.json',encoded)]:
            with (HERE/filename).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (recovered/'project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
    else:
        assert installed==[json.loads(vcl.ENC(layer))]
        assert (HERE/'proof.json').read_bytes()==encoded
    print(json.dumps(dict(passed=True,bodies=len(rows),bytes=report['full_native_bytes'],archive=str(out))))


if __name__=='__main__':
    main()
