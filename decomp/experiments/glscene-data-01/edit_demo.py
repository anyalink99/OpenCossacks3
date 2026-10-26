"""Owned source edit -> full EXE patch -> CPU behavior, never launch the game."""
import argparse,hashlib,json,shutil,subprocess,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[1]
sys.path.insert(0,str(EXP));import build
from fixed_image import compile_pascal,write_json

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--project',default='.local/data01-edit');a=ap.parse_args()
 project=(ROOT/a.project).resolve();project.relative_to((ROOT/'.local').resolve())
 if project.exists():raise ValueError('Preserve existing edit-demo project; choose a fresh --project')
 shutil.copytree(ROOT/'recovered',project,ignore=shutil.ignore_patterns('__pycache__'))
 source=project/'pascal-glscene-data-01/common/NativeDataLists.pas';original=source.read_bytes();needle=b'GrowthDelta:=16;'
 if original.count(needle)!=1:raise ValueError('Edit scope changed')
 source.write_bytes(original.replace(needle,b'GrowthDelta:=32;'))
 with (project/'edit-build.log').open('w',encoding='utf-8')as log:
  result=subprocess.run([sys.executable,str(ROOT/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes'],stdout=log,stderr=subprocess.STDOUT)
 if result.returncode:raise ValueError('Edited full build refused; see ignored edit-build.log')
 baseline=(ROOT/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes()
 if len(edited)!=len(baseline):raise ValueError('Edited EXE size changed')
 differences=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b]
 expected_va=0x4aab54;manifest=json.loads((project/'project.json').read_bytes())
 row=next(r for s in [manifest['pascal'],*manifest['pascal_layers']]for r in s['functions']if r['va']==expected_va)
 if len(differences)!=1 or not row['file_offset']<=differences[0]<row['file_offset']+row['size']:raise ValueError('Edit changed bytes outside the single constructor immediate')
 at=differences[0]
 if baseline[at]!=16 or edited[at]!=32:raise ValueError('Unexpected literal change')
 group=next(g for g in build.SELECTION['groups']if g['label']=='svn-2003-12-31-GLScene')
 directory=project/'edit-fixture';directory.mkdir()
 text=(EXP/'DataTests.dpr').read_text().replace('{$APPTYPE CONSOLE}','{$APPTYPE CONSOLE} {$DEFINE NATIVE_VIEWS}').replace('P.GrowthDelta=16','P.GrowthDelta=32')
 (directory/'Pilot.dpr').write_bytes(text.encode())
 settings=build.p.settings_for(manifest,'edit-fixture');settings.update(output_image='Pilot.exe',unit_directories=group['unit_directories']);compile_pascal(project,settings)
 result=subprocess.run([str(directory/'build/Pilot.exe')],capture_output=True,text=True,timeout=30)
 if result.returncode:raise ValueError('Edited owned fixture failed: '+result.stdout+result.stderr)
 fixture=json.loads(result.stdout)
 if fixture['status']!='passed':raise ValueError(fixture)
 record={'status':'passed','batch':1,'source':source.relative_to(project).as_posix(),'original_source_sha256':build.p.sha(original),'edited_source_sha256':build.p.sha(source.read_bytes()),'edit':{'field':'TPtrList.GrowthDelta default','before':16,'after':32},'native_function':expected_va,'whole_exe_size':len(edited),'reference_sha256':build.p.sha(baseline),'edited_exe_sha256':build.p.sha(edited),'differences':[{'file_offset':at,'native_va':expected_va+at-row['file_offset'],'before':16,'after':32}],'all_other_exe_bytes_unchanged':True,'fixture':fixture,'runtime_tested':False,'scope':'Full edited EXE verified bytewise; edited source behavior runs only in owned historical compiler classes. No native game process or installed assets touched.'}
 write_json(EXP/'edit-demo.json',record);print(json.dumps(record,indent=2))
if __name__=='__main__':main()
