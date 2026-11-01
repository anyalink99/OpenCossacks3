"""Install only the complete proved typed-state roots, split by stable carrier."""
import copy,json
import build
from verify import sources,link_proof,COUNT

def main():
 n,index,manifest,pins=build.p.inputs();proof=json.loads((build.EXP/'proof.json').read_bytes());assert proof['accepted_count']==COUNT and proof['sources']==sources()
 manifest['pascal_layers']=[x for x in manifest['pascal_layers']if not x.get('module','').startswith('save-replay-16-')]
 occupied=[(x['va'],x['va']+x['size'])for layer in [manifest['pascal'],*manifest['pascal_layers']]for x in layer['functions']]
 for carrier in proof['carriers']:
  layer=copy.deepcopy(manifest['pascal']);layer.update(module='save-replay-16-'+carrier['group'],origin='recovered_pascal',source_directory='pascal-typed-state',unit_directories=['pascal-save-extensions','pascal-scene-state'],entry_point=carrier['entry_point'],output_image=carrier['output_image'],sources=[{'path':p,'sha256':h}for p,h in sorted(proof['sources'].items())],functions=[],skipped=[],claim='Complete strict Pascal roots for typed script-state persistence. Every code and dense-case table byte is proved. Native/model facades and compiler startup are not installed or counted.')
  for row in proof['functions']:
   if row['carrier']!=carrier['group']:continue
   assert not any(a<row['va']+row['size']and row['va']<b for a,b in occupied);occupied.append((row['va'],row['va']+row['size']))
   layer['functions'].append({'name':row['name'],'map_symbol':row['map_symbol'],'unit':'C3TypedState','va':row['va'],'size':row['size'],'indexed_bytes':row['indexed_bytes'],'file_offset':n.get_offset_from_rva(row['va']-n.OPTIONAL_HEADER.ImageBase),'baseline_sha256':row['native_sha256'],'instructions':len(row['instruction_sizes']),'link_proof':link_proof(row)})
  manifest['pascal_layers'].append(layer)
 (build.D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode());print('Integrated',COUNT,'complete typed-state bodies')
if __name__=='__main__':main()
