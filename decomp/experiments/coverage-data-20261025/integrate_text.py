import json
from text_support import OUT,ROOT
def main():
 path=ROOT/'recovered/project.json';manifest=json.loads(path.read_text(encoding='utf-8'));layer=json.loads((OUT/'layer-text.json').read_text())
 existing=[s for s in manifest.get('pascal_layers',[])if s.get('source_directory')==layer['source_directory']]
 if existing:
  if existing!=[layer]:raise ValueError('Existing text layer differs')
  print('Already integrated');return
 owned={r['va']for s in ([manifest['pascal']]if manifest.get('pascal')else[])+manifest.get('pascal_layers',[])for r in s['functions']}
 assert not owned.intersection(r['va']for r in layer['functions'])
 manifest.setdefault('pascal_layers',[]).append(layer);path.write_bytes((json.dumps(manifest,ensure_ascii=False,indent=2)+'\n').encode())
 print('Integrated 2 bodies /130 indexed bytes')
if __name__=='__main__':main()
