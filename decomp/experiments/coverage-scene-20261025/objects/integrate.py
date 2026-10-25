"""Generate/add only the independently proved scene layer; preserve other layers."""
import copy,json,shutil,sys
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[2]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
def main():
 manifest_path=ROOT/'recovered/project.json';manifest=p.read(manifest_path)
 frozen=OUT/'pass03';report=p.read(frozen/'report.json');native,_,_,_=p.inputs()
 destination=ROOT/'recovered/pascal-coverage-scene/objects';destination.mkdir(exist_ok=True)
 (destination/'.gitattributes').write_text('* -text whitespace=blank-at-eol,blank-at-eof,space-before-tab,cr-at-eol\n')
 for name in ('SceneObjects.pas','Pilot.dpr'):shutil.copyfile(frozen/name,destination/name)
 layer=copy.deepcopy(manifest['pascal']);layer.update(source_directory='pascal-coverage-scene/objects',entry_point='Pilot.dpr',output_image='Pilot.dll',functions=[],sources=[],module='scene-object-transforms',origin='recovered_pascal',claim='Proved borrowed transform operations; compiler-only helper bodies, carrier VMT and anchors excluded.')
 layer.pop('skipped',None)
 for name in ('SceneObjects.pas','Pilot.dpr'):layer['sources'].append({'path':'pascal-coverage-scene/objects/'+name,'sha256':p.sha((destination/name).read_bytes())})
 compiled=p.load_pe((frozen/'build/Pilot.dll').read_bytes())
 for row in report['functions']:
  assert row['status'] in ('literal_exact','address_resolved_exact')
  code=p.image_bytes(compiled,row['compiled_va'],row['compiled_bytes']);instructions=p.decode(code,row['compiled_va'])
  proof={'schema':1,'compiled_va':row['compiled_va'],'native_va':row['va'],'size':row['native_bytes'],'compiled_sha256':row['compiled_sha256'],'native_sha256':row['native_sha256'],'instruction_sizes':[i.size for i in instructions],'patches':row['patches'],'compiled_finally_handlers':[]}
  layer['functions'].append({'name':row['name'],'unit':'SceneObjects','map_symbol':'SceneObjects.'+row['name'],'va':row['va'],'size':row['native_bytes'],'file_offset':native.get_offset_from_rva(row['va']-native.OPTIONAL_HEADER.ImageBase),'baseline_sha256':row['native_sha256'],'instructions':len(instructions),'link_proof':proof,'indexed_bytes':row['indexed_bytes']})
 (OUT/'layer.json').write_text(json.dumps(layer,indent=2)+'\n')
 layers=manifest.setdefault('pascal_layers',[]);matches=[i for i,s in enumerate(layers)if s.get('source_directory')=='pascal-coverage-scene/objects']
 assert len(matches)<=1
 if matches:layers[matches[0]]=layer
 else:layers.append(layer)
 manifest_path.write_text(json.dumps(manifest,indent=2)+'\n')
 print('Integrated scene object layer:',len(layer['functions']),'bodies /',sum(r['indexed_bytes']for r in layer['functions']),'indexed bytes')
if __name__=='__main__':main()
