"""Compile candidates in isolation; exact proofs and external bindings separated."""
import argparse
import json
import re
from pathlib import Path
import shutil
import struct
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
from rtl_catalog import canonical

CONTRACTS={
 'GetAbsolutePosition':0x4ca428,'SetAbsolutePosition':0x4ca444,'SetTransformVector':0x890cd0,
 'SetFocalLength':0x4ce8bc,'Vector4To3':0x4a215c,'ApplyCameraView':0x7a9400,
 'MakeVector':0x4a2188,'SubtractVector':0x4a2504,'SetTransformPosition':0x890d00,'StartCameraMovement':0x7a5d44,
 'TNativePresetManager.IndexOf':0x7aa044,'TNativePresetManager.DeleteIndex':0x7aa13c,
 'TNativePresetManager.GetItem':0x424d50,'TNativePresetManager.DeleteItem':0x424bf0,
 'TNativeLiveCamera.Capture':0x7a95e8,
 'NamesEqual':0x40be30,'ListAdd':0x424ba4,'ListDelete':0x424bf0,'InitPreset':0x7a9ed8,
 'GetDMScriptRoot':0x705944,'GetCameraInfoManager':0x710270,'GetCameraManager':0x710280,
 'ListGetItem':0x424d50,'PresetIndexOf':0x7aa044,'PresetAdd':0x7aa0ec,
 'PresetDeleteIndex':0x7aa13c,'PresetDeleteName':0x7aa178,'PresetByName':0x7aa198,
 'PresetByIndex':0x7aa1b8,'PresetAssign':0x7aa1cc,'PresetApply':0x7aa23c,
 'CaptureCameraView':0x7a95e8,'NormalizeElastic':0x7aeb98,'NormalizeFreeRotation':0x7aedfc}
STUBS={'GetDMScriptRoot','ListGetItem','NamesEqual','ListAdd','ListDelete',
       'PresetIndexOf','PresetDeleteIndex',
       'CaptureCameraView',
       'TNativePresetManager.GetItem','TNativePresetManager.DeleteItem',
       'MakeVector','SubtractVector','SetTransformPosition','StartCameraMovement',
       'GetAbsolutePosition','SetAbsolutePosition','SetTransformVector','SetFocalLength','Vector4To3','ApplyCameraView',
       'NormalizeElastic','NormalizeFreeRotation'}


def managed_record_layout(pe,slot):
    from address_link import relocation_types
    relocations=relocation_types(pe)
    def pointer(at):
        assert relocations.get(at)==3
        return struct.unpack('<I',p.image_bytes(pe,at,4))[0]
    address=pointer(slot)
    kind,length=p.image_bytes(pe,address,2)
    assert kind==14 and 0<length<128
    cursor=address+2+length
    size,count=struct.unpack('<II',p.image_bytes(pe,cursor,8));cursor+=8
    assert 0<size<=4096 and count<=16
    fields=[]
    for i in range(count):
        info=pointer(pointer(cursor))
        field_kind=p.image_bytes(pe,info,1)[0]
        offset=struct.unpack('<I',p.image_bytes(pe,cursor+4,4))[0]
        assert field_kind==10 and offset+4<=size
        fields.append({'offset':offset,'kind':'AnsiString'})
        cursor+=8
    return {'size':size,'managed_fields':fields}


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--round',required=True)
    parser.add_argument('--workspace',type=Path,default=OUT)
    args=parser.parse_args()
    if not re.fullmatch(r'[A-Za-z0-9_-]+',args.round):raise ValueError('Round must be a plain directory name')
    directory=args.workspace/args.round
    if directory.exists():raise ValueError('Round already exists')
    directory.mkdir(parents=True)
    native,index,manifest,pins=p.inputs()
    inventory=p.read(OUT/'inventory.json')
    assert inventory['pins']==pins
    rows={r['va']:r for r in inventory['functions']}
    names={**CONTRACTS,**{r['name']:r['va'] for r in rows.values() if r['wrapper']}}
    source=(OUT/'CameraPresets.pas').read_text()
    available={name:va for name,va in names.items() if (' '+name+'(' in source or ' '+name+':' in source)}
    shutil.copyfile(OUT/'CameraPresets.pas',directory/'CameraPresets.pas')
    shutil.copyfile(OUT/'inventory.json',directory/'inventory.json')
    (directory/'Pilot.dpr').write_text('library Pilot; uses CameraPresets; exports\n'+',\n'.join(n for n in available if '.' not in n)+'; begin end.\n')
    pe=compile_pascal(args.workspace,p.settings_for(manifest,args.round))
    map_text=(directory/'build/Pilot.map').read_text()
    symbols=code_symbols(map_text,pe,'CameraPresets',allow_methods=True)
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
                    stock[canonical(match['symbol'])]=match['addresses'][0]
    for row in map_entries(map_text,pe):
        if canonical(row['symbol']) in stock:
            bindings[row['address']]=stock[canonical(row['symbol'])]
    idr_path=ROOT.parent/'derived/cossacks_idr.map'
    # The allocator is an explicit external runtime boundary. Its name/address
    # comes from the independent IDR map, not a guessed call-position pairing.
    idr_getmem=[(int(off,16)+0x401000,int(va,16)) for off,va in re.findall(
        r'0001:([0-9A-Fa-f]+) system\.@GetMem_([0-9A-Fa-f]+)',idr_path.read_text())]
    assert idr_getmem==[(0x402e7c,0x402e7c)]
    for symbol in map_entries(map_text,pe):
        if symbol['symbol'].lower()=='system.@getmem':bindings[symbol['address']]=0x402e7c
    # Independently prove the tiny short-string conversion thunk using its
    # uniquely fingerprinted @LStrFromPCharLen dependency; no positional masking.
    runtime_proofs=[]
    for name,va in [('System.@LStrFromString',0x405664),('System.@PStrNCpy',0x4038dc),('System.@Initialize',0x406218),('System.@Finalize',0x40635c),
                    ('System.@New',0x406698),('System.@Dispose',0x4066ac)]:
        found=[r for r in map_entries(map_text,pe) if r['symbol'].lower()==name.lower()]
        if not found:continue
        assert len(found)==1
        thunk=found[0]
        upper=min(r['address'] for r in map_entries(map_text,pe) if r['segment']==1 and r['address']>thunk['address'])
        thunk_code,_=bounded_body(pe,thunk['address'],upper,profile='recovery')
        chunks=index['ranges'][str(va)]['chunks'];assert len(chunks)==1 and chunks[0]['start']==va
        proof=prove_body(thunk_code,thunk['address'],pe,p.image_bytes(native,va,chunks[0]['end']-va),va,native,bindings)
        bindings[thunk['address']]=va
        runtime_proofs.append({'symbol':name,'va':va,'patches':proof})
    record_proof=None
    if 'PresetAdd' not in STUBS:
        symbol=by_name['PresetAdd']
        _,fields=bounded_body(pe,symbol['va'],symbol['upper_bound'],profile='recovery')
        candidates=[f.target for f in fields if f.kind=='image_memory']
        assert len(candidates)==1
        layout=managed_record_layout(pe,candidates[0]);original_layout=managed_record_layout(native,0x7a4f2c)
        assert layout==original_layout=={'size':120,'managed_fields':[{'offset':108,'kind':'AnsiString'},{'offset':112,'kind':'AnsiString'}]}
        bindings[candidates[0]]=0x7a4f2c
        record_proof={'compiled_slot':candidates[0],'native_slot':0x7a4f2c,'layout':layout,
                      'claim':'Equivalent runtime allocation/copy/finalization layout, not original field names'}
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
            'bindings':bindings,'runtime_body_proofs':runtime_proofs,'managed_record_proof':record_proof,
            'compiler_fingerprints_sha256':p.sha((ROOT/'reference/compiler_fingerprints.json').read_bytes()),
            'idr_allocator_identity':{'map_sha256':p.sha(idr_path.read_bytes()),'symbol':'System.@GetMem','va':0x402e7c,'source_recovered':False},
            'external_stubs':{n:v for n,v in available.items() if n in STUBS},
            'functions':results,'claim':'Body proofs only; placeholder callees are not recovered or executable implementations'}
    (directory/'report.json').write_text(json.dumps(report,indent=2)+'\n')
    print('Accepted:',sum(r['status'].endswith('_exact') for r in results),'/',len(results))


if __name__=='__main__':main()
