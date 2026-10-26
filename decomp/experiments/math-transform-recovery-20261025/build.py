"""Compile three complete Pascal roots and use unchanged strict address proofs."""
import argparse,json,shutil,struct,sys
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal,write_json
from graph_link import bounded_body,code_symbols
from library_batch import map_entries
from address_link import prove_body,decode,LinkFailure
FUNCTIONS={'MatrixDecompose':0x4a5218,'QuaternionSlerp':0x4a6fa4,'ExtractFrustumFromModelViewProjection':0x4a7d00}
PROVENANCE=json.loads((OUT/'source-provenance.json').read_bytes())
EXTERNAL={name:row['va'] for name,row in PROVENANCE['external'].items()}

def prove(directory,write=True):
 native,index,manifest,pins=p.inputs();pe=p.load_pe((directory/'build/Pilot.dll').read_bytes());text=(directory/'build/Pilot.map').read_text()
 symbols={r['name']:r for r in code_symbols(text,pe,'TransformMath').values()};entries=map_entries(text,pe)
 bindings={symbols[name]['va']:va for name,va in {**FUNCTIONS,**EXTERNAL}.items()}
 # Bind the shared mutable epsilon by named DATA symbol and its real Single ABI.
 epsilon=[r for r in entries if r['symbol'].lower()=='transformmath.epsilon2'];assert len(epsilon)==1 and epsilon[0]['segment']==2
 epsilon_va=epsilon[0]['address'];expected=struct.pack('<f',1e-30)
 assert p.image_bytes(pe,epsilon_va,4)==p.image_bytes(native,0x8f4bd8,4)==expected
 bindings[epsilon_va]=0x8f4bd8
 runtime=[]
 for name,va in PROVENANCE['runtime_intrinsics'].items():
  selected=[r for r in entries if r['symbol'].lower()==name.lower()];assert len(selected)==1
  symbol=selected[0];lo=symbol['address'];hi=min(r['address'] for r in entries if r['segment']==1 and r['address']>lo)
  code,_=bounded_body(pe,lo,hi,profile='recovery')
  chunks=index['ranges'][str(va)]['chunks'];assert len(chunks)==1 and chunks[0]['start']==va
  size=chunks[0]['end']-va;old=p.image_bytes(native,va,size)
  # Runtime identity only. This is not new recovered Pascal or installed code.
  patches=prove_body(code,lo,pe,old,va,native,{})
  runtime.append({'name':name,'native_va':va,'compiled_va':lo,'size':size,'native_sha256':p.sha(old),'compiled_sha256':p.sha(code),'patches':patches})
  bindings[lo]=va
 results=[];listing=[]
 for name,va in FUNCTIONS.items():
  symbol=symbols[name];chunks=index['ranges'][str(va)]['chunks'];assert len(chunks)==1 and chunks[0]['start']==va
  size=chunks[0]['end']-va;old=p.image_bytes(native,va,size)
  row={'name':name,'va':va,'size':size,'baseline_sha256':p.sha(old),'map_symbol':'TransformMath.'+name}
  try:
   code,_=bounded_body(pe,symbol['va'],symbol['upper_bound'],profile='recovery')
   row.update(compiled_va=symbol['va'],compiled_size=len(code),compiled_sha256=p.sha(code),instruction_sizes=[i.size for i in decode(code,symbol['va'])])
   row['patches']=prove_body(code,symbol['va'],pe,old,va,native,bindings)
   row.update(status='address_resolved_exact',instructions=len(row['instruction_sizes']))
   listing.extend([name,*[f'{i.address:08X} {i.bytes.hex()} {i.mnemonic} {i.op_str}'for i in decode(code,symbol['va'])]])
  except LinkFailure as e:row.update(status='rejected',reason=e.reason,detail=str(e))
  results.append(row);print(name,row['status'],row.get('compiled_size'),size,row.get('detail',''),flush=True)
 report={'pins':pins,'functions':results,'bindings':bindings,'external_boundaries':EXTERNAL,'runtime_identities':runtime,'epsilon_binding':{'compiled_va':epsilon_va,'native_va':0x8f4bd8,'size':4,'initial_bytes':expected.hex()},'source_sha256':p.sha((directory/'TransformMath.pas').read_bytes()),'image_sha256':p.sha((directory/'build/Pilot.dll').read_bytes()),'claim':'Full Pascal roots only. Native boundaries and runtime intrinsics earn no new source credit.'}
 if write:write_json(directory/'report.json',report);(directory/'compiled.asm.txt').write_text('\n'.join(listing)+'\n')
 return report

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--round',required=True);a=ap.parse_args();d=OUT/a.round;d.mkdir(exist_ok=False)
 for name in ('TransformMath.pas','Pilot.dpr'):shutil.copyfile(ROOT/'recovered/pascal-math-transform'/name,d/name)
 _,_,manifest,_=p.inputs();compile_pascal(OUT,p.settings_for(manifest,a.round));prove(d)
if __name__=='__main__':main()
