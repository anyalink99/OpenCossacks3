"""Compile camera frame candidates; exact proofs, separate indexed/outside bytes."""
import argparse,json,shutil,sys
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import bounded_body,code_symbols
from address_link import LinkFailure,prove_body
from library_batch import map_entries,unique_names
from rtl_catalog import canonical
from recovery_seh import runtime_bindings
RECOVERED={'ProgressCamera':0x7a6430,'StartOtherMovement':0x7a60b8,
 'RelativeCameraHeight':0x7ac19c,'CameraHeight':0x7ac51c,'ClampHeight':0x7a6270,
 'ApplyFocalAndFactors':0x7ad9b4,'InterpolateFactors':0x7ad800,
 'NormalizePresetElastic':0x7aeb98,'NormalizePresetFree':0x7aedfc,'UpdateDynModes':0x7a68dc,'UpdateMarked':0x7a6e28,'UpdateFree':0x7a7048,'FreeStep':0x7a6fd4,'UpdateElastic':0x7a8388,'ElasticStep':0x7a8314,'TerrainHeight':0x7af50c,'TCameraFrameView.ComputeBoundedTarget':0x7ad3b8,'RebuildBounds':0x7ac700,'UpdateOtherMovement':0x7a79b8,'RebuildVisibleBounds':0x7acaf4}
EXTERNAL={'BaseProgress':0x4cbb04,'GetPosition':0x890d28,'SetPosition':0x890d00,
 'GetScaleManager':0x710218,'GetSceneScale':0x872dbc,
 'Fraction':0x4a69fc,'UpdateFrameMotion':0x7a66d0,

 'ResetElastic':0x7ab6f0,'ResetFree':0x7ab6bc,
 'SetMode1C9':0x7a8c14,'SetMode1CA':0x7a8d6c,'SetMode1CB':0x7a8d94,'Vector3':0x4a2144,
 'PrepareInterpolation':0x7adc74,'SetElasticHeight':0x7ab56c,
 'VectorLength2':0x4a31c8,'Clamp':0x4a6e64,'Shape':0x4a6410,'Lerp':0x4a2b6c,
 'SetFocalLength':0x4ce8bc,'GetTerrain':0x7101f8,'SubtractVector':0x4a2504,
 'VectorLength':0x4a31fc,'NormalizeRelative':0x7ae2a4,'GroundProbe':0x7af3b0,'MakeVector3':0x4a2188,'TrackedObject':0x7a8e94,'IsClassInstance':0x40470c,'UnitDirection':0x7cc45c,
 'NegateVector':0x4a3564,'NormalizeVector':0x4a3308,'RotateVector':0x4a3c30,'ScaleVector':0x4a368c,
 'AddVector':0x4a2338,'CrossVector':0x4a2a60,'DotVector':0x4a3528,'EqualVector':0x50fd4c,
 'GetAbsolute':0x4ca428,'SetAbsolute':0x4ca444,'ApplyCameraRotation':0x7a5ab0,'FollowUnitActive':0x7c7eac,'LerpVector':0x4a2c00,'FloorValue':0x4a698c,'SlerpVector':0x4a2e78,'NormalizeInPlace':0x4a328c,
 'RotateInPlace':0x4a3b9c,'BoundedTarget':0x7ad3b8,'DistanceVector':0x5103e0,'RotateAxisInPlace':0x4a3a84,'Degrees':0x4a64f4,
 'ApplyElasticAngles':0x7ac46c,'Maximum':0x4a6bec,'UpdateElasticTarget':0x7a8124,'ReadBound':0x4a9d98,'AddVectorInPlace':0x4a23f8,
 'ScaleInPlace':0x4a35d4,'InsideBounds':0x510a48,'ClosestPoint':0x4a5a20,'BaseTerrainHeight':0x80ffe0,
 'RoundCoordinate':0x4a6aa0,'TerrainCell':0x82f214,'CellHeight':0x85135c,'ClearBounds':0x4a96c4,'AddBound':0x4a9c10,
 'SceneDescendantCount':0x78eb70,'SceneDescendant':0x78e380,'ZoneCount':0x425ddc,'ZoneAt':0x7c00f0,'RefreshZone':0x7b3c28,'BoundDestination':0x7ad5d8,'SignedValue':0x4a6af8,
 'AngleFromAxes':0x7a7864,'WrapRadians':0x4a6530,'LerpAngle':0x4a2b88,'MakeVector4':0x4a225c,'WeightedVector':0x4a27d0,'TurnXZ':0x4a29d0,
 'IntersectLines':0x50e24c,'DeleteBounds':0x4a9728}
GLOBALS={'ScriptRootSlot':0x8fc414,'UnitClass':0x7c3160,'ZeroVector':0x8fc308,'AxisX':0x8fc358,'AxisZ':0x8fc834}
def prove(directory,contract=None):
    recovered=RECOVERED if contract is None else {r['name']:r['va']for r in contract['functions']}
    external=EXTERNAL if contract is None else contract['external_boundaries']
    globals_=GLOBALS if contract is None else contract['global_boundaries']
    native,index,_,pins=p.inputs();pe=p.load_pe((directory/'build/Pilot.dll').read_bytes())
    maps=(directory/'build/Pilot.map').read_text(encoding='utf-8');entries=map_entries(maps,pe)
    names={s['name']:s for s in code_symbols(maps,pe,'CameraFrame',allow_methods=True).values()}
    bindings={names[name]['va']:va for name,va in {**recovered,**external}.items()}
    for name,va in globals_.items():
        hits=[e['address']for e in entries if e['symbol']=='CameraFrame.'+name];assert len(hits)==1;bindings[hits[0]]=va
    runtime=runtime_bindings(maps,pe,native);bindings.update(runtime)
    stock=p.read(ROOT/'reference/compiler_fingerprints.json');catalog=p.read(ROOT/'reference/library_matches.json')
    identities=unique_names([{**r,'address':int(r['address'],16)}for r in catalog['matches']+catalog['identities']])
    for version in stock['versions']:
        if version['version']==7:
            for match in version['matches']:
                if len(match['addresses'])==1:identities[canonical(match['symbol'])]=match['addresses'][0]
    for row in entries:
        if canonical(row['symbol'])in identities:bindings[row['address']]=identities[canonical(row['symbol'])]
    result=[]
    for name,va in recovered.items():
        symbol=names[name];chunks=index['ranges'].get(str(va),{}).get('chunks',[])
        if va==0x7a6430:
            evidence=p.read(OUT/'evidence/007A6430.json');assert evidence['ownership']['overlaps_existing_index']==False
            length=664;indexed=0
        else:
            assert len(chunks)==1 and chunks[0]['start']==va
            length=chunks[0]['end']-va;indexed=length
        original=p.image_bytes(native,va,length);row={'name':name,'va':va,'native_bytes':length,'indexed_bytes':indexed,'native_sha256':p.sha(original),'compiled_va':symbol['va']}
        try:
            code,fields=bounded_body(pe,symbol['va'],symbol['upper_bound'],profile='recovery',finally_handlers=tuple(runtime))
            row.update(compiled_bytes=len(code),compiled_sha256=p.sha(code))
            row['patches']=prove_body(code,symbol['va'],pe,original,va,native,bindings,finally_handlers=tuple(runtime.values()))
            row['status']='address_resolved_exact'if row['patches']else'literal_exact'
        except LinkFailure as error:row.update(status='rejected',reason=error.reason,detail=str(error))
        result.append(row);print(name,row['status'],row.get('compiled_bytes'),length,row.get('detail',''),flush=True)
    report={'pins':pins,'source_sha256':p.sha((directory/'CameraFrame.pas').read_bytes()),'functions':result,'bindings':bindings,
     'external_boundaries':external,'global_boundaries':globals_,'claim':'Complete body proofs only; stubs and runtime identities earn no source credit. Unindexed callback bytes are explicitly excluded.'}
    (directory/'report.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8');return report
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--round',required=True);ap.add_argument('--workspace',type=Path,default=OUT);args=ap.parse_args()
    directory=args.workspace/args.round;directory.mkdir(parents=True,exist_ok=False)
    shutil.copyfile(OUT/'CameraFrame.pas',directory/'CameraFrame.pas')
    shutil.copyfile(ROOT/'recovered/pascal-camera-motion/CameraMotion.pas',directory/'CameraMotion.pas')
    shutil.copyfile(ROOT/'recovered/pascal-camera-presets/CameraPresets.pas',directory/'CameraPresets.pas')
    (directory/'Pilot.dpr').write_text('library Pilot;uses CameraFrame;exports\n'+',\n'.join(n for n in {**RECOVERED,**EXTERNAL}if n not in ('FreeStep','ElasticStep')and '.'not in n)+',FrameMethodAnchor;begin end.\n')
    _,_,manifest,_=p.inputs();compile_pascal(args.workspace,p.settings_for(manifest,args.round));prove(directory)
if __name__=='__main__':main()
