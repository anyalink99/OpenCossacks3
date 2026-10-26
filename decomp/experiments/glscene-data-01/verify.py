"""Replay exactly batch 01 from a fresh source tree; no game or stored DLL."""
import argparse,copy,json,shutil,subprocess,sys,tempfile,unittest
from pathlib import Path
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[1]
sys.path.insert(0,str(EXP));import build
p=build.p
from fixed_image import compile_pascal,write_json

def fixtures(project,group,manifest):
 directory=project/'fixtures'/group['label'];directory.mkdir(parents=True)
 text=(EXP/'DataTests.dpr').read_text()
 if group['label']=='svn-2003-12-31-GLScene':text=text.replace('{$APPTYPE CONSOLE}','{$APPTYPE CONSOLE} {$DEFINE NATIVE_VIEWS}')
 if group['label'].startswith('091-'):
  text=text.replace('{$APPTYPE CONSOLE}','{$APPTYPE CONSOLE} {$DEFINE LEGACY}')
  text=text.replace('{$IFDEF LEGACY}Geometry,{$ELSE}VectorGeometry,{$ENDIF}','Geometry,')
 (directory/'Pilot.dpr').write_bytes(text.encode())
 settings=p.settings_for(manifest,str(directory.relative_to(project)))
 settings.update(output_image='Pilot.exe',unit_directories=group.get('unit_directories',[group['canonical_directory']]))
 compile_pascal(project,settings)
 result=subprocess.run([str(directory/'build/Pilot.exe')],capture_output=True,text=True,timeout=30)
 if result.returncode:raise ValueError('Owned fixture failed: '+result.stdout+result.stderr)
 record=json.loads(result.stdout)
 if record['status']!='passed'or record['checks']<5000:raise ValueError(record)
 return {'group':group['label'],**record}

def ownership_tests(project,group,manifest):
 directory=project/group['source_directory'];pe=p.load_pe((directory/'build/GeometryCatalogProbe.dll').read_bytes())
 text=(directory/'build/GeometryCatalogProbe.map').read_text();keys=build.previous.keyed_entries(text,pe)
 native,_,_,_=p.inputs();metadata=json.loads((ROOT/'reference/delphi_metadata.json').read_bytes())
 root=next(r for r in group['roots']if r['symbol']=='VectorLists.TIntegerList.Create')
 at=keys[(1,root['symbol'],0)];source=(project/root['source_path']).read_text(encoding='latin-1')
 class Cases(unittest.TestCase):
  def test_named_class_slot(self):
   record=build.ownership(root,pe,at,source,native,metadata)
   self.assertEqual(record['kind'],'named_native_vmt_slot');self.assertEqual(record['class'],'TIntegerList');self.assertEqual(record['offset'],12)
  def test_wrong_native_entry_rejected(self):
   changed=copy.deepcopy(metadata)
   for c in changed['classes']:
    if c['name']=='TIntegerList':
     for row in c['virtual_methods']:
      if row['address']==root['va']:row['address']+=1
   self.assertIsNone(build.ownership(root,pe,at,source,native,changed))
  def test_wrong_instance_size_rejected(self):
   changed=copy.deepcopy(metadata)
   next(c for c in changed['classes']if c['name']=='TIntegerList')['size']+=4
   self.assertIsNone(build.ownership(root,pe,at,source,native,changed))
  def test_equal_code_without_class_attribution_rejected(self):
   changed=copy.deepcopy(root);changed['symbol']='VectorLists.TUnprovedClass.Create';changed['ownership']=[]
   self.assertIsNone(build.ownership(changed,pe,at,source,native,metadata))
  def test_compiler_search_path_cannot_escape_project(self):
   settings=p.settings_for(manifest,group['source_directory']);settings.update(unit_directories=['../outside-project'])
   with self.assertRaisesRegex(ValueError,'escapes project'):compile_pascal(project,settings)
 suite=unittest.defaultTestLoader.loadTestsFromTestCase(Cases)
 result=unittest.TextTestRunner(verbosity=1).run(suite)
 if not result.wasSuccessful():raise ValueError('Negative ownership tests failed')
 return result.testsRun

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--unfrozen',action='store_true');ap.add_argument('--fixtures-only',action='store_true');a=ap.parse_args()
 if not a.unfrozen:
  for relative,sha in json.loads((EXP/'inputs-sha256.json').read_bytes()).items():
   if p.sha((EXP/relative).read_bytes())!=sha:raise ValueError('Evidence changed: '+relative)
 native,index,manifest,pins=p.inputs();evidence=json.loads((EXP/'native-evidence.json').read_bytes())
 for key,value in evidence['pins'].items():
  if key!='manifest_sha256'and pins.get(key)!=value:raise ValueError('Proof input pin changed: '+key)
 if p.sha((ROOT/'reference/delphi_metadata.json').read_bytes())!=evidence['native_metadata_sha256']:raise ValueError('Native metadata changed')
 for row in evidence['functions']:
  if p.sha(p.image_bytes(native,row['va'],row['size']))!=row['sha256']or index['ranges'][str(row['va'])]['chunks']!=row['chunks']:raise ValueError('Native interval changed')
 fixture_results=[];fresh=[];negative=0;(ROOT/'.local').mkdir(exist_ok=True)
 # DCC32's legacy path buffer cannot handle nested validation/worktree paths
 # plus sparse carrier directories. Use an owned short system-temp project.
 temporary_parent=Path(tempfile.gettempdir()).resolve()
 with tempfile.TemporaryDirectory(prefix='data01-',dir=temporary_parent)as temp:
  project=Path(temp).resolve();project.relative_to(temporary_parent)
  for group in build.SELECTION['groups']:
   build.stage_inputs(project,group)
   if not a.fixtures_only:fresh.extend(build.prove_group(project,group))
   if group['label']in ('091-GLObjects','svn-2003-12-31-GLObjects','1000714-GLScene','svn-2003-12-31-GLScene'):fixture_results.append(fixtures(project,group,manifest))
   if group['label']=='svn-2003-12-31-GLScene'and not a.fixtures_only:negative=ownership_tests(project,group,manifest)
 if not a.fixtures_only:
  fresh=json.loads(json.dumps(fresh));frozen=json.loads((EXP/'proof.json').read_bytes())
  if fresh!=frozen['functions']:raise ValueError('Full proofs/ownership/refusals changed')
  installed=[]
  for group in build.SELECTION['groups']:
   path=EXP/('layer-'+group['label']+'.json')
   if path.is_file():
    layer=json.loads(path.read_bytes());installed.extend(layer['functions'])
    production=next((g for g in manifest['pascal_layers']if g.get('module')==layer['module']),None)
    if production!=layer:raise ValueError('Production layer differs')
    byva={r['va']:r for r in fresh}
    for row in layer['functions']:
     proof=row['link_proof'];actual=byva[row['va']]
     for key in ('compiled_va','compiled_sha256','instruction_sizes','patches'):
      if proof[key]!=actual[key]:raise ValueError('Installed link proof changed: '+key)
  if {r['va']for r in installed}!={r['va']for r in fresh if r['status'].endswith('_exact')}:raise ValueError('Installation whitelist changed')
  if len(fresh)!=50:raise ValueError('Batch scope changed')
 report={'status':'passed','batch':1,'selected':len(fresh),'accepted':sum(r['status'].endswith('_exact')for r in fresh),'accepted_bytes':sum(r['size']for r in fresh if r['status'].endswith('_exact')),'fixture_checks':sum(r['checks']for r in fixture_results),'fixtures':fixture_results,'negative_tests':negative,'runtime_tested':False,'next_batch_requires_user_confirmation':True,'scope':'Owned historical objects, sparse shared source build and CPU fixtures only; no native game objects, renderer, map or installed game touched.'}
 write_json(ROOT/'.local/glscene-data-01-verification.json',report);print(json.dumps(report,indent=2));return report
if __name__=='__main__':main()
