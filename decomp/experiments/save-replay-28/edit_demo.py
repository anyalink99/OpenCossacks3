"""Owned visibility-adjustment edit -> full EXE -> revised CPU behavior."""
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
 (holder/'.owned-state-edit.json').write_text(json.dumps({'schema':1,'purpose':'save-replay-28-owned-edit'}))
 shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 source=project/'pascal-topology-geometry/C3TopologyGeometry.pas';original=source.read_bytes()
 before=b'QuerySegment(AMode,A,B,False,NearPoint,FarPoint)';after=b'QuerySegment(AMode,A,B,True,NearPoint,FarPoint)';assert original.count(before)==1;source.write_bytes(original.replace(before,after))
 with(holder/'edit-build.log').open('w',encoding='utf-8')as log:
  result=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes','--nasm',str((D/'recovered/tools/nasm.exe').resolve())],stdout=log,stderr=subprocess.STDOUT)
 assert result.returncode==0,'Edited EXE failed; see owned edit-build.log'
 baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes();assert len(baseline)==len(edited)
 proof=json.loads((EXP/'proof.json').read_bytes());row=next(x for x in proof['functions']if x['va']==0x7db414);raw=bytes.fromhex(row['native']);native=load_pe(baseline)
 import capstone
 ins=list(capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(raw,row['va']));q=[i for i in ins if i.mnemonic=='push'and i.op_str=='0'][-1]
 assert bytes(q.bytes)==b'\x6a\x00'
 address=q.address+1;offset=native.get_offset_from_rva(address-native.OPTIONAL_HEADER.ImageBase)
 assert baseline[offset]==0 and edited[offset]==1
 differences=[{'file_offset':offset,'native_va':address,'before':0,'after':1}]
 diffs=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b];assert diffs==[offset],diffs
 fixture=project/'pascal-topology-geometry/TopologyGeometryChecks.dpr';text=fixture.read_bytes();needle=b'ExpectedVisibilityAdjust=False';assert text.count(needle)==1;fixture.write_bytes(text.replace(needle,b'ExpectedVisibilityAdjust=True'))
 m=json.loads((project/'project.json').read_bytes());cfg=copy.deepcopy(next(x for x in m['pascal_layers']if x.get('module')=='save-replay-28-geometry'))
 cfg.update(source_directory='src',entry_point='TopologyGeometryChecks.dpr',output_image='TopologyGeometryChecks.exe',unit_directories=[])
 for key in ['compiler','library_directory']:cfg[key]=str(project/cfg[key])
 for key in ['libraries','compiler_support']:
  for item in cfg.get(key,[]):item['path']=str(project/item['path'])
 with tempfile.TemporaryDirectory(prefix='c3-topology-edit-')as folder:
  root=Path(folder);dest=root/'src';dest.mkdir()
  for f in list((project/'pascal-topology-geometry').iterdir())+[project/'pascal-topology-storage/C3TopologyStorage.pas',project/'pascal-topology-paths/C3TopologyPaths.pas',project/'pascal-topology-search/C3TopologySearch.pas']:
   if f.suffix in ['.pas','.inc','.dpr']:shutil.copy2(f,dest/f.name)
  compile_pascal(root,cfg);test=subprocess.run([str(root/'src/build/TopologyGeometryChecks.exe')],capture_output=True,text=True,timeout=45)
 assert test.returncode==0,test.stdout+test.stderr
 line=next(x for x in test.stdout.splitlines()if x.startswith('checks '));checks=int(line.split()[1]);models=int(line.split()[3]);assert(checks,models)==(5564,1058)
 report={'status':'passed','source':'pascal-topology-geometry/C3TopologyGeometry.pas','original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),'edit':{'policy':'Request native endpoint adjustment from the visibility wrapper while preserving coordinates, output mapping and all other routines.','before':False,'after':True},'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),'whole_exe_size':len(edited),'differences':differences,'all_other_exe_bytes_unchanged':True,'fixture_checks':checks,'model_calls':models,'runtime_tested':False,'scope':'Owned source/project copy and complete EXE. Revised CPU fixtures require the actual changed adjustment flag while retaining graph, component, stream, resolver and cleanup expectations. Native geometry/file/object protocols remain explicit models; no natural gameplay or save/replay execution.'}
 (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report,indent=2))
if __name__=='__main__':main()
