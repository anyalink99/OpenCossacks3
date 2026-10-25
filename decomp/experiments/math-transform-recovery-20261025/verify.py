"""Fresh complete source proofs and owned numerical tests, without the game."""
import argparse,json,shutil,subprocess,sys,tempfile
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal,write_json
from build import prove,FUNCTIONS,PROVENANCE
from fixture_support import source_for_fixture

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--unfrozen',action='store_true');a=ap.parse_args();project=ROOT/'recovered';(ROOT/'.local').mkdir(exist_ok=True)
 if not a.unfrozen:
  hashes=json.loads((OUT/'archive-sha256.json').read_bytes())
  for name,expected in hashes.items():
   if p.sha((OUT/name).read_bytes())!=expected:raise ValueError('Archived evidence changed: '+name)
 subprocess.run([sys.executable,'-m','unittest','discover','-s',str(ROOT/'toolchain/c3'),'-p','test_recovery_record_copy.py'],check=True)
 layer=json.loads((OUT/'layer.json').read_bytes())
 for source in layer['sources']:
  if p.sha((project/source['path']).read_bytes())!=source['sha256']:raise ValueError('Development source changed: '+source['path'])
 frozen=json.loads((OUT/'pass03/report.json').read_bytes())
 with tempfile.TemporaryDirectory(prefix='transform-math-',dir=ROOT/'.local')as temporary:
  scratch=Path(temporary);d=scratch/'compiled';d.mkdir()
  for name in ('TransformMath.pas','Pilot.dpr'):shutil.copyfile(project/'pascal-math-transform'/name,d/name)
  _,_,manifest,_=p.inputs();compile_pascal(scratch,p.settings_for(manifest,'compiled'));fresh=prove(d,write=False)
  for key in ('binary_sha256','index_sha256'):
   if fresh['pins'][key]!=frozen['pins'][key]:raise ValueError('Proof input changed: '+key)
  if len(fresh['functions'])!=len(FUNCTIONS):raise ValueError('Function count changed')
  for expected,actual in zip(frozen['functions'],fresh['functions']):
   for key in ('name','va','size','baseline_sha256','compiled_size','compiled_sha256','instruction_sizes','status'):
    if actual.get(key)!=expected.get(key):raise ValueError(('Proof changed',key,actual))
   if actual['status']!='address_resolved_exact':raise ValueError(actual)
  fixture=scratch/'fixture';fixture.mkdir()
  text=(project/'pascal-math-transform/TransformMath.pas').read_text(encoding='utf-8')
  (fixture/'TransformMath.pas').write_text(source_for_fixture(text,PROVENANCE),encoding='utf-8');shutil.copyfile(OUT/'TransformTests.dpr',fixture/'Pilot.dpr')
  settings=p.settings_for(manifest,'fixture');settings['output_image']='Pilot.exe';compile_pascal(scratch,settings)
  result=subprocess.run([str(fixture/'build/Pilot.exe')],capture_output=True,text=True,timeout=20)
  if result.returncode:raise ValueError(result.stdout+result.stderr)
  fixtures=json.loads(result.stdout)
  if fixtures['status']!='passed' or fixtures['checks']<5000:raise ValueError(fixtures)
 report={'status':'passed','functions':len(FUNCTIONS),'new_indexed_bytes':1706,'baseline_binary_sha256':fresh['pins']['binary_sha256'],'fixture':fixtures,'runtime_tested':False,'boundaries':'Owned helper fixtures only; native helper behavior is not tested. Perspective decomposition path is excluded due to preserved uninitialized local.'}
 write_json(ROOT/'.local/math-transform-verification.json',report);print(json.dumps(report,indent=2));return report
if __name__=='__main__':main()
