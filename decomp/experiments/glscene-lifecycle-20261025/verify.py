"""Fresh source/MAP/CFG/identity proofs; owned CPU fixtures, never the game."""
import argparse,json,shutil,subprocess,sys,tempfile,unittest
from pathlib import Path
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal,write_json
from build import prove,SELECTION

def compile_callbacks(scratch,manifest):
 d=scratch/'callbacks';d.mkdir()
 for name in ('NativeCallbacks.pas','CallbackProbe.dpr'):shutil.copyfile(EXP/name,d/name)
 settings=p.settings_for(manifest,'callbacks');settings.update(entry_point='CallbackProbe.dpr',output_image='CallbackProbe.dll');compile_pascal(scratch,settings)

def fixture(scratch,manifest,archive=False):
 group=next(g for g in SELECTION['groups']if g['label']=='svn-2003-12-31-GLScene');d=scratch/'fixture';d.mkdir()
 for item in group['inputs']:shutil.copyfile(ROOT/'recovered'/group['source_directory']/item['file'],d/item['file'])
 shutil.copyfile(EXP/'NativeCallbacks.pas',d/'NativeCallbacks.pas');shutil.copyfile(EXP/'LifecycleTests.dpr',d/'Pilot.dpr')
 settings=p.settings_for(manifest,'fixture');settings.update(entry_point='Pilot.dpr',output_image='Pilot.exe');compile_pascal(scratch,settings)
 result=subprocess.run([str(d/'build/Pilot.exe')],capture_output=True,text=True,timeout=30)
 if result.returncode:raise ValueError(result.stdout+result.stderr)
 record=json.loads(result.stdout);assert record['status']=='passed'
 if archive:
  dest=EXP/'fixture-evidence'
  if dest.exists():raise ValueError('Preserve existing fixture evidence')
  shutil.copytree(d,dest);write_json(dest/'result.json',record)
 return record

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--unfrozen',action='store_true');ap.add_argument('--fixtures-only',action='store_true');ap.add_argument('--archive-fixtures',action='store_true');a=ap.parse_args();(ROOT/'.local').mkdir(exist_ok=True)
 if not a.unfrozen:
  for name,expected in json.loads((EXP/'archive-sha256.json').read_bytes()).items():
   if p.sha((EXP/name).read_bytes())!=expected:raise ValueError('Evidence changed: '+name)
 _,index,manifest,pins=p.inputs()
 if not a.unfrozen:
  evidence=json.loads((EXP/'native-evidence.json').read_bytes())
  for key,value in evidence['pins'].items():
   if key!='manifest_sha256'and pins.get(key)!=value:raise ValueError('Native/checker pin changed: '+key)
  if p.sha((ROOT/'reference/delphi_metadata.json').read_bytes())!=evidence['native_metadata_sha256']:raise ValueError('Native metadata changed')
 proved=[]
 with tempfile.TemporaryDirectory(prefix='glscene-lifecycle-',dir=ROOT/'.local')as temp:
  scratch=Path(temp);compile_callbacks(scratch,manifest)
  for group in SELECTION['groups']:
   src=ROOT/'recovered'/group['source_directory']
   for item in group['inputs']:
    if p.sha((src/item['file']).read_bytes())!=item['adapted_sha256']:raise ValueError('Source changed: '+item['file'])
   if a.fixtures_only:continue
   label=group['label'];d=scratch/label;d.mkdir()
   for item in group['inputs']:shutil.copyfile(src/item['file'],d/item['file'])
   settings=p.settings_for(manifest,label);settings.update(entry_point='GeometryCatalogProbe.dpr',output_image='GeometryCatalogProbe.dll');compile_pascal(scratch,settings)
   frozen=json.loads((EXP/'pass06'/label/'report.json').read_bytes())['functions'];fresh=[]
   for unit in group['units']:fresh.extend(prove(d,{**group,'unit':unit,'roots':[r for r in group['roots']if r['unit']==unit]},write=False)['functions'])
   fresh=json.loads(json.dumps(fresh))
   if fresh!=frozen:raise ValueError('Full proof/identity/bounds changed: '+label)
   if any(not r['status'].endswith('_exact')for r in fresh):raise ValueError('Function rejected')
   layer=json.loads((EXP/('layer-'+label+'.json')).read_bytes())
   if {r['va']for r in layer['functions']}!={r['va']for r in fresh}:raise ValueError('Installation whitelist changed')
   byva={r['va']:r for r in fresh}
   for installed in layer['functions']:
    row=byva[installed['va']];proof=installed['link_proof']
    for k in ('compiled_va','compiled_sha256','instruction_sizes','patches'):
     if proof[k]!=row[k]:raise ValueError('Installed link proof changed: '+k)
    if row.get('tail_ownership'):
     handlers=proof.get('compiled_finally_handlers',[])
     identities={x['compiled_target']for x in row['patches']if x['native_target']==0x404d1c}
     if not handlers or set(handlers)!=identities:raise ValueError('Finally replay identity is missing or changed')
   for item in layer['sources']:
    if p.sha((ROOT/'recovered'/item['path']).read_bytes())!=item['sha256']:raise ValueError('Installed source pin changed')
   proved.extend(fresh)
  fixtures=fixture(scratch,manifest,a.archive_fixtures)
 suite=unittest.TestSuite()
 for name in ('test_constructor_bounds','test_boundaries'):suite.addTests(unittest.defaultTestLoader.loadTestsFromName(name))
 result=unittest.TextTestRunner(verbosity=1).run(suite)
 if not result.wasSuccessful():raise ValueError('Negative proof tests failed')
 report={'status':'passed','functions':len(proved),'new_full_bytes':sum(r['size']for r in proved),'new_indexed_bytes':sum(r['indexed_bytes']for r in proved),'outside_index_bytes':sum(r['size']-r['indexed_bytes']for r in proved),'fixture_checks':fixtures['checks'],'constructor_unwinds':fixtures['constructor_unwinds'],'proof_test_methods':result.testsRun,'runtime_tested':False,'claim':'Owned historical classes and borrowed callback ABI views only. Native renderer/OpenGL/context loss and allocation failure inside partial constructors are not tested. Helpers and callbacks used as identities receive no source credit.'}
 if not a.fixtures_only:assert report['functions']==22 and report['new_indexed_bytes']==2083 and report['new_full_bytes']==2126 and report['outside_index_bytes']==43
 write_json(ROOT/'.local/glscene-lifecycle-verification.json',report);print(json.dumps(report,indent=2));return report
if __name__=='__main__':main()
