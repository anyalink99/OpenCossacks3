"""Owned callback arity policy edit -> full EXE -> revised CPU fixture behavior."""
import argparse,copy,json,shutil,subprocess,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from address_link import load_pe
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--storage',type=Path,required=True);a=ap.parse_args()
 common=Path(subprocess.check_output(['git','rev-parse','--git-common-dir'],cwd=D.parent,text=True).strip());common=(common if common.is_absolute()else D.parent/common).resolve()
 storage=a.storage.resolve();relative=storage.relative_to(common.parent)
 if not relative.parts or common==storage or common in storage.parents:raise ValueError('Use owned short storage inside the owning clone, outside Git metadata')
 marker=storage/'.recovery-short-validation.json'
 if not marker.is_file()or json.loads(marker.read_bytes())!={'schema':1,'purpose':'recovery-short-validation','git_common_dir':str(common)}:raise ValueError('Initialize owned short storage with the guarded validation driver first')
 holder=Path(tempfile.mkdtemp(prefix='life-edit-',dir=storage));project=holder/'project'
 (holder/'.owned-state-edit.json').write_text(json.dumps({'schema':1,'purpose':'save-replay-17-owned-edit'}))
 shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 source=project/'pascal-typed-lifecycle/C3TypedCallbacks.pas';original=source.read_bytes()
 before=b'(MeasureFunc.ArgumentCount<6)';after=b'(MeasureFunc.ArgumentCount<5)';assert original.count(before)==1;source.write_bytes(original.replace(before,after))
 with(holder/'edit-build.log').open('w',encoding='utf-8')as log:
  result=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes','--nasm',str((D/'recovered/tools/nasm.exe').resolve())],stdout=log,stderr=subprocess.STDOUT)
 assert result.returncode==0,'Edited EXE failed; see owned edit-build.log'
 baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes();assert len(baseline)==len(edited)
 proof=json.loads((EXP/'proof.json').read_bytes());row=next(x for x in proof['functions']if x['map_symbol']=='C3TypedCallbacks.TCallback.Measure');raw=bytes.fromhex(row['native']);assert raw.count(bytes.fromhex('83f806'))==1
 address=row['va']+raw.index(bytes.fromhex('83f806'))+2;native=load_pe(baseline);offset=native.get_offset_from_rva(address-native.OPTIONAL_HEADER.ImageBase)
 diffs=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b];assert diffs==[offset]and baseline[offset]==6 and edited[offset]==5,diffs
 fixture=project/'pascal-typed-lifecycle/LifecycleChecks.dpr';text=fixture.read_bytes();needle=b'ExpectedMeasureLimit=6';assert text.count(needle)==1;fixture.write_bytes(text.replace(needle,b'ExpectedMeasureLimit=5'))
 m=json.loads((project/'project.json').read_bytes());cfg=copy.deepcopy(next(x for x in m['pascal_layers']if x.get('module')=='save-replay-17-life'))
 cfg.update(source_directory='src',entry_point='LifecycleChecks.dpr',output_image='LifecycleChecks.exe')
 for key in ['compiler','library_directory']:cfg[key]=str(project/cfg[key])
 for key in ['libraries','compiler_support']:
  for item in cfg.get(key,[]):item['path']=str(project/item['path'])
 with tempfile.TemporaryDirectory(prefix='c3-life-edit-')as folder:
  root=Path(folder)
  for name in ['pascal-typed-lifecycle','pascal-typed-state','pascal-save-extensions','pascal-scene-state']:
   dest=root/('src'if name=='pascal-typed-lifecycle'else name);dest.mkdir()
   for f in(project/name).iterdir():
    if f.suffix in ['.pas','.inc','.dpr']:shutil.copy2(f,dest/f.name)
  compile_pascal(root,cfg);test=subprocess.run([str(root/'src/build/LifecycleChecks.exe')],capture_output=True,text=True,timeout=45)
 assert test.returncode==0,test.stdout+test.stderr
 line=next(x for x in test.stdout.splitlines()if x.startswith('checks '));checks=int(line.split()[1]);models=int(line.split()[3]);assert checks==5120 and models==1375
 report={'status':'passed','source':'pascal-typed-lifecycle/C3TypedCallbacks.pas','original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),'edit':{'policy':'Admit measure callbacks with fewer than five arguments instead of fewer than six','before_exclusive_limit':6,'after_exclusive_limit':5},'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),'whole_exe_size':len(edited),'differences':[{'file_offset':offset,'native_va':address,'before':6,'after':5}],'all_other_exe_bytes_unchanged':True,'fixture_checks':checks,'model_calls':models,'runtime_tested':False,'scope':'Owned source/project copy and complete EXE. Revised CPU fixtures verify that five-argument measure callbacks now return zero without invocation; callback argument order, read/write/skip policies and all lifetime/schema fixtures remain checked. The edited game EXE and natural save/replay behavior are not executed.'}
 (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report,indent=2))
if __name__=='__main__':main()
