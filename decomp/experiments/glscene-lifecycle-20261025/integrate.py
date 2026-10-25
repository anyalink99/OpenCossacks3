"""Whitelist only full proved Pascal roots from the historical source carriers."""
import argparse,copy,json,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import pascal_sets,write_json
from build import SELECTION,runtime_bindings

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--round',default='pass06');ap.add_argument('--replace',action='store_true');args=ap.parse_args()
 project=ROOT/'recovered';path=project/'project.json';manifest=json.loads(path.read_bytes());native,_,_,_=p.inputs();total=0;size=0
 for group in SELECTION['groups']:
  label=group['label'];report=json.loads((EXP/args.round/label/'report.json').read_bytes());report['functions']=[r for r in report['functions']if r['status'].endswith('_exact')]
  layer=copy.deepcopy(manifest['pascal']);folder=group['source_directory']
  layer.update(source_directory=folder,entry_point='GeometryCatalogProbe.dpr',output_image='GeometryCatalogProbe.dll',module='glscene-lifecycle-'+label,origin='recovered_pascal')
  layer['sources']=[{'path':folder+'/'+name,'sha256':p.sha((project/folder/name).read_bytes())}for name in [item['file']for item in group['inputs']]]
  layer['functions']=[]
  for row in report['functions']:
   proof={'schema':1,'compiled_va':row['compiled_va'],'native_va':row['va'],'size':row['size'],'compiled_sha256':row['compiled_sha256'],'native_sha256':row['baseline_sha256'],'instruction_sizes':row['instruction_sizes'],'patches':row['patches']}
   if row.get('tail_ownership'):
    compiled=p.load_pe((EXP/args.round/label/'build/GeometryCatalogProbe.dll').read_bytes());text=(EXP/args.round/label/'build/GeometryCatalogProbe.map').read_text();runtime=runtime_bindings(text,compiled,native)
    proof['compiled_finally_handlers']=sorted(runtime)
   layer['functions'].append({'name':row['name'],'va':row['va'],'size':row['size'],'baseline_sha256':row['baseline_sha256'],'instructions':row['instructions'],'unit':row['symbol'].split('.')[0],'indexed_bytes':row['indexed_bytes'],'file_offset':native.get_offset_from_rva(row['va']-native.OPTIONAL_HEADER.ImageBase),'link_proof':proof})
  write_json(EXP/('layer-'+label+'.json'),layer)
  existing=[s for s in pascal_sets(manifest)if s.get('source_directory')==folder]
  if existing:
   if existing!=[layer]:
    if not args.replace or len(existing)!=1 or {r['va']for r in existing[0]['functions']}!={r['va']for r in layer['functions']}:raise ValueError('Installed scene carrier differs')
    manifest['pascal_layers'][manifest['pascal_layers'].index(existing[0])]=layer
  else:
   owned={r['va']for s in pascal_sets(manifest)for r in s['functions']}
   if owned.intersection(r['va']for r in layer['functions']):raise ValueError('Source overlap')
   manifest.setdefault('pascal_layers',[]).append(layer)
  total+=len(layer['functions']);size+=sum(r['size']for r in layer['functions'])
 write_json(path,manifest);print('Integrated',total,'complete Pascal bodies /',size,'full bytes including independently owned tails')
if __name__=='__main__':main()
