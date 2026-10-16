"""Recompile the archived main-module edit and reconstruct its complete EXE."""
import copy,json,shutil,sys,time
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import camera_edit as c
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import code_symbols
from library_batch import map_entries,unique_names
from rtl_catalog import canonical
def main():
    demo=OUT/'edited-demo';archive=p.read(demo/'archive.json')
    for name,digest in archive['artifacts'].items():assert p.sha((demo/name).read_bytes())==digest,name
    native,index,_,pins=p.inputs();baseline=(ROOT/'game/cossacks.exe').read_bytes();image=(demo/'cossacks.cubic.exe').read_bytes();old=p.read(demo/'placement.json')
    c.verify_image(image,old,baseline)
    layer=p.read(demo/'camera-layer.json');settings=copy.deepcopy(layer)
    for key in ['compiler','library_directory']:settings[key]=str((ROOT/'recovered'/settings[key]).resolve())
    for key in ['libraries','compiler_support']:
        for r in settings[key]:r['path']=str((ROOT/'recovered'/r['path']).resolve())
    settings.update(source_directory='fresh',sources=[],functions=[])
    scratch=ROOT/'.local'/('camera-edit-replay-'+str(time.time_ns()));directory=scratch/'fresh';directory.mkdir(parents=True)
    for name in ['CameraMotion.pas','Pilot.dpr']:shutil.copyfile(demo/name,directory/name)
    pe=compile_pascal(scratch,settings);maps=(directory/'build/Pilot.map').read_text(encoding='utf-8')
    names=unique_names(map_entries(maps,pe));symbols={s['name']:s for s in code_symbols(maps,pe,'CameraMotion').values()}
    bindings={names[canonical(r['symbol'])]:r['native_va']for r in layer['camera_bindings']if canonical(r['symbol'])in names}
    changed=[]
    for entry in old['placements']:
        symbol=symbols[entry['name']];code,fields=c.edited_body(pe,symbol['va'],symbol['upper_bound'])
        assert p.sha(code)==entry['compiled_sha256']and len(code)==entry['new_size']
        row=next(r for r in layer['functions']if r['name']==entry['name'])
        changed.append({'row':row,'va':symbol['va'],'code':code,'fields':fields,'bindings':bindings,'pe':pe})
    rebuilt,placement=c.place(baseline,index,changed);assert rebuilt==image
    result={'status':'passed','pins':pins,'fresh_source_compile':True,'whole_edited_image_reconstructed':True,
      'changed_bodies':len(changed),'before_bytes':488,'after_bytes':538,'image_sha256':p.sha(image),
      'archive_sha256':p.sha((demo/'archive.json').read_bytes()),'scratch':str(scratch),
      'claim':'Same main camera source edit, pinned compiler/DCUs, complete declared placement and loader fixups; no new recovery credit.'}
    (OUT/'edit-verification.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items()if k!='pins'}))
if __name__=='__main__':main()
