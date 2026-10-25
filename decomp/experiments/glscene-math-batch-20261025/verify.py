"""Fresh source/MAP/CFG proofs and owned CPU numerical fixtures, no game."""
import argparse,json,re,shutil,subprocess,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal,write_json
from recovery_reference import original_source
from build import prove,SELECTION

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--unfrozen',action='store_true');a=ap.parse_args();(ROOT/'.local').mkdir(exist_ok=True)
 if not a.unfrozen:
  hashes=json.loads((EXP/'archive-sha256.json').read_bytes())
  for name,expected in hashes.items():
   if p.sha((EXP/name).read_bytes())!=expected:raise ValueError('Batch artifact changed: '+name)
 fixtures=[];proved=[]
 with tempfile.TemporaryDirectory(prefix='glscene-math-batch-',dir=ROOT/'.local')as temp:
  scratch=Path(temp)
  for group in SELECTION['groups']:
   label=group['label'];layer=json.loads((EXP/('layer-'+label+'.json')).read_bytes());src=ROOT/'recovered'/group['source_directory'];d=scratch/label;d.mkdir()
   origins=json.loads((EXP/'source-origins.json').read_bytes())[label]
   original=original_source(src/(group['unit']+'.pas'),origins[group['unit']+'.pas'])
   adapted=re.sub(rb'(?im)^(unit\s+\w+\s*;)',rb'\1 {$C-} { Carrier-only path-independent assertion metadata; selected roots contain no Assert. }',original,count=1)
   if adapted!=(src/(group['unit']+'.pas')).read_bytes():raise ValueError('Unreviewed upstream source adaptation')
   for root in group['roots']:
    loc=root['source_definition'];fragment=b'\n'.join(original.splitlines()[loc['line_start']-1:loc['line_end']-1]).decode('latin-1')
    clean=re.sub(r'(?s)\{.*?\}|\(\*.*?\*\)|//[^\n]*','',fragment)
    if re.search(r'\bAssert\s*\(',clean,re.I):raise ValueError('Selected source routine contains Assert')
   for source in layer['sources']:
    if p.sha((ROOT/'recovered'/source['path']).read_bytes())!=source['sha256']:raise ValueError('Working source changed: '+source['path'])
    shutil.copyfile(ROOT/'recovered'/source['path'],d/Path(source['path']).name)
   _,_,manifest,_=p.inputs();settings=p.settings_for(manifest,label);settings.update(entry_point='GeometryCatalogProbe.dpr',output_image='GeometryCatalogProbe.dll');compile_pascal(scratch,settings)
   frozen=json.loads((EXP/'pass03'/label/'report.json').read_bytes());fresh=prove(d,group,write=False)
   if fresh['pins']['index_sha256']!=frozen['pins']['index_sha256']:raise ValueError('Native ownership index changed')
   if len(fresh['functions'])!=len(frozen['functions']):raise ValueError('Function count changed')
   for expected,actual in zip(frozen['functions'],fresh['functions']):
    for key in ('name','va','size','baseline_sha256','compiled_va','compiled_size','compiled_sha256','instruction_sizes','patches','status'):
     if actual.get(key)!=expected.get(key):raise ValueError(('Batch proof changed',key,actual['name']))
    if not actual['status'].endswith('_exact'):raise ValueError(actual)
   proved.extend(fresh['functions'])
   fd=scratch/('fixture'+label);fd.mkdir()
   for name in (group['unit']+'.pas','VectorTypes.pas','GLScene.inc'):shutil.copyfile(src/name,fd/name)
   shutil.copyfile(EXP/('Math'+label+'Tests.dpr'),fd/'Pilot.dpr')
   settings=p.settings_for(manifest,fd.name);settings['output_image']='Pilot.exe';compile_pascal(scratch,settings)
   result=subprocess.run([str(fd/'build/Pilot.exe')],capture_output=True,text=True,timeout=20)
   if result.returncode:raise ValueError(result.stdout+result.stderr)
   record=json.loads(result.stdout);assert record['status']=='passed';fixtures.append({'revision':label,**record})
 report={'status':'passed','functions':len(proved),'new_indexed_bytes':sum(r['size']for r in proved),'fixture_checks':sum(r['checks']for r in fixtures),'fixtures':fixtures,'runtime_tested':False,'claim':'Historical upstream dependency implementations are numerical fixtures, not proofs of native helper code, legacy SIMD paths or rendered engine behavior.'}
 assert report['functions']==40 and report['new_indexed_bytes']==2923
 write_json(ROOT/'.local/glscene-math-batch-verification.json',report);print(json.dumps(report,indent=2));return report
if __name__=='__main__':main()
