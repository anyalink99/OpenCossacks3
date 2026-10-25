"""Install only the three full exact Pascal roots; freeze source/compiler proofs."""
import argparse,copy,json,sys
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import pascal_sets,write_json
from build import FUNCTIONS

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--prepare',action='store_true');a=ap.parse_args();project=ROOT/'recovered';path=project/'project.json';manifest=json.loads(path.read_bytes())
 if a.prepare:
  report=json.loads((OUT/'pass03/report.json').read_bytes());assert len(report['functions'])==len(FUNCTIONS) and all(r['status']=='address_resolved_exact'for r in report['functions'])
  native,_,_,_=p.inputs();layer=copy.deepcopy(manifest['pascal']);layer.update(source_directory='pascal-math-transform',entry_point='Pilot.dpr',output_image='Pilot.dll',module='matrix-quaternion-frustum',origin='recovered_pascal')
  layer['sources']=[{'path':'pascal-math-transform/'+name,'sha256':p.sha((project/'pascal-math-transform'/name).read_bytes())}for name in ('TransformMath.pas','Pilot.dpr')]
  layer['functions']=[]
  for row in report['functions']:
   proof={'schema':1,'compiled_va':row['compiled_va'],'native_va':row['va'],'size':row['size'],'compiled_sha256':row['compiled_sha256'],'native_sha256':row['baseline_sha256'],'instruction_sizes':row['instruction_sizes'],'patches':row['patches']}
   layer['functions'].append({k:row[k] for k in ('name','va','size','map_symbol','baseline_sha256','instructions')}|{'unit':'TransformMath','indexed_bytes':row['size'],'file_offset':native.get_offset_from_rva(row['va']-native.OPTIONAL_HEADER.ImageBase),'link_proof':proof})
  write_json(OUT/'layer.json',layer)
 else:layer=json.loads((OUT/'layer.json').read_bytes())
 existing=[s for s in pascal_sets(manifest)if s.get('source_directory')==layer['source_directory']]
 if existing:
  if existing!=[layer]:raise ValueError('Installed layer differs')
  return
 owned={r['va'] for s in pascal_sets(manifest)for r in s['functions']}
 if owned.intersection(FUNCTIONS.values()):raise ValueError('Already installed source overlaps task')
 manifest.setdefault('pascal_layers',[]).append(layer);write_json(path,manifest)
 print('Integrated 3 complete Pascal bodies / 1706 indexed bytes')
if __name__=='__main__':main()
