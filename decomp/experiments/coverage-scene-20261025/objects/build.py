"""Small second scene batch: child access, dirty propagation and local matrix."""
import argparse,json,shutil,sys
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[2]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import bounded_body,code_symbols
from address_link import LinkFailure,prove_body
from recovery_seh import runtime_bindings
from library_batch import map_entries,unique_names
from rtl_catalog import canonical
from recovery_gate import preflight
RECOVERED={'MarkTransformDirty':0x4c9da0,'SetStateFlag4':0x4c9df0,'SetStateFlag5':0x4c9e38,'RebuildLocalMatrix':0x4c9f24}
EXTERNAL={'NotifyTransformState':0x4c96d4,'BasisVector':0x4ca574,'ScaleVectorTo':0x4a36f8,'CopyPosition':0x4a229c}
def prove(directory,write=True):
 native,index,_,pins=p.inputs();image=(directory/'build/Pilot.dll').read_bytes();pe=p.load_pe(image);text=(directory/'build/Pilot.map').read_text()
 symbols={r['name']:r for r in code_symbols(text,pe,'SceneObjects',allow_methods=True).values()};mapped=unique_names(map_entries(text,pe));runtime=runtime_bindings(text,pe,native)
 bindings={symbols[n]['va']:va for n,va in EXTERNAL.items()};bindings.update(runtime)
 bindings[mapped[canonical('SceneObjects.TransformDirtyMask')]]=0x4c9de4
 for name,va in RECOVERED.items():bindings[symbols['TSceneObjectView.'+name]['va']]=va
 result=[]
 for name,va in RECOVERED.items():
  symbol=symbols['TSceneObjectView.'+name];chunks=index['ranges'][str(va)]['chunks'];assert len(chunks)==1 and chunks[0]['start']==va
  length=chunks[0]['end']-va;original=p.image_bytes(native,va,length);row={'name':'TSceneObjectView.'+name,'va':va,'native_bytes':length,'indexed_bytes':length,'native_sha256':p.sha(original),'compiled_va':symbol['va']}
  try:
   code,_=bounded_body(pe,symbol['va'],symbol['upper_bound'],profile='recovery',finally_handlers=tuple(runtime));row.update(compiled_bytes=len(code),compiled_sha256=p.sha(code))
   row['patches']=prove_body(code,symbol['va'],pe,original,va,native,bindings,finally_handlers=tuple(runtime.values()));row['status']='address_resolved_exact'if row['patches']else'literal_exact'
  except LinkFailure as e:row.update(status='rejected',reason=e.reason,detail=str(e))
  result.append(row);print(name,row['status'],row.get('compiled_bytes'),length,row.get('detail',''),flush=True)
 report={'pins':pins,'source_sha256':p.sha((directory/'SceneObjects.pas').read_bytes()),'compiler_image_sha256':p.sha(image),'functions':result,'bindings':bindings,'external_boundaries':EXTERNAL,'global_boundaries':{'TransformDirtyMask':0x4c9de4}}
 if write:(directory/'report.json').write_text(json.dumps(report,indent=2)+'\n')
 return report
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--round',required=True);ap.add_argument('--workspace',type=Path,default=OUT);a=ap.parse_args();directory=a.workspace/a.round;directory.mkdir(parents=True,exist_ok=False)
 native,index,manifest,_=p.inputs();evidence=OUT/'evidence';evidence.mkdir(exist_ok=True)
 for name,va in RECOVERED.items():
  path=evidence/(f'{va:08X}.json')
  if not path.exists():
   chunks=index['ranges'][str(va)]['chunks'];code=p.image_bytes(native,va,chunks[0]['end']-va)
   path.write_text(json.dumps({'va':va,'name':name,'chunks':chunks,'preflight':preflight(native,index,va),'asm':[{'va':i.address,'bytes':i.bytes.hex(),'text':i.mnemonic+' '+i.op_str}for i in p.decode(code,va)],'ghidra':p.rpc('decompile','cossacks.exe',hex(va),'--timeout',15)},indent=2)+'\n')
 shutil.copyfile(OUT/'SceneObjects.pas',directory/'SceneObjects.pas');(directory/'Pilot.dpr').write_text('library Pilot;uses SceneObjects;exports RetainMethods,'+','.join(EXTERNAL)+';begin end.\n')
 compile_pascal(a.workspace,p.settings_for(manifest,a.round));prove(directory)
if __name__=='__main__':main()
