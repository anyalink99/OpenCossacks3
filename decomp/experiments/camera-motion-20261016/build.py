"""Isolated full-body compilation and address-resolved byte proofs."""
import argparse,json,shutil,sys,capstone
from pathlib import Path
OUT=Path(__file__).resolve().parent
ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import bounded_body,code_symbols
from address_link import prove_body,LinkFailure,decode
from library_batch import map_entries,unique_names
from rtl_catalog import canonical
from recovery_seh import runtime_bindings

RECOVERED={'StartCameraMovement':0x7a5d44,'ApplyCameraView':0x7a9400,
 'UpdateCameraMovement':0x7a66d0,'SetMode1C9':0x7a8c14,'SetMode1CA':0x7a8d6c,
 'SetMode1CB':0x7a8d94,'NormalizeRelative':0x7ae2a4,'PrepareInterpolation':0x7adc74,
 'BoundDestination':0x7ad5d8}
EXTERNAL={'GetPosition':0x890d28,'SetCoordinate':0x890d34,
 'SetFocalLength':0x4ce8bc,'SetDepthOfView':0x4ce890,'SetFactor1CC':0x7a8dbc,
 'SetMode1C8':0x7a8c0c,'StartOtherMovement':0x7a60b8,'VectorDistance':0x4a3910,
 'DistanceXZ':0x5103e0,'TerrainHeight':0x7af50c,'RelativeHeight':0x7ac19c,
 'CameraHeight':0x7ac51c,'NormalizeVector':0x4a328c,'ScaleVector':0x4a35d4,
 'AddVector':0x4a2338,'SubtractVector':0x4a2504,'LerpVector':0x4a2c00,
 'VectorsNear':0x50fd08,'Clamp':0x4a6e64,'Shape':0x4a6410,'Lerp':0x4a2b6c,
 'ReadBoundVector':0x4a9d98,'InsideBounds':0x510a48,'IntersectSegments':0x50dff8,
 'SetVector':0x4a2170,'RotateVector':0x4a3b9c,'ScaledVector':0x4a368c,
 'ClosestPoints':0x4a5b0c,'PointLineDistance':0x4a5ad4}

def literal_bindings(pe,native,compiled,original):
    """Bind only scalar memory literals with equal width and all bytes equal.

    Candidates come from actual absolute memory operands of the same function,
    never from a positional byte-mask. Ambiguous distinct native slots reject.
    This is a data identity proof, not source credit for data/runtime helpers.
    """
    def literals(image,code,start):
        result={}
        for ins in decode(code,start):
            for op in ins.operands:
                if op.type==3 and not op.mem.base and not op.mem.index and op.mem.disp:
                    at=op.mem.disp
                    # Only read-only scalar constants referenced by supported FPU
                    # operations or a typed set literal loaded with MOV.
                    section=image.get_section_by_rva(at-image.OPTIONAL_HEADER.ImageBase)
                    if not section or section.Characteristics & 0x80000000:continue
                    if not (ins.mnemonic.startswith('f') or (ins.mnemonic=='mov' and op.size==2)):continue
                    result[at]=(op.size,p.image_bytes(image,at,op.size))
        return result
    old=literals(native,*original);new=literals(pe,*compiled);bindings={};proofs=[]
    for va,(size,data) in new.items():
        hits=[a for a,v in old.items() if v==(size,data)]
        if len(hits)!=1:raise LinkFailure('literal_identity_not_unique',f'{va:x}: {hits}')
        bindings[va]=hits[0];proofs.append({'compiled':va,'native':hits[0],'size':size,'hex':data.hex()})
    return bindings,proofs

def verify(directory,native,index,pins):
    pe=p.load_pe((directory/'build/Pilot.dll').read_bytes())
    maps=(directory/'build/Pilot.map').read_text(encoding='utf-8')
    symbols=code_symbols(maps,pe,'CameraMotion',allow_methods=True)
    names={s['name']:s for s in symbols.values()}
    bindings={names[n]['va']:va for n,va in {**RECOVERED,**EXTERNAL}.items()}
    runtime=runtime_bindings(maps,pe,native);bindings.update(runtime)
    catalog=p.read(ROOT/'reference/library_matches.json')
    stock=unique_names([{**r,'address':int(r['address'],16)}for r in catalog['matches']+catalog['identities']])
    fingerprints=p.read(ROOT/'reference/compiler_fingerprints.json')
    assert fingerprints['input_sha256']==pins['binary_sha256']
    for version in fingerprints['versions']:
        if version['version']==7:
            for match in version['matches']:
                if len(match['addresses'])==1:stock[canonical(match['symbol'])]=match['addresses'][0]
    for row in map_entries(maps,pe):
        if canonical(row['symbol']) in stock:bindings[row['address']]=stock[canonical(row['symbol'])]
    rows=[];asm=[]
    for name,va in RECOVERED.items():
        chunks=index['ranges'][str(va)]['chunks'];assert len(chunks)==1 and chunks[0]['start']==va
        size=chunks[0]['end']-va;original=p.image_bytes(native,va,size);sym=names[name]
        row={'name':name,'va':va,'native_bytes':size,'native_sha256':p.sha(original),'compiled_va':sym['va']}
        # Save disassembly even when strict CFG rejects an as-yet unsupported opcode.
        asm.append('\n'+name)
        md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
        for ins in md.disasm(p.image_bytes(pe,sym['va'],sym['upper_bound']-sym['va']),sym['va']):
            asm.append('%08X %s %s'%(ins.address,ins.mnemonic,ins.op_str))
        try:
            code,_=bounded_body(pe,sym['va'],sym['upper_bound'],profile='recovery',finally_handlers=tuple(runtime))
            row.update(compiled_bytes=len(code),compiled_sha256=p.sha(code))
            literals,proofs=literal_bindings(pe,native,(code,sym['va']),(original,va))
            row['literal_proofs']=proofs
            row['patches']=prove_body(code,sym['va'],pe,original,va,native,{**bindings,**literals},finally_handlers=tuple(runtime.values()))
            row['status']='address_resolved_exact' if row['patches'] else 'literal_exact'
        except LinkFailure as error:row.update(status='rejected',reason=error.reason,detail=str(error))
        rows.append(row)
        print(name,row['status'],row.get('compiled_bytes'),size,row.get('detail',''),flush=True)
    (directory/'compiled.asm.txt').write_text('\n'.join(asm)+'\n')
    report={'pins':pins,'source_sha256':p.sha((directory/'CameraMotion.pas').read_bytes()),
     'image_sha256':p.sha((directory/'build/Pilot.dll').read_bytes()),'bindings':bindings,
     'external_boundaries':EXTERNAL,'functions':rows,
     'claim':'Complete Pascal bodies only. External placeholders are neither recovered nor executable game replacements.'}
    (directory/'report.json').write_text(json.dumps(report,indent=2)+'\n')
    print('ACCEPTED',sum(r['status'].endswith('_exact')for r in rows),'BYTES',sum(r['native_bytes']for r in rows if r['status'].endswith('_exact')))
    return report

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--round',required=True);ap.add_argument('--workspace',type=Path,default=OUT);args=ap.parse_args()
    directory=args.workspace/args.round;directory.mkdir(parents=True,exist_ok=False)
    shutil.copyfile(OUT/'CameraMotion.pas',directory/'CameraMotion.pas')
    (directory/'Pilot.dpr').write_text('library Pilot;uses CameraMotion;exports\n'+',\n'.join({**RECOVERED,**EXTERNAL})+';begin end.\n')
    native,index,manifest,pins=p.inputs()
    compile_pascal(args.workspace,p.settings_for(manifest,args.round))
    verify(directory,native,index,pins)
if __name__=='__main__':main()
