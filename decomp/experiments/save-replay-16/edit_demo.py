"""Owned nested callback policy edit -> complete EXE -> revised typed-state fixtures."""
import argparse,copy,json,shutil,subprocess,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--project',default='.local/typed16edit');ap.add_argument('--storage',type=Path);a=ap.parse_args()
 if a.storage:
  common=Path(subprocess.check_output(['git','rev-parse','--git-common-dir'],cwd=D.parent,text=True).strip());common=(common if common.is_absolute()else D.parent/common).resolve()
  storage=a.storage.resolve();relative=storage.relative_to(common.parent)
  if not relative.parts or common==storage or common in storage.parents:raise ValueError('Use owned short storage inside the owning clone, outside Git metadata')
  marker=storage/'.recovery-short-validation.json'
  if not marker.is_file()or json.loads(marker.read_bytes())!={'schema':1,'purpose':'recovery-short-validation','git_common_dir':str(common)}:raise ValueError('Initialize owned short storage with the guarded validation driver first')
  holder=Path(tempfile.mkdtemp(prefix='state-edit-',dir=storage));project=holder/'project'
  (holder/'.owned-state-edit.json').write_text(json.dumps({'schema':1,'purpose':'save-replay-16-owned-edit'}))
 else:
  project=(D/a.project).resolve();project.relative_to((D/'.local').resolve())
 if project.exists():raise ValueError('Preserve existing edit copy; choose fresh --project')
 shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 source=project/'pascal-typed-state/C3TypedState.pas';original=source.read_bytes();edited_source=original
 changes=[
  (b'Member.Name,Owner,True));end;Inc(Size,Extra)',b'Member.Name,Owner,False));end;Inc(Size,Extra)'),
  (b'M.Name,Owner,True);end;if Callback<>nil',b'M.Name,Owner,False);end;if Callback<>nil'),
  (b'Pointer(Integer(Dest)+Integer(Data)),Name,Owner,True,True)',b'Pointer(Integer(Dest)+Integer(Data)),Name,Owner,False,True)')]
 for before,after in changes:
  assert edited_source.count(before)==1,before
  edited_source=edited_source.replace(before,after)
 source.write_bytes(edited_source)
 with (project/'edit-build.log').open('w',encoding='utf-8')as log:
  result=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes','--nasm',str((D/'recovered/tools/nasm.exe').resolve())],stdout=log,stderr=subprocess.STDOUT)
 assert result.returncode==0,'Edited EXE failed; see owned edit-build.log'
 baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes();assert len(baseline)==len(edited)
 diffs=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b]
 layers=[s for s in json.loads((project/'project.json').read_bytes())['pascal_layers']if s.get('module','').startswith('save-replay-16-')]
 layer=next(x for x in layers if x['module']=='save-replay-16-core')
 sys.path.insert(0,str(D/'toolchain/c3'));from address_link import load_pe
 native=load_pe(baseline);addresses=[0x70b382,0x70b4ef,0x70b7d4];expected=[native.get_offset_from_rva(va-native.OPTIONAL_HEADER.ImageBase)for va in addresses]
 assert diffs==expected and all(baseline[i]==1 and edited[i]==0 for i in diffs),diffs
 fixture=project/'pascal-typed-state/TypedStateChecks.dpr';text=fixture.read_bytes();needle=b'ExpectedNestedCallbacks=True';assert text.count(needle)==1;fixture.write_bytes(text.replace(needle,b'ExpectedNestedCallbacks=False'))
 cfg=copy.deepcopy(layer);cfg.update(source_directory='src',entry_point='TypedStateChecks.dpr',output_image='TypedStateChecks.exe')
 for key in ['compiler','library_directory']:cfg[key]=str(project/cfg[key])
 for key in ['libraries','compiler_support']:
  for item in cfg.get(key,[]):item['path']=str(project/item['path'])
 with tempfile.TemporaryDirectory(prefix='c3sr5-edit-')as folder:
  root=Path(folder)
  for name in ['pascal-typed-state','pascal-save-extensions','pascal-scene-state']:
   dest=root/('src'if name=='pascal-typed-state'else name);dest.mkdir()
   for f in (project/name).iterdir():
    if f.suffix in ['.pas','.inc','.dpr']:shutil.copy2(f,dest/f.name)
  compile_pascal(root,cfg);test=subprocess.run([str(root/'src/build/TypedStateChecks.exe')],capture_output=True,text=True,timeout=35)
 assert test.returncode==0,test.stdout+test.stderr
 checks=int(test.stdout.split()[1]);assert checks>=14800
 report={'status':'passed','source':'pascal-typed-state/C3TypedState.pas','original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),'edit':{'policy':'Nested class field callbacks','methods':['TContext.ValueSize','TContext.WriteValue','TContext.ReadValue'],'before':True,'after':False},'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),'whole_exe_size':len(edited),'differences':[{'file_offset':i,'native_va':va,'before':baseline[i],'after':edited[i]}for i,va in zip(diffs,addresses)],'all_other_exe_bytes_unchanged':True,'fixture_checks':checks,'runtime_tested':False,'scope':'Owned source/project copy and complete EXE. All three source methods switch nested-field callbacks off together; size/write/read remain consistent. Revised owned nested fixtures pass. Natural engine save/load, native interpreter callbacks and replay execution are untested.'}
 (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report,indent=2))
if __name__=='__main__':main()
