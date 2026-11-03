"""Owned grid invalidation policy edit -> full EXE -> revised CPU behavior."""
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
 holder=Path(tempfile.mkdtemp(prefix='schema-edit-',dir=storage));project=holder/'project'
 (holder/'.owned-state-edit.json').write_text(json.dumps({'schema':1,'purpose':'save-replay-33-owned-edit'}))
 shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 source=project/'pascal-pool-collision/C3PoolCollision.pas';original=source.read_bytes()
 before=b'NeedsUpdate:=True;';after=b'NeedsUpdate:=False;';assert original.count(before)==2;source.write_bytes(original.replace(before,after,1))
 with(holder/'edit-build.log').open('w',encoding='utf-8')as log:
  result=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes','--nasm',str((D/'recovered/tools/nasm.exe').resolve())],stdout=log,stderr=subprocess.STDOUT)
 assert result.returncode==0,'Edited EXE failed; see owned edit-build.log'
 baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes();assert len(baseline)==len(edited)
 proof=json.loads((EXP/'proof.json').read_bytes());row=next(x for x in proof['functions']if x['va']==0x7d76cc);raw=bytes.fromhex(row['native']);native=load_pe(baseline)
 import capstone
 ins=list(capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(raw,row['va']));q=next(i for i in ins if i.mnemonic=='mov'and i.op_str=='byte ptr [ebx + 0x64], 1');assert bytes(q.bytes)==bytes.fromhex('c6436401')
 offset=native.get_offset_from_rva(q.address-native.OPTIONAL_HEADER.ImageBase)+3
 assert baseline[offset]==1 and edited[offset]==0
 diffs=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b];assert diffs==[offset],diffs
 differences=[{'file_offset':i,'native_va':q.address+3+i-offset,'before':baseline[i],'after':edited[i]}for i in diffs]
 fixture=project/'pascal-pool-collision/CollisionChecks.dpr';text=fixture.read_bytes();needle=b'ExpectedResetDirty=True';assert text.count(needle)==1;fixture.write_bytes(text.replace(needle,b'ExpectedResetDirty=False'))
 m=json.loads((project/'project.json').read_bytes());cfg=copy.deepcopy(next(x for x in m['pascal_layers']if x.get('module')=='save-replay-33-collision'))
 cfg.update(source_directory='src',entry_point='CollisionChecks.dpr',output_image='CollisionChecks.exe',unit_directories=[])
 for key in ['compiler','library_directory']:cfg[key]=str(project/cfg[key])
 for key in ['libraries','compiler_support']:
  for item in cfg.get(key,[]):item['path']=str(project/item['path'])
 with tempfile.TemporaryDirectory(prefix='c3-topology-edit-')as folder:
  root=Path(folder);dest=root/'src';dest.mkdir()
  for f in list((project/'pascal-pool-collision').iterdir()):
   if f.suffix in ['.pas','.inc','.dpr']:shutil.copy2(f,dest/f.name)
  compile_pascal(root,cfg);test=subprocess.run([str(root/'src/build/CollisionChecks.exe')],capture_output=True,text=True,timeout=45)
 assert test.returncode==0,test.stdout+test.stderr
 line=next(x for x in test.stdout.splitlines()if x.startswith('checks '));checks=int(line.split()[1]);models=int(line.split()[3]);assert(checks,models)==(5558,10350)
 report={'status':'passed','source':'pascal-pool-collision/C3PoolCollision.pas','original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),'edit':{'policy':'Suppress ResetLabels dirty notification only; Resize still sets its dirty flag. Revised CPU goldens observe both policies.','before':True,'after':False},'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),'whole_exe_size':len(edited),'differences':differences,'all_other_exe_bytes_unchanged':True,'fixture_checks':checks,'model_calls':models,'runtime_tested':False,'scope':'Owned source/project copy and complete EXE. Revised CPU fixtures require ResetLabels dirty=False while Resize dirty=True, preserving collision/mask goldens, profile dimensions, constructor defaults and model failure cleanup. Native services and lifetime boundaries are explicit models; natural game/save/replay behavior is not executed.'}
 (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report,indent=2))
if __name__=='__main__':main()
