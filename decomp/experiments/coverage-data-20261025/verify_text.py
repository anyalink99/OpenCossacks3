import json,shutil,tempfile
from pathlib import Path
from text_support import OUT,ROOT,p,prove,fixture
def main():
 archive=p.read(OUT/'archive-text.json')
 for name,expected in archive['artifacts'].items():assert p.sha((OUT/name).read_bytes())==expected,name
 for key in ['binary_sha256','index_sha256','checker_sha256','bounds_checker_sha256']:
  assert archive['pins'][key]==p.inputs()[3][key],key
 layer=p.read(OUT/'layer-text.json')
 for row in layer['sources']:assert p.sha((ROOT/'recovered'/row['path']).read_bytes())==row['sha256']
 local=ROOT/'.local';local.mkdir(exist_ok=True)
 with tempfile.TemporaryDirectory(prefix='coverage-text-verify-',dir=local)as folder:
  directory=Path(folder);fresh=directory/'fresh';fresh.mkdir()
  for name in ['WideText.pas','Pilot.dpr']:shutil.copyfile(ROOT/'recovered'/layer['source_directory']/name,fresh/name)
  assert prove(fresh)==layer['functions']
  result=fixture(directory/'fixture');assert result==p.read(OUT/'text-fixture-report.json')
 report={'status':'passed','fresh_complete_source_bodies':2,'indexed_bytes':130,'fixtures':result,'runtime_tested':False}
 p.write_json(local/'coverage-text-verification.json',report);print(json.dumps(report))
if __name__=='__main__':main()
