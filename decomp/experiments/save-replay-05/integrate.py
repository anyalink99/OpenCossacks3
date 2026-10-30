"""Install only the 37 complete new proofs; preserve retained native backends."""
import copy,json
import build
from verify import link_proof,COUNT,sources
def main():
 native,index,manifest,pins=build.p.inputs();proof=json.loads((build.EXP/'proof.json').read_bytes())
 assert proof['accepted_count']==COUNT and proof['sources']==sources()
 layer=copy.deepcopy(manifest['pascal'])
 layer.update(module='save-replay-05',origin='recovered_pascal',source_directory='pascal-map-state',unit_directories=['pascal-replay-codecs','pascal-save-replay'],entry_point='StateProbe.dpr',output_image='StateProbe.dll',sources=[{'path':p,'sha256':h}for p,h in sorted(proof['sources'].items())],functions=[],skipped=[],claim='37 complete paired map/script/player Pascal bodies; 44 independently bounded cleanup bytes outside the fixed index are separate. Native child serializers, dynamic script invocation, parser/machine/terrain backends and empty-except player reader remain explicit native boundaries. No facades, ABI helpers or class metadata earn source credit.')
 occupied=[(x['va'],x['va']+x['size'])for s in [manifest['pascal'],*manifest['pascal_layers']]if s.get('module')!='save-replay-05'for x in s['functions']]
 for row in proof['functions']:
  assert row['status']=='full_pascal_exact'
  assert not any(a<row['va']+row['size']and row['va']<b for a,b in occupied)
  layer['functions'].append({'name':row['name'],'map_symbol':row['map_symbol'],'unit':row['map_symbol'].split('.')[0],'va':row['va'],'size':row['size'],'indexed_bytes':row['indexed_bytes'],'file_offset':native.get_offset_from_rva(row['va']-native.OPTIONAL_HEADER.ImageBase),'baseline_sha256':row['native_sha256'],'instructions':len(row['instruction_sizes']),'link_proof':link_proof(row)})
 manifest['pascal_layers']=[s for s in manifest['pascal_layers']if s.get('module')!='save-replay-05']+[layer]
 (build.D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
 print('Integrated',COUNT,'complete Pascal bodies')
if __name__=='__main__':main()
