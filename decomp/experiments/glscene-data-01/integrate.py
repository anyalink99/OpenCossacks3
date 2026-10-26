"""Install only the complete accepted bodies of the fixed first batch."""
import copy,json,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[1];sys.path.insert(0,str(EXP));import build
from fixed_image import write_json

def main():
 path=ROOT/'recovered/project.json';manifest=json.loads(path.read_bytes());native,_,_,_=build.p.inputs();report=json.loads((EXP/'proof.json').read_bytes())
 if report['selected_count']!=50:raise ValueError('Batch scope changed')
 rows={r['va']:r for r in report['functions']};total=0
 for group in build.SELECTION['groups']:
  accepted=[rows[r['va']]for r in group['roots']if rows[r['va']]['status'].endswith('_exact')]
  if not accepted:continue
  layer=copy.deepcopy(manifest['pascal']);layer.update(source_directory=group['source_directory'],unit_directories=group['unit_directories'],entry_point='GeometryCatalogProbe.dpr',output_image='GeometryCatalogProbe.dll',module='glscene-data-01-'+group['label'],origin='recovered_pascal',sources=group['sources'],functions=[])
  for row in accepted:
   proof={'schema':1,'compiled_va':row['compiled_va'],'native_va':row['va'],'size':row['size'],'compiled_sha256':row['compiled_sha256'],'native_sha256':row['baseline_sha256'],'instruction_sizes':row['instruction_sizes'],'patches':row['patches']}
   layer['functions'].append({'name':row['name'],'va':row['va'],'size':row['size'],'baseline_sha256':row['baseline_sha256'],'instructions':row['instructions'],'unit':row['symbol'].split('.')[0],'indexed_bytes':row['size'],'file_offset':native.get_offset_from_rva(row['va']-native.OPTIONAL_HEADER.ImageBase),'link_proof':proof})
  existing=[s for s in manifest['pascal_layers']if s.get('module')==layer['module']]
  if existing and existing!=[layer]:raise ValueError('Existing data layer differs')
  if not existing:
   occupied={r['va']for s in [manifest['pascal'],*manifest['pascal_layers']]for r in s['functions']}
   if occupied.intersection(r['va']for r in layer['functions']):raise ValueError('Accepted source overlap')
   manifest['pascal_layers'].append(layer)
  write_json(EXP/('layer-'+group['label']+'.json'),layer);total+=len(accepted)
 write_json(path,manifest);print('Integrated',total,'full Pascal functions from batch 01')
if __name__=='__main__':main()
