"""Recompile all accepted math bodies and execute owned numerical fixtures."""
import json,shutil,subprocess,sys,tempfile
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal,write_json
from build import prove,FUNCTIONS

def main():
 (ROOT/'.local').mkdir(exist_ok=True)
 hashes=json.loads((OUT/'archive-sha256.json').read_text())
 for name,expected in hashes.items():
  if p.sha((OUT/name).read_bytes())!=expected:raise ValueError('Math evidence changed: '+name)
 layer=json.loads((OUT/'layer.json').read_text());project=ROOT/'recovered'
 for source in layer['sources']:
  if p.sha((project/source['path']).read_bytes())!=source['sha256']:raise ValueError('Math source changed')
 frozen=json.loads((OUT/'pass01/report.json').read_text())
 with tempfile.TemporaryDirectory(prefix='coverage-math-proof-',dir=ROOT/'.local')as temporary:
  scratch=Path(temporary);directory=scratch/'compiled';directory.mkdir()
  for name in ('CoverageMath.pas','Pilot.dpr'):shutil.copyfile(project/'pascal-coverage-math'/name,directory/name)
  _,_,manifest,_=p.inputs();settings=p.settings_for(manifest,'compiled');compile_pascal(scratch,settings)
  fresh=prove(directory)
  for expected,actual in zip(frozen['functions'],fresh['functions']):
   for key in ('name','va','size','baseline_sha256','compiled_size','compiled_sha256','status'):
    if actual.get(key)!=expected.get(key):raise ValueError(('Math proof changed',key,actual))
   if not actual['status'].endswith('_exact'):raise ValueError(actual)
  if len(fresh['functions'])!=len(FUNCTIONS):raise ValueError('Math proof function count changed')
  fixture=scratch/'fixture';fixture.mkdir()
  text=(project/'pascal-coverage-math/CoverageMath.pas').read_text()
  placeholder='procedure NativeSinCos(Angle:Single;var S,C:Single);begin end;'
  if text.count(placeholder)!=1:raise ValueError('Math fixture boundary changed')
  (fixture/'CoverageMath.pas').write_text(text.replace(placeholder,'procedure NativeSinCos(Angle:Single;var S,C:Single);begin S:=Sin(Angle);C:=Cos(Angle);end;'))
  shutil.copyfile(OUT/'MathTests.dpr',fixture/'Pilot.dpr')
  settings=p.settings_for(manifest,'fixture');settings['output_image']='Pilot.exe';compile_pascal(scratch,settings)
  run=subprocess.run([str(fixture/'build/Pilot.exe')],capture_output=True,text=True,timeout=15)
  if run.returncode:raise ValueError(run.stdout+run.stderr)
  result=json.loads(run.stdout)
  if result['status']!='passed' or result['checks']<600:raise ValueError(result)
 report={'status':'passed','functions':len(FUNCTIONS),'indexed_bytes':sum(r['size']for r in fresh['functions']),
         'baseline_binary_sha256':fresh['pins']['binary_sha256'],'fixture':result,
         'fixture_boundary':'NativeSinCos replaced only in owned fixture by real System.Sin/Cos; native game not launched',
         'runtime_tested':False}
 write_json(ROOT/'.local/coverage-math-verification.json',report);print(json.dumps(report,indent=2));return report
if __name__=='__main__':main()
