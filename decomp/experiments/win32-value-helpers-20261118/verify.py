"""Recover the original Delphi Win32 value packing and geometry types helpers."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE=Path(__file__).resolve().parent
PRIOR=HERE.parent/'commctrl-listview-methods-20261118'
spec=importlib.util.spec_from_file_location('_win32_value_baseline',PRIOR/'verify.py')
prior=importlib.util.module_from_spec(spec)
spec.loader.exec_module(prior)
from address_link import decode,image_bytes,replay_link
from graph_link import code_symbols

D,ROOT,vcl,read,sha=prior.D,prior.ROOT,prior.vcl,prior.read,prior.sha
MODULE='win32-value-helpers'
REPORT=HERE.relative_to(ROOT).as_posix()+'/proof.json'
CARRIER='pascal-win32-value-helpers'
ENTRY='Win32ValueProbe.dpr'
ORIGINAL={'Types':D/'reference/delphi7/Source/Rtl/Sys/Types.pas','Windows':prior.WINDOWS}


def native_evidence(native,index,manifest,contract):
    spans={r['va']:r['va']+r['size'] for r in contract['methods']}
    ordered=sorted(spans.items())
    assert len(spans)==len(contract['methods']) and all(end<=next_va for (_,end),(next_va,_) in zip(ordered,ordered[1:]))
    def overlaps(lo,hi,va):
        return lo<spans[va] and va<hi
    for owner,r in index['ranges'].items():
        assert not any(overlaps(c['start'],c['end'],va) for c in r['chunks'] for va in spans if va!=int(owner))
    for layer in [manifest['pascal'],*manifest['pascal_layers']]:
        if layer.get('module')!=MODULE:
            assert not any(overlaps(r['va'],r['va']+r['size'],va) for r in layer['functions'] for va in spans)
    for r in read(ROOT/'recovery/accepted.json')['functions']:
        if r['va'] in spans:
            assert REPORT in r['proof_sources'] and r['ranges']==[[r['va'],spans[r['va']]]]
        else:
            assert not any(overlaps(lo,hi,va) for lo,hi in r['ranges'] for va in spans)
    archive=read(prior.FROZEN)['zero_credit_dependencies']
    rows={}
    for r in contract['methods']:
        va,size,symbol=r['va'],r['size'],r['symbol']
        old,=[q for q in archive if q['symbol']==symbol and {h['va'] for h in q['hits']}=={va}]
        assert not old['patches'] and old['full_size']==size and old['profile']=='ordinary'
        assert index['ranges'][str(va)]['chunks']==r['native_chunks']==[dict(start=va,end=va+size)]
        raw,graph=vcl.prior.managed.bounded(native,va,va+size,prior.base.core.base.NATIVE_FINALLY)
        assert len(raw)==size and raw.hex()==old['native']
        rows[symbol]=dict(r,native=raw.hex(),native_sha256=sha(raw),native_graph=graph,
                          indexed_bytes=size,outside_index_bytes=0)
    return rows


def prove(native,compiled,map_text,rows):
    entries=vcl.base.b.b.b.map_entries(map_text,compiled)
    symbols={va:r for unit in ORIGINAL for va,r in code_symbols(map_text,compiled,unit,allow_methods=True).items()}
    results=[]
    for symbol,row in rows.items():
        at,={r['address'] for r in entries if r['symbol']==symbol and r['segment']==1}
        va=row['va']
        code,graph=vcl.prior.managed.bounded(compiled,at,symbols[at]['upper_bound'],0)
        raw=bytes.fromhex(row['native'])
        assert code==raw
        assert vcl.base.p.prove_body(code,at,compiled,raw,va,native,{})==[]
        link=dict(row,name=row['method'],map_symbol=symbol,compiled_va=at,graph=graph,code=code.hex(),
                  compiled_sha256=sha(code),patches=[],instruction_sizes=[i.size for i in decode(code,at)],
                  compiled_finally_handlers=[],status='full_pascal_exact')
        assert replay_link(code,at,compiled,va,vcl.proof(link))==raw
        results.append(link)
    size=sum(r['size'] for r in results)
    return dict(schema=1,module=MODULE,functions=results,matched_count=len(results),full_native_bytes=size,
                indexed_bytes=size,outside_index_bytes=0,
                abi=dict(convention='Delphi register and hidden record result',word_width=2,longint_width=4,
                         point_width=8,smallpoint_width=4,rect_width=16),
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
        with args.native_evidence.open('xb') as out:
            out.write(vcl.ENC(rows))
        return
    recovered=D/'recovered'
    directory=recovered/CARRIER
    sources=[]
    for unit,reference in ORIGINAL.items():
        source=directory/(unit+'.pas')
        assert source.read_bytes()==reference.read_bytes()
        sources.append(source)
        code=re.split(r'(?im)^implementation\s*$',source.read_text(encoding='latin1'),maxsplit=1)[1]
        for row in rows.values():
            if row['unit']!=unit:
                continue
            body,=re.findall(rf'(?ims)^function {row["method"]}\b.*?(?=^end;)',code)
            assert not re.search(r'(?im)^\s*(asm|assembler)\b',body)
    sources.extend([directory/ENTRY,directory/'.gitattributes'])
    inherited=read(PRIOR/'inputs-sha256.json')
    paths={HERE/'verify.py',PRIOR/'inputs-sha256.json',contract_file,*ORIGINAL.values(),*sources}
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
    shutil.copytree(directory,out/CARRIER,ignore=shutil.ignore_patterns('build','__pycache__','*.dcu','*.drc'))
    settings=vcl.settings(manifest)
    settings.update(source_directory=CARRIER,unit_directories=[CARRIER],entry_point=ENTRY,
                    output_image='Win32ValueProbe.dll')
    compiled=vcl.base.carrier_compile.compile_carrier(out,settings)
    for unit in ORIGINAL:
        assert any(p.stat().st_size>1024 for p in out.rglob(unit+'.dcu'))
    report=prove(native,compiled,(out/CARRIER/'build/Win32ValueProbe.map').read_text(),rows)
    encoded=vcl.ENC(report)
    (out/'proof.json').write_bytes(encoded)
    assert pins()==before
    seed,=[r for r in manifest['pascal_layers'] if r.get('module')==prior.MODULE]
    layer=prior.base.core.base.carrier.base.shared.layer_for(seed,native,manifest,report['functions'])
    layer.update(module=MODULE,claim=contract['claim'],source_directory=CARRIER,
                 unit_directories=[CARRIER],entry_point=ENTRY,output_image='Win32ValueProbe.dll',
                 sources=[dict(path=p.relative_to(recovered).as_posix(),sha256=sha(p.read_bytes())) for p in sources])
    for row,body in zip(layer['functions'],report['functions']):
        row['unit']=body['unit']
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
