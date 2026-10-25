"""Idempotently add only the separately proved mathematical source layer."""
import json,sys
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
from fixed_image import pascal_sets,write_json

def integrate(project=ROOT/'recovered'):
 path=project/'project.json';manifest=json.loads(path.read_text());results=[]
 for layer_path in [OUT/'layer.json',*sorted(OUT.glob('batch*/layer.json'))]:
  layer=json.loads(layer_path.read_text())
  existing=[s for s in pascal_sets(manifest)if s.get('source_directory')==layer['source_directory']]
  if existing:
   if existing!=[layer]:raise ValueError('A different math layer already exists')
   status='already_integrated'
  else:
   owned={r['va'] for s in pascal_sets(manifest)for r in s['functions']}
   if owned.intersection(r['va']for r in layer['functions']):raise ValueError('Math layer overlaps installed source')
   manifest.setdefault('pascal_layers',[]).append(layer);status='integrated'
  results.append({'status':status,'functions':len(layer['functions']),'indexed_bytes':sum(r['size']for r in layer['functions'])})
 if any(r['status']=='integrated'for r in results):write_json(path,manifest)
 return {'layers':results}
if __name__=='__main__':print(json.dumps(integrate()))
