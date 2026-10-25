"""Full-body mathematical recovery; unchanged generic strict proof checker."""
import argparse,json,shutil,sys,capstone
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[2]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal,write_json
from graph_link import bounded_body,code_symbols
from address_link import prove_body,LinkFailure,decode

FUNCTIONS={'AxisRotation':0x4a3f34,'RotateAxis3':0x4a3a84}
EXTERNAL={'NativeSinCos':0x4a6634,'NativeNormalize':0x4a3308,'NativeTransform3':0x4a4910}

def prove(directory):
 native,index,manifest,pins=p.inputs();pe=p.load_pe((directory/'build/Pilot.dll').read_bytes())
 symbols=code_symbols((directory/'build/Pilot.map').read_text(),pe,'CoverageAxis')
 names={s['name']:s for s in symbols.values()}
 bindings={names[name]['va']:va for name,va in {**FUNCTIONS,**EXTERNAL}.items()}
 results=[];listing=[]
 for name,va in FUNCTIONS.items():
  chunks=index['ranges'][str(va)]['chunks'];assert len(chunks)==1 and chunks[0]['start']==va
  size=chunks[0]['end']-va;old=p.image_bytes(native,va,size);symbol=names[name]
  row={'name':name,'va':va,'size':size,'baseline_sha256':p.sha(old),'map_symbol':'CoverageAxis.'+name}
  try:
   code,fields=bounded_body(pe,symbol['va'],symbol['upper_bound'],profile='recovery')
   row['compiled_size']=len(code)
   row['patches']=prove_body(code,symbol['va'],pe,old,va,native,bindings)
   row.update(status='address_resolved_exact',compiled_va=symbol['va'],compiled_sha256=p.sha(code),instructions=len(decode(code,symbol['va'])))
  except LinkFailure as error:row.update(status='rejected',reason=error.reason,detail=str(error))
  listing.append('\n'+name)
  for ins in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(p.image_bytes(pe,symbol['va'],symbol['upper_bound']-symbol['va']),symbol['va']):listing.append(f'{ins.address:08X} {ins.mnemonic} {ins.op_str}')
  results.append(row);print(name,row['status'],row.get('compiled_size'),size,row.get('detail',''),flush=True)
 report={'pins':pins,'functions':results,'bindings':bindings,'external_boundaries':EXTERNAL,
         'source_sha256':p.sha((directory/'CoverageAxis.pas').read_bytes()),'image_sha256':p.sha((directory/'build/Pilot.dll').read_bytes())}
 write_json(directory/'report.json',report);(directory/'compiled.asm.txt').write_text('\n'.join(listing))
 return report

def main():
 parser=argparse.ArgumentParser();parser.add_argument('--round',required=True);args=parser.parse_args()
 directory=ROOT/'.local'/args.round;directory.mkdir(exist_ok=False)
 shutil.copyfile(ROOT/'recovered/pascal-coverage-math/axis/CoverageAxis.pas',directory/'CoverageAxis.pas')
 (directory/'Pilot.dpr').write_text('library Pilot;uses CoverageAxis;exports\n'+',\n'.join({**FUNCTIONS,**EXTERNAL})+';begin end.\n')
 _,_,manifest,_=p.inputs();compile_pascal(directory.parent,p.settings_for(manifest,directory.name));prove(directory)
if __name__=='__main__':main()
