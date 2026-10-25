"""Frozen and fresh complete object-transform proofs, plus owned CPU fixtures."""
import json,shutil,subprocess,sys,time
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[2]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from build import prove
def fixtures(workspace):
 directory=workspace/'fixtures';directory.mkdir(parents=True)
 for name in ('SceneObjects.pas','Fixtures.dpr'):shutil.copyfile(OUT/name,directory/name)
 _,_,manifest,_=p.inputs();settings=p.settings_for(manifest,'fixtures');settings.update(entry_point='Fixtures.dpr',output_image='Fixtures.exe');compile_pascal(workspace,settings)
 result=subprocess.run([str(directory/'build/Fixtures.exe')],capture_output=True,text=True,timeout=10,check=True);assert 'fixture checks: 9' in result.stdout,result.stdout
 (directory/'fixture-output.txt').write_text(result.stdout);return result.stdout.strip()
def main():
 archive=p.read(OUT/'archive.json');repository=ROOT.parent
 for relative,digest in archive['sha256'].items():
  path=OUT/relative;assert p.sha(path.read_bytes())==digest,relative
  blob=subprocess.check_output(['git','show','HEAD:'+path.relative_to(repository).as_posix()],cwd=repository);assert p.sha(blob)==digest,'Git blob: '+relative
 frozen=p.read(OUT/'pass03/report.json');_,_,_,pins=p.inputs()
 assert all(frozen['pins'][k]==pins[k]for k in ('binary_sha256','index_sha256'))
 assert p.sha((OUT/'SceneObjects.pas').read_bytes())==frozen['source_sha256']
 replay=json.loads(json.dumps(prove(OUT/'pass03',write=False)))
 assert replay['functions']==frozen['functions']and replay['bindings']==frozen['bindings']
 scratch=ROOT/'.local'/('scene-objects-proof-'+str(time.time_ns()));scratch.mkdir(parents=True)
 subprocess.run([sys.executable,str(OUT/'build.py'),'--round','fresh','--workspace',str(scratch)],check=True)
 fresh=p.read(scratch/'fresh/report.json')
 for key in ('functions','bindings','source_sha256'):assert fresh[key]==frozen[key],key
 message=fixtures(scratch)
 assert len(frozen['functions'])==4 and sum(r['indexed_bytes']for r in frozen['functions'])==298
 print('PASS: 4 new scene object bodies / 298 indexed bytes;',message)
if __name__=='__main__':main()
