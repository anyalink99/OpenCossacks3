"""Owned unreached-distance sentinel edit -> full EXE -> revised CPU fixture behavior."""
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
 (holder/'.owned-state-edit.json').write_text(json.dumps({'schema':1,'purpose':'save-replay-24-owned-edit'}))
 shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 source=project/'pascal-topology-components/C3TopologyComponents.pas';original=source.read_bytes()
 before=b'(Distance>MaxRadius)';after=b'(Distance>=MaxRadius)';assert original.count(before)==1;source.write_bytes(original.replace(before,after))
 with(holder/'edit-build.log').open('w',encoding='utf-8')as log:
  result=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes','--nasm',str((D/'recovered/tools/nasm.exe').resolve())],stdout=log,stderr=subprocess.STDOUT)
 assert result.returncode==0,'Edited EXE failed; see owned edit-build.log'
 baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes();assert len(baseline)==len(edited)
 proof=json.loads((EXP/'proof.json').read_bytes());row=proof['functions'][0];raw=bytes.fromhex(row['native']);native=load_pe(baseline)
 import capstone
 ins=list(capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(raw,row['va']));q=[i for i in ins if i.mnemonic=='jge'][-1]
 assert bytes(q.bytes[:2])==b'\x0f\x8d'
 address=q.address+1;offset=native.get_offset_from_rva(address-native.OPTIONAL_HEADER.ImageBase)
 assert baseline[offset]==0x8d and edited[offset]==0x8f
 differences=[{'file_offset':offset,'native_va':address,'before':141,'after':143}]
 diffs=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b];assert diffs==[offset],diffs
 fixture=project/'pascal-topology-components/TopologyComponentsChecks.dpr';text=fixture.read_bytes();needle=b'ExpectedRadiusInclusive=True';assert text.count(needle)==1;fixture.write_bytes(text.replace(needle,b'ExpectedRadiusInclusive=False'))
 m=json.loads((project/'project.json').read_bytes());cfg=copy.deepcopy(next(x for x in m['pascal_layers']if x.get('module')=='save-replay-24-components'))
 cfg.update(source_directory='src',entry_point='TopologyComponentsChecks.dpr',output_image='TopologyComponentsChecks.exe',unit_directories=[])
 for key in ['compiler','library_directory']:cfg[key]=str(project/cfg[key])
 for key in ['libraries','compiler_support']:
  for item in cfg.get(key,[]):item['path']=str(project/item['path'])
 with tempfile.TemporaryDirectory(prefix='c3-topology-edit-')as folder:
  root=Path(folder);dest=root/'src';dest.mkdir()
  for f in list((project/'pascal-topology-components').iterdir())+[project/'pascal-topology-storage/C3TopologyStorage.pas']:
   if f.suffix in ['.pas','.inc','.dpr']:shutil.copy2(f,dest/f.name)
  compile_pascal(root,cfg);test=subprocess.run([str(root/'src/build/TopologyComponentsChecks.exe')],capture_output=True,text=True,timeout=45)
 assert test.returncode==0,test.stdout+test.stderr
 line=next(x for x in test.stdout.splitlines()if x.startswith('checks '));checks=int(line.split()[1]);models=int(line.split()[3]);assert(checks,models)==(47649,11213)
 report={'status':'passed','source':'pascal-topology-components/C3TopologyComponents.pas','original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),'edit':{'policy':'Stop after reaching MaxRadius, rather than after exceeding it. The mandatory first propagation pass for MaxRadius0 is retained.','before':'>','after':'>='},'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),'whole_exe_size':len(edited),'differences':differences,'all_other_exe_bytes_unchanged':True,'fixture_checks':checks,'model_calls':models,'runtime_tested':False,'scope':'Owned source/project copy and complete EXE. Revised CPU fixtures check the changed radius cutoff against independent shortest distances, with geometry/allocation models. No game or natural save/replay execution.'}
 (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report,indent=2))
if __name__=='__main__':main()
