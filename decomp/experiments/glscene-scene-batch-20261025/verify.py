"""Recompile every candidate, preserve refusals, and run owned CPU fixtures."""
import argparse,json,re,shutil,subprocess,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal,write_json
from recovery_reference import original_source
from build import prove,SELECTION

def fixture(scratch,group,manifest,archive=False):
 label=group['label'];d=scratch/('fixture-'+label);d.mkdir()
 for item in group['inputs']:
  shutil.copyfile(ROOT/'recovered'/group['source_directory']/item['file'],d/item['file'])
 source=(EXP/'SceneListTests.dpr').read_text()
 if group['revision']=='091':
  source=source.replace('VectorGeometry','Geometry').replace('TByteList','TIntegerList').replace('parent.MatrixAsAddress^[3][1]','m[3][1]')
 else:source=source.replace('{$APPTYPE CONSOLE}','{$APPTYPE CONSOLE} {$DEFINE MODERN_SCENE}')
 (d/'Pilot.dpr').write_text(source)
 settings=p.settings_for(manifest,d.name);settings.update(entry_point='Pilot.dpr',output_image='Pilot.exe');compile_pascal(scratch,settings)
 result=subprocess.run([str(d/'build/Pilot.exe')],capture_output=True,text=True,timeout=30)
 if result.returncode:raise ValueError(result.stdout+result.stderr)
 record=json.loads(result.stdout);assert record['status']=='passed'
 if archive:
  dest=EXP/'fixtures'/label
  if dest.exists():raise ValueError('Preserve existing fixture evidence')
  dest.parent.mkdir(exist_ok=True);shutil.copytree(d,dest)
  write_json(dest/'result.json',record)
 return {'revision':label,**record}

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--unfrozen',action='store_true');ap.add_argument('--fixtures-only',action='store_true');ap.add_argument('--archive-fixtures',action='store_true');a=ap.parse_args();(ROOT/'.local').mkdir(exist_ok=True)
 if not a.unfrozen:
  for name,expected in json.loads((EXP/'archive-sha256.json').read_bytes()).items():
   if p.sha((EXP/name).read_bytes())!=expected:raise ValueError('Evidence changed: '+name)
 fixtures=[];proved=[];rejected=[]
 _,_,manifest,pins=p.inputs()
 if not a.unfrozen:
  evidence=json.loads((EXP/'native-evidence.json').read_bytes())
  for key,value in evidence['pins'].items():
   if key!='manifest_sha256'and pins.get(key)!=value:raise ValueError('Native/checker pin changed: '+key)
  if p.sha((ROOT/'reference/delphi_metadata.json').read_bytes())!=evidence['native_metadata_sha256']:raise ValueError('Native class metadata changed')
 with tempfile.TemporaryDirectory(prefix='glscene-scene-batch-',dir=ROOT/'.local')as temp:
  scratch=Path(temp)
  for group in SELECTION['groups']:
   label=group['label'];src=ROOT/'recovered'/group['source_directory']
   for item in group['inputs']:
    origins=json.loads((EXP/'source-origins.json').read_bytes())[label]
    original=original_source(src/item['file'],origins[item['file']]);adapted=original
    if Path(item['file']).suffix.lower()=='.pas':
     adapted=re.sub(rb'(?im)^(\s*unit\s+\w+\s*;)',rb'\1 {$C-} { Uninstalled carrier assertions disabled for path-independent metadata. }',original,count=1)
     adapted=re.sub(rb'(?i)(\{\$(?:i|include)\s+)\.\.[/\\]GLScene\.inc',rb'\1GLScene.inc',adapted)
    if item.get('native_adaptation'):
     if label!='svn-2003-12-31-GLScene'or item['file']!='GLTexture.pas':raise ValueError('Unexpected native adaptation')
     adapted,n=re.subn(rb'(function TGLTexture.GetMappingTCoordinates[^\r\n]*[\s\S]*?CreateInitialized\(Self, )XHmgVector',rb'\1YHmgVector',adapted,count=1)
     if n!=1:raise ValueError('Native T-coordinate adaptation changed')
    if adapted!=(src/item['file']).read_bytes():raise ValueError('Unreviewed source adaptation '+item['file'])
    if p.sha(original)!=item['original_sha256']or p.sha(adapted)!=item['adapted_sha256']:raise ValueError('Source pin changed')
   if not a.fixtures_only:
    d=scratch/label;d.mkdir()
    for item in group['inputs']:shutil.copyfile(src/item['file'],d/item['file'])
    settings=p.settings_for(manifest,label);settings.update(entry_point='GeometryCatalogProbe.dpr',output_image='GeometryCatalogProbe.dll');compile_pascal(scratch,settings)
    frozen=json.loads((EXP/'pass08'/label/'report.json').read_bytes())['functions'];fresh=[]
    for unit in group['units']:fresh.extend(prove(d,{**group,'unit':unit,'roots':[r for r in group['roots']if r['unit']==unit]},write=False)['functions'])
    if len(fresh)!=len(frozen):raise ValueError('Candidate count changed')
    for expected,actual in zip(frozen,fresh):
     for key in ('name','va','size','baseline_sha256','compiled_va','compiled_size','compiled_sha256','instruction_sizes','patches','status','reason','detail','boundaries'):
      if actual.get(key)!=expected.get(key):raise ValueError(('Proof changed',key,actual['name']))
     (proved if actual['status'].endswith('_exact')else rejected).append(actual)
    layer=json.loads((EXP/('layer-'+label+'.json')).read_bytes())
    if {r['va']for r in layer['functions']}!={r['va']for r in fresh if r['status'].endswith('_exact')}:raise ValueError('Installation whitelist differs')
    for item in layer['sources']:
     if p.sha((ROOT/'recovered'/item['path']).read_bytes())!=item['sha256']:raise ValueError('Installed source pin differs')
   if label in ('svn-2003-12-31-GLScene','091-GLScene'):fixtures.append(fixture(scratch,group,manifest,a.archive_fixtures))
 report={'status':'passed','functions':len(proved),'new_indexed_bytes':sum(r['size']for r in proved),'proof_rejections':len(rejected),'survey_candidates':SELECTION['survey_count'],'fixture_checks':sum(r['checks']for r in fixtures),'fixtures':fixtures,'runtime_tested':False,'claim':'CPU fixtures use owned historical objects and historical helper implementations. They do not execute engine helpers, a GL context, a frame or renderer.'}
 if not a.fixtures_only:
  frozen=json.loads((EXP/'pass08/report.json').read_bytes());assert report['functions']==frozen['accepted_count']and report['new_indexed_bytes']==frozen['accepted_bytes']
 write_json(ROOT/'.local/glscene-scene-batch-verification.json',report);print(json.dumps(report,indent=2));return report
if __name__=='__main__':main()
