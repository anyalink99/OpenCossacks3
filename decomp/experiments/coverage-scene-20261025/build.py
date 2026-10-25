"""Pinned Pascal compiler and full MAP/CFG body proofs for scene transforms."""
import argparse,json,shutil,sys
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import bounded_body,code_symbols
from address_link import LinkFailure,prove_body
from recovery_seh import runtime_bindings
RECOVERED=dict(zip(('Translate','TranslateAffine','AddScaled','SubtractScaled','Normalize','Negate','Scale','LengthValue','MaxComponent','SetXYZZeroW','SetXYZW','SetXYZWWithoutNotification','SetAffineWithoutNotification','ReadXYZWithoutNotification','SetPoint','AssignVector','SetAffine','ReadXYZ','SetComponent'),(0x890acc,0x890af4,0x890b1c,0x890b44,0x890b8c,0x890ba4,0x890bbc,0x890bdc,0x890bf0,0x890c10,0x890c38,0x890c60,0x890c7c,0x890c98,0x890ca4,0x890cd0,0x890d00,0x890d28,0x890d34)))
EXTERNAL={'AddScaledVector':0x4a280c,'SubtractScaledVector':0x4a2868,'VectorNormalize':0x4a3418,'VectorNegate':0x4a35b4,'VectorScale':0x4a35d4,'VectorLength':0x4a3224,'VectorMaximum':0x4a6d7c,'WriteXYZW':0x4a225c,'WritePoint':0x4a22b4,'CopyPoint':0x4a22d8,'CopyDirection':0x4a230c,'CopyXYZ':0x4a21a0}
def prove(directory,write=True):
 native,index,manifest,pins=p.inputs();image=(directory/'build/Pilot.dll').read_bytes();pe=p.load_pe(image);map_text=(directory/'build/Pilot.map').read_text()
 symbols={r['name']:r for r in code_symbols(map_text,pe,'ScenePrimitives',allow_methods=True).values()}
 runtime=runtime_bindings(map_text,pe,native);bindings={symbols[n]['va']:va for n,va in EXTERNAL.items()};bindings.update(runtime)
 for name,va in RECOVERED.items():bindings[symbols['TTransformView.'+name]['va']]=va
 result=[]
 for name,va in RECOVERED.items():
  symbol=symbols['TTransformView.'+name];chunks=index['ranges'][str(va)]['chunks'];assert len(chunks)==1 and chunks[0]['start']==va
  length=chunks[0]['end']-va;original=p.image_bytes(native,va,length)
  row={'name':'TTransformView.'+name,'va':va,'native_bytes':length,'indexed_bytes':length,'native_sha256':p.sha(original),'compiled_va':symbol['va']}
  try:
   code,_=bounded_body(pe,symbol['va'],symbol['upper_bound'],profile='recovery',finally_handlers=tuple(runtime))
   row.update(compiled_bytes=len(code),compiled_sha256=p.sha(code))
   row['patches']=prove_body(code,symbol['va'],pe,original,va,native,bindings,finally_handlers=tuple(runtime.values()))
   row['status']='address_resolved_exact'if row['patches']else'literal_exact'
  except LinkFailure as e:row.update(status='rejected',reason=e.reason,detail=str(e))
  result.append(row);print(name,row['status'],row.get('compiled_bytes'),length,row.get('detail',''),flush=True)
 report={'pins':pins,'source_sha256':p.sha((directory/'ScenePrimitives.pas').read_bytes()),'compiler_image_sha256':p.sha(image),'functions':result,'bindings':bindings,'external_boundaries':EXTERNAL,'claim':'Complete Pascal bodies; virtual dispatch unchanged, placeholder/helper bodies and carrier VMT excluded from installation.'}
 if write:(directory/'report.json').write_text(json.dumps(report,indent=2)+'\n')
 return report
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--round',required=True);ap.add_argument('--workspace',type=Path,default=OUT);a=ap.parse_args();directory=a.workspace/a.round;directory.mkdir(parents=True,exist_ok=False)
 shutil.copyfile(OUT/'ScenePrimitives.pas',directory/'ScenePrimitives.pas')
 (directory/'Pilot.dpr').write_text('library Pilot;uses ScenePrimitives;exports RetainMethods,'+','.join(EXTERNAL)+';begin end.\n')
 _,_,manifest,_=p.inputs();compile_pascal(a.workspace,p.settings_for(manifest,a.round));prove(directory)
if __name__=='__main__':main()
