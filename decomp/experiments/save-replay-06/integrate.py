"""Install only the 38 complete new proofs; preserve retained native backends."""
import copy,json
import build
from verify import link_proof,COUNT,sources
def main():
 native,index,manifest,pins=build.p.inputs();proof=json.loads((build.EXP/'proof.json').read_bytes())
 assert proof['accepted_count']==COUNT and proof['sources']==sources()
 layer=copy.deepcopy(manifest['pascal'])
 layer.update(module='save-replay-06',origin='recovered_pascal',source_directory='pascal-environment-state',unit_directories=['pascal-map-state','pascal-replay-codecs','pascal-save-replay'],entry_point='EnvironmentProbe.dpr',output_image='EnvironmentProbe.dll',sources=[{'path':p,'sha256':h}for p,h in sorted(proof['sources'].items())],functions=[],skipped=[],claim='38 complete environment/clock/sky/air/cloud/light serializers; 9438 indexed plus 98 independent cleanup bytes, 9536 full bytes within user cap 10000. Borrowed views, native facades, opt-in fixture models and stock ABI/VMT identities earn no source credit.')
 occupied=[(x['va'],x['va']+x['size'])for s in [manifest['pascal'],*manifest['pascal_layers']]if s.get('module')!='save-replay-06'for x in s['functions']]
 for row in proof['functions']:
  assert row['status']=='full_pascal_exact'
  assert not any(a<row['va']+row['size']and row['va']<b for a,b in occupied)
  layer['functions'].append({'name':row['name'],'map_symbol':row['map_symbol'],'unit':row['map_symbol'].split('.')[0],'va':row['va'],'size':row['size'],'indexed_bytes':row['indexed_bytes'],'file_offset':native.get_offset_from_rva(row['va']-native.OPTIONAL_HEADER.ImageBase),'baseline_sha256':row['native_sha256'],'instructions':len(row['instruction_sizes']),'link_proof':link_proof(row)})
 manifest['pascal_layers']=[s for s in manifest['pascal_layers']if s.get('module')!='save-replay-06']+[layer]
 (build.D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
 print('Integrated',COUNT,'complete Pascal bodies')
if __name__=='__main__':main()
