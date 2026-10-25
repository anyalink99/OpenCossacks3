"""Full-body mathematical recovery; unchanged generic strict proof checker."""
import argparse,json,shutil,sys
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[2]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal,write_json
from graph_link import bounded_body,code_symbols
from address_link import prove_body,LinkFailure,decode

FUNCTIONS={'MatrixToDouble':0x4a3d40,'TransformPoint':0x4a4964,'TransformDirection':0x4a4a04,'MaxVector4':0x4a6dac,'Between':0x4a6b30,'PointInPolygon':0x4a6ef0}
EXTERNAL={}

def prove(directory):
 native,index,manifest,pins=p.inputs();pe=p.load_pe((directory/'build/Pilot.dll').read_bytes())
 symbols=code_symbols((directory/'build/Pilot.map').read_text(),pe,'CoverageGeometry')
 names={s['name']:s for s in symbols.values()}
 bindings={names[name]['va']:va for name,va in {**FUNCTIONS,**EXTERNAL}.items()}
 results=[];listing=[]
 for name,va in FUNCTIONS.items():
  chunks=index['ranges'][str(va)]['chunks'];assert len(chunks)==1 and chunks[0]['start']==va
  size=chunks[0]['end']-va;old=p.image_bytes(native,va,size);symbol=names[name]
  row={'name':name,'va':va,'size':size,'baseline_sha256':p.sha(old),'map_symbol':'CoverageGeometry.'+name}
  try:
   code,fields=bounded_body(pe,symbol['va'],symbol['upper_bound'],profile='recovery')
   row['compiled_size']=len(code)
   row['patches']=prove_body(code,symbol['va'],pe,old,va,native,bindings)
   row.update(status='address_resolved_exact',compiled_va=symbol['va'],compiled_sha256=p.sha(code),instructions=len(decode(code,symbol['va'])))
  except LinkFailure as error:row.update(status='rejected',reason=error.reason,detail=str(error))
  listing.append('\n'+name)
  for ins in decode(p.image_bytes(pe,symbol['va'],symbol['upper_bound']-symbol['va']),symbol['va']):listing.append(f'{ins.address:08X} {ins.mnemonic} {ins.op_str}')
  results.append(row);print(name,row['status'],row.get('compiled_size'),size,row.get('detail',''),flush=True)
 report={'pins':pins,'functions':results,'bindings':bindings,'external_boundaries':EXTERNAL,
         'source_sha256':p.sha((directory/'CoverageGeometry.pas').read_bytes()),'image_sha256':p.sha((directory/'build/Pilot.dll').read_bytes())}
 write_json(directory/'report.json',report);(directory/'compiled.asm.txt').write_text('\n'.join(listing))
 return report

def main():
 parser=argparse.ArgumentParser();parser.add_argument('--round',required=True);args=parser.parse_args()
 directory=ROOT/'.local'/args.round;directory.mkdir(exist_ok=False)
 shutil.copyfile(ROOT/'recovered/pascal-coverage-math/geometry/CoverageGeometry.pas',directory/'CoverageGeometry.pas')
 (directory/'Pilot.dpr').write_text('library Pilot;uses CoverageGeometry;exports\n'+',\n'.join({**FUNCTIONS,**EXTERNAL})+';begin end.\n')
 _,_,manifest,_=p.inputs();compile_pascal(directory.parent,p.settings_for(manifest,directory.name));prove(directory)
if __name__=='__main__':main()
