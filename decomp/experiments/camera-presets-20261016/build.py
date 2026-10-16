"""Compile candidates in isolation; exact proofs and external bindings separated."""
import argparse
import json
from pathlib import Path
import shutil
import sys

OUT=Path(__file__).resolve().parent
ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from address_link import LinkFailure,prove_body
from fixed_image import compile_pascal
from graph_link import bounded_body,code_symbols
from library_batch import map_entries,unique_names
from recovery_seh import runtime_bindings

CONTRACTS={
 'GetDMScriptRoot':0x705944,'GetCameraInfoManager':0x710270,'GetCameraManager':0x710280,
 'ListGetItem':0x424d50,'PresetIndexOf':0x7aa044,'PresetAdd':0x7aa0ec,
 'PresetDeleteIndex':0x7aa13c,'PresetDeleteName':0x7aa178,'PresetByName':0x7aa198,
 'PresetByIndex':0x7aa1b8,'PresetAssign':0x7aa1cc,'PresetApply':0x7aa23c,
 'CaptureCameraView':0x7a95e8,'NormalizeElastic':0x7aeb98,'NormalizeFreeRotation':0x7aedfc}
STUBS={'GetDMScriptRoot','ListGetItem','PresetIndexOf','PresetAdd','PresetDeleteIndex',
       'PresetAssign','PresetApply','CaptureCameraView','NormalizeElastic','NormalizeFreeRotation'}


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--round',required=True)
    args=parser.parse_args()
    directory=OUT/args.round
    if directory.exists():raise ValueError('Round already exists')
    directory.mkdir()
    native,_,manifest,pins=p.inputs()
    inventory=p.read(OUT/'inventory.json')
    assert inventory['pins']==pins
    rows={r['va']:r for r in inventory['functions']}
    names={**CONTRACTS,**{r['name']:r['va'] for r in rows.values() if r['wrapper']}}
    source=(OUT/'CameraPresets.pas').read_text()
    available={name:va for name,va in names.items() if (' '+name+'(' in source or ' '+name+':' in source)}
    shutil.copyfile(OUT/'CameraPresets.pas',directory/'CameraPresets.pas')
    (directory/'Pilot.dpr').write_text('library Pilot; uses CameraPresets; exports\n'+',\n'.join(available)+'; begin end.\n')
    pe=compile_pascal(OUT,p.settings_for(manifest,args.round))
    map_text=(directory/'build/Pilot.map').read_text()
    symbols=code_symbols(map_text,pe,'CameraPresets')
    by_name={r['name']:r for r in symbols.values()}
    bindings={by_name[name]['va']:va for name,va in available.items()}
    runtime=runtime_bindings(map_text,pe,native);bindings.update(runtime)
    catalog=p.read(ROOT/'reference/library_matches.json')
    stock=unique_names([{**r,'address':int(r['address'],16)} for r in catalog['matches']+catalog['identities']])
    fingerprints=p.read(ROOT/'reference/compiler_fingerprints.json')
    assert fingerprints['input_sha256']==pins['binary_sha256']
    for version in fingerprints['versions']:
        if version['version']==7:
            for match in version['matches']:
                if len(match['addresses'])==1:
                    stock[match['symbol'].lower()]=match['addresses'][0]
    from rtl_catalog import canonical
    for row in map_entries(map_text,pe):
        if canonical(row['symbol']) in stock:
            bindings[row['address']]=stock[canonical(row['symbol'])]
    # Independently prove the tiny short-string conversion thunk using its
    # uniquely fingerprinted @LStrFromPCharLen dependency; no positional masking.
    thunk=next(r for r in map_entries(map_text,pe) if r['symbol'].lower()=='system.@lstrfromstring')
    upper=min(r['address'] for r in map_entries(map_text,pe) if r['segment']==1 and r['address']>thunk['address'])
    thunk_code,_=bounded_body(pe,thunk['address'],upper,profile='recovery')
    thunk_proof=prove_body(thunk_code,thunk['address'],pe,p.image_bytes(native,0x405664,10),0x405664,native,bindings)
    bindings[thunk['address']]=0x405664
    results=[]
    for name,va in available.items():
        if name in STUBS:continue
        row=rows[va];symbol=by_name[name]
        result={'name':name,'va':va,'declared_bytes':row['declared_bytes']}
        original=p.image_bytes(native,va,row['declared_bytes'])
        assert p.sha(original)==row['native_sha256']
        try:
            code,fields=bounded_body(pe,symbol['va'],symbol['upper_bound'],profile='recovery',finally_handlers=tuple(runtime))
            result.update(compiled_size=len(code),compiled_sha256=p.sha(code))
            result['patches']=prove_body(code,symbol['va'],pe,original,va,native,bindings,finally_handlers=tuple(runtime.values()))
            result['status']='address_resolved_exact' if result['patches'] else 'literal_exact'
        except LinkFailure as error:
            result.update(status='rejected',reason=error.reason,detail=str(error))
        results.append(result)
        print(name,result['status'],result.get('detail',''),flush=True)
    report={'pins':pins,'inventory_sha256':p.sha((OUT/'inventory.json').read_bytes()),
            'source_sha256':p.sha((directory/'CameraPresets.pas').read_bytes()),
            'bindings':bindings,'runtime_thunk_proof':thunk_proof,
            'compiler_fingerprints_sha256':p.sha((ROOT/'reference/compiler_fingerprints.json').read_bytes()),
            'external_stubs':{n:v for n,v in available.items() if n in STUBS},
            'functions':results,'claim':'Body proofs only; placeholder callees are not recovered or executable implementations'}
    (directory/'report.json').write_text(json.dumps(report,indent=2)+'\n')
    print('Accepted:',sum(r['status'].endswith('_exact') for r in results),'/',len(results))


if __name__=='__main__':main()
