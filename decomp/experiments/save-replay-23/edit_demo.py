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
 (holder/'.owned-state-edit.json').write_text(json.dumps({'schema':1,'purpose':'save-replay-23-owned-edit'}))
 shutil.copytree(D/'recovered',project,ignore=shutil.ignore_patterns('build','__pycache__'))
 source=project/'pascal-topology-search/C3TopologySearch.pas';original=source.read_bytes()
 before=b'Field024:=-1;Field028:=-1;Visited:=False;';after=b'Field024:=-2;Field028:=-1;Visited:=False;';assert original.count(before)==1;source.write_bytes(original.replace(before,after))
 with(holder/'edit-build.log').open('w',encoding='utf-8')as log:
  result=subprocess.run([sys.executable,str(D/'decomp.py'),'mixed','build','--project',str(project),'--allow-changes','--nasm',str((D/'recovered/tools/nasm.exe').resolve())],stdout=log,stderr=subprocess.STDOUT)
 assert result.returncode==0,'Edited EXE failed; see owned edit-build.log'
 baseline=(D/'game/cossacks.exe').read_bytes();edited=(project/'build/cossacks.exe').read_bytes();assert len(baseline)==len(edited)
 proof=json.loads((EXP/'proof.json').read_bytes());row=next(x for x in proof['functions']if x['map_symbol']=='C3TopologySearch.TSearchTopology.HopSearch');raw=bytes.fromhex(row['native']);native=load_pe(baseline)
 import capstone
 ins=list(capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(raw,row['va']));candidates=[q for q in ins if q.mnemonic=='mov'and q.op_str.endswith(', 0xbf800000')and q.op_str.startswith('dword ptr [')];assert len(candidates)==1
 differences=[]
 for instruction in candidates:
  assert instruction.bytes[-4:]==b'\x00\x00\x80\xbf'
  for i,before_byte,after_byte in [(2,128,0),(3,191,192)]:
   address=instruction.address+instruction.size-4+i;offset=native.get_offset_from_rva(address-native.OPTIONAL_HEADER.ImageBase)
   assert baseline[offset]==before_byte and edited[offset]==after_byte;differences.append({'file_offset':offset,'native_va':address,'before':before_byte,'after':after_byte})

 diffs=[i for i,(a,b)in enumerate(zip(baseline,edited))if a!=b];assert diffs==sorted(x['file_offset']for x in differences),diffs

 fixture=project/'pascal-topology-search/TopologySearchChecks.dpr';text=fixture.read_bytes();needle=b'ExpectedUnreachable=-1';assert text.count(needle)==1;fixture.write_bytes(text.replace(needle,b'ExpectedUnreachable=-2'))
 m=json.loads((project/'project.json').read_bytes());cfg=copy.deepcopy(next(x for x in m['pascal_layers']if x.get('module')=='save-replay-23-search'))
 cfg.update(source_directory='src',entry_point='TopologySearchChecks.dpr',output_image='TopologySearchChecks.exe',unit_directories=[])
 for key in ['compiler','library_directory']:cfg[key]=str(project/cfg[key])
 for key in ['libraries','compiler_support']:
  for item in cfg.get(key,[]):item['path']=str(project/item['path'])
 with tempfile.TemporaryDirectory(prefix='c3-schema-edit-')as folder:
  root=Path(folder)
  dest=root/'src';dest.mkdir()
  for f in list((project/'pascal-topology-search').iterdir())+[project/'pascal-topology-storage/C3TopologyStorage.pas',project/'pascal-topology-paths/C3TopologyPaths.pas']:
   if f.suffix in ['.pas','.inc','.dpr']:shutil.copy2(f,dest/f.name)
  compile_pascal(root,cfg);test=subprocess.run([str(root/'src/build/TopologySearchChecks.exe')],capture_output=True,text=True,timeout=45)
 assert test.returncode==0,test.stdout+test.stderr
 line=next(x for x in test.stdout.splitlines()if x.startswith('checks '));checks=int(line.split()[1]);models=int(line.split()[3]);assert checks==13319 and models==680
 report={'status':'passed','source':'pascal-topology-search/C3TopologySearch.pas','original_source_sha256':p.sha(original),'edited_source_sha256':p.sha(source.read_bytes()),'edit':{'policy':'Unreached hop-search distance becomes-2 instead of-1; negative-distance tests, reached costs and routes retain behavior','before_marker':-1,'after_marker':-2},'reference_sha256':p.sha(baseline),'edited_exe_sha256':p.sha(edited),'whole_exe_size':len(edited),'differences':differences,'all_other_exe_bytes_unchanged':True,'fixture_checks':checks,'model_calls':models,'runtime_tested':False,'scope':'Owned source/project copy and complete EXE. Revised CPU fixtures verify the negative unreached sentinel-2, independent weighted/unit-distance oracles, directed routes, tied predecessors, all center-gradient directions and portal insertion. Scalar bounds/rounding remain explicit models. No game EXE or natural save/replay execution.'}
 (EXP/'edit-demo.json').write_bytes((json.dumps(report,indent=2)+'\n').encode());print(json.dumps(report,indent=2))
if __name__=='__main__':main()
