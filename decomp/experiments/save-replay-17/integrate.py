"""Install only the completely proved lifecycle and descriptor source increment."""
import copy,json
import build,verify
def main():
 proof=verify.produce();n,index,manifest,pins=build.p.inputs()
 manifest['pascal_layers']=[x for x in manifest['pascal_layers']if not x.get('module','').startswith('save-replay-17-')]
 occupied=[(x['va'],x['va']+x['size'])for layer in [manifest['pascal'],*manifest['pascal_layers']]for x in layer['functions']]
 for carrier in proof['carriers']:
  rows=verify.layer_functions(proof,carrier['group'],n)
  for row in rows:
   assert not any(a<row['va']+row['size']and row['va']<b for a,b in occupied);occupied.append((row['va'],row['va']+row['size']))
  layer=copy.deepcopy(manifest['pascal']);layer.update(module='save-replay-17-'+carrier['group'],origin='recovered_pascal',source_directory=verify.UNIT,unit_directories=['pascal-typed-state','pascal-save-extensions','pascal-scene-state'],entry_point=carrier['entry_point'],output_image=carrier['output_image'],sources=[{'path':p,'sha256':h}for p,h in sorted(proof['sources'].items())],functions=rows,skipped=[],claim='Complete strict Pascal bodies for typed value lifetime, descriptor classification/storage, child-schema completion and callback argument adapters. Native/model facades, runtime identities, metadata and unproved drafts are not installed or credited.')
  manifest['pascal_layers'].append(layer)
 (build.D/'recovered/project.json').write_bytes((json.dumps(manifest,indent=2)+'\n').encode());verify.installed(proof,n)
 print('Integrated',verify.COUNT,'complete bodies',proof['full_native_bytes'],'full native bytes')
if __name__=='__main__':main()
