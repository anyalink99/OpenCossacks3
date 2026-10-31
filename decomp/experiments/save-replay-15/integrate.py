"""Install complete terrain backend and OSW bodies; retain native services."""
import copy,json
import build
from verify import link_proof,COUNT,sources
def main():
 native,index,manifest,pins=build.p.inputs();proof=json.loads((build.EXP/'proof.json').read_bytes())
 assert proof['accepted_count']==COUNT and proof['sources']==sources()
 layer=copy.deepcopy(manifest['pascal'])
 layer.update(module='save-replay-15',origin='recovered_pascal',source_directory='pascal-terrain-osw',unit_directories=['pascal-terrain-mesh','pascal-osw-document','pascal-osw-properties'],entry_point='TerrainOSWProbe.dpr',output_image='TerrainOSWProbe.dll',sources=[{'path':p,'sha256':h}for p,h in sorted(proof['sources'].items())],functions=[],skipped=[],claim='28 complete terrain backend and OSW serialization bodies. Native facades and opt-in fixture models earn no source credit; deferred drafts remain outside Git.')
 occupied=[(x['va'],x['va']+x['size'])for s in [manifest['pascal'],*manifest['pascal_layers']]if s.get('module')!='save-replay-15'for x in s['functions']]
 for row in proof['functions']:
  assert row['status']=='full_pascal_exact'
  assert not any(a<row['va']+row['size']and row['va']<b for a,b in occupied)
  layer['functions'].append({'name':row['name'],'map_symbol':row['map_symbol'],'unit':row['map_symbol'].split('.')[0],'va':row['va'],'size':row['size'],'indexed_bytes':row['indexed_bytes'],'file_offset':native.get_offset_from_rva(row['va']-native.OPTIONAL_HEADER.ImageBase),'baseline_sha256':row['native_sha256'],'instructions':len(row['instruction_sizes']),'link_proof':link_proof(row)})
 manifest['pascal_layers']=[s for s in manifest['pascal_layers']if s.get('module')!='save-replay-15']+[layer]
 (build.D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode())
 print('Integrated',COUNT,'complete Pascal bodies')
if __name__=='__main__':main()
