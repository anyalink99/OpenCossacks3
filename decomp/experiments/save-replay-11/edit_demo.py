"""Owned OSW numeric-key marker policy edit -> complete EXE -> changed fixtures."""
import argparse,copy,json,shutil,subprocess,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--project',default='.local/osw11edit');ap.add_argument('--storage',type=Path);a=ap.parse_args()
 if a.storage:
  common=Path(subprocess.check_output(['git','rev-parse','--git-common-dir'],cwd=D.parent,text=True).strip());common=(common if common.is_absolute()else D.parent/common).resolve()
  storage=a.storage.resolve();relative=storage.relative_to(common.parent)
  if not relative.parts or common==storage or common in storage.parents:raise ValueError('Use owned short storage inside the owning clone, outside Git metadata')
  marker=storage/'.recovery-short-validation.json'
  if not marker.is_file()or json.loads(marker.read_bytes())!={'schema':1,'purpose':'recovery-short-validation','git_common_dir':str(common)}:raise ValueError('Initialize owned short storage with the guarded validation driver first')
  holder=Path(tempfile.mkdtemp(prefix='state-edit-',dir=storage));project=holder/'project'
  (holder/'.owned-state-edit.json').write_text(json.dumps({'schema':1,'purpose':'save-replay-11-owned-edit'}))
 else:
  project=(D/a.project).resolve();project.relative_to((D/'.local').resolve())
 if project.exists():raise ValueError('Preserve existing edit copy; choose fresh --project')
 shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 source=project/'pascal-osw-values/C3OSWValues.pas';original=source.read_bytes()
 needle=b"if P^='*'then Result:=True";assert original.count(needle)==1
 source.write_bytes(original.replace(needle,b"if P^='#'then Result:=True"))
 with (project/'edit-build.log').open('w',encoding='utf-8')as log:
  result=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes','--nasm',str((D/'recovered/tools/nasm.exe').resolve())],stdout=log,stderr=subprocess.STDOUT)
 assert result.returncode==0,'Edited EXE failed; see owned edit-build.log'
 baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes();assert len(baseline)==len(edited)
 diffs=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b]
 layer=next(s for s in json.loads((project/'project.json').read_bytes())['pascal_layers']if s.get('module')=='save-replay-11')
 row=next(r for r in layer['functions']if r['va']==0x8953e8)
 assert diffs==[row['file_offset']+0x22]and baseline[diffs[0]]==42 and edited[diffs[0]]==35
 fixture=project/'pascal-osw-values/ValuesChecks.dpr';text=fixture.read_bytes();needle=b"NumericMarker:AnsiChar='*'";assert text.count(needle)==1;fixture.write_bytes(text.replace(needle,b"NumericMarker:AnsiChar='#'"))
 cfg=copy.deepcopy(layer);cfg.update(source_directory='src',entry_point='ValuesChecks.dpr',output_image='ValuesChecks.exe')
 for key in ['compiler','library_directory']:cfg[key]=str(project/cfg[key])
 for key in ['libraries','compiler_support']:
  for item in cfg.get(key,[]):item['path']=str(project/item['path'])
 with tempfile.TemporaryDirectory(prefix='c3sr5-edit-')as folder:
  root=Path(folder)
  for name in ['pascal-osw-values','pascal-osw-properties']:
   dest=root/('src'if name=='pascal-osw-values'else name);dest.mkdir()
   for f in (project/name).iterdir():
    if f.suffix in ['.pas','.inc','.dpr']:shutil.copy2(f,dest/f.name)
  compile_pascal(root,cfg);test=subprocess.run([str(root/'src/build/ValuesChecks.exe')],capture_output=True,text=True,timeout=35)
 assert test.returncode==0,test.stdout+test.stderr
 checks=int(test.stdout.split()[1]);assert checks>=70000
 report={'status':'passed','source':'pascal-osw-values/C3OSWValues.pas','original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),'edit':{'method':'NumericSection','leading_marker_before':'*','leading_marker_after':'#'},'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),'whole_exe_size':len(edited),'differences':[{'file_offset':i,'native_va':row['va']+i-row['file_offset'],'before':baseline[i],'after':edited[i]}for i in diffs],'all_other_exe_bytes_unchanged':True,'fixture_checks':checks,'runtime_tested':False,'scope':'Owned source copy and complete EXE only. Revised Delphi fixture expectations pass. Native node storage/codec boundaries use explicit owned fixture models; no natural game loading or backend equivalence is claimed.'}
 (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report,indent=2))
if __name__=='__main__':main()
