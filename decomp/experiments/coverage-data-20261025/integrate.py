"""Idempotently add only the proved data layer; no ledger or other layers changed."""
import json,sys
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
def main():
 path=ROOT/'recovered/project.json';manifest=json.loads(path.read_text(encoding='utf-8'))
 layer=json.loads((OUT/'layer.json').read_text(encoding='utf-8'));identity=layer['source_directory']
 existing=[s for s in manifest.get('pascal_layers',[])if s.get('source_directory')==identity]
 if existing:
  if existing!=[layer]:raise ValueError('Existing data layer differs; integrate deliberately')
  print('Already integrated');return
 owned={r['va']for s in ([manifest['pascal']]if manifest.get('pascal')else[])+manifest.get('pascal_layers',[])for r in s['functions']}
 if owned.intersection(r['va']for r in layer['functions']):raise ValueError('New data VA overlaps installed source')
 manifest.setdefault('pascal_layers',[]).append(layer)
 path.write_bytes((json.dumps(manifest,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
 print('Integrated',len(layer['functions']),'bodies',sum(r['size']for r in layer['functions']),'bytes')
if __name__=='__main__':main()
