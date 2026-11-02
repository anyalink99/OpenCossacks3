"""Owned constructed-track marker edit -> full EXE -> revised CPU fixture behavior."""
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
 (holder/'.owned-state-edit.json').write_text(json.dumps({'schema':1,'purpose':'save-replay-22-owned-edit'}))
 shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 source=project/'pascal-topology-paths/C3TopologyPaths.pas';original=source.read_bytes()
 before=b'.Marker:=-1;';after=b'.Marker:=-2;';assert original.count(before)==2;source.write_bytes(original.replace(before,after))
 with(holder/'edit-build.log').open('w',encoding='utf-8')as log:
  result=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes','--nasm',str((D/'recovered/tools/nasm.exe').resolve())],stdout=log,stderr=subprocess.STDOUT)
 assert result.returncode==0,'Edited EXE failed; see owned edit-build.log'
 baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes();assert len(baseline)==len(edited)
 proof=json.loads((EXP/'proof.json').read_bytes());row=next(x for x in proof['functions']if x['map_symbol']=='C3TopologyPaths.TPathTopology.BuildTrack');raw=bytes.fromhex(row['native']);native=load_pe(baseline)
 import capstone
 ins=list(capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(raw,row['va']));candidates=[q for q in ins if q.mnemonic=='mov'and q.op_str.endswith(', 0xffffffff')and q.op_str.startswith('dword ptr [')];assert len(candidates)==2
 differences=[]
 for instruction in candidates:
  assert instruction.bytes[-4:]==b'\xff'*4;address=instruction.address+instruction.size-4;offset=native.get_offset_from_rva(address-native.OPTIONAL_HEADER.ImageBase)
  assert baseline[offset]==255 and edited[offset]==254;differences.append({'file_offset':offset,'native_va':address,'before':255,'after':254})
 diffs=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b];assert diffs==sorted(x['file_offset']for x in differences),diffs

 fixture=project/'pascal-topology-paths/TopologyPathsChecks.dpr';text=fixture.read_bytes();needle=b'ExpectedMarker=-1';assert text.count(needle)==1;fixture.write_bytes(text.replace(needle,b'ExpectedMarker=-2'))
 m=json.loads((project/'project.json').read_bytes());cfg=copy.deepcopy(next(x for x in m['pascal_layers']if x.get('module')=='save-replay-22-paths'))
 cfg.update(source_directory='src',entry_point='TopologyPathsChecks.dpr',output_image='TopologyPathsChecks.exe',unit_directories=[])
 for key in ['compiler','library_directory']:cfg[key]=str(project/cfg[key])
 for key in ['libraries','compiler_support']:
  for item in cfg.get(key,[]):item['path']=str(project/item['path'])
 with tempfile.TemporaryDirectory(prefix='c3-schema-edit-')as folder:
  root=Path(folder)
  dest=root/'src';dest.mkdir()
  for f in list((project/'pascal-topology-paths').iterdir())+[project/'pascal-topology-storage/C3TopologyStorage.pas']:
   if f.suffix in ['.pas','.inc','.dpr']:shutil.copy2(f,dest/f.name)
  compile_pascal(root,cfg);test=subprocess.run([str(root/'src/build/TopologyPathsChecks.exe')],capture_output=True,text=True,timeout=45)
 assert test.returncode==0,test.stdout+test.stderr
 line=next(x for x in test.stdout.splitlines()if x.startswith('checks '));checks=int(line.split()[1]);models=int(line.split()[3]);assert checks==12395 and models==2480
 report={'status':'passed','source':'pascal-topology-paths/C3TopologyPaths.pas','original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),'edit':{'policy':'Constructed uncached track marker becomes-2 instead of-1; coordinates, enabled flags and cached record bits remain unchanged','before_marker':-1,'after_marker':-2},'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),'whole_exe_size':len(edited),'differences':differences,'all_other_exe_bytes_unchanged':True,'fixture_checks':checks,'model_calls':models,'runtime_tested':False,'scope':'Owned source/project copy and complete EXE. Revised CPU fixtures verify the raw constructed-point marker-2. Cached records, all eight gradient directions, joined routes, visibility/filtering models and borrowed-layout checks remain active. No game EXE or natural save/replay execution.'}
 (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report,indent=2))
if __name__=='__main__':main()
