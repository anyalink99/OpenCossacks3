import copy,json,shutil
from pathlib import Path
from text_support import OUT,ROOT,p,prove,fixture
def main():
 directory=ROOT/'recovered/pascal-coverage-data/text';directory.mkdir(parents=True,exist_ok=True)
 (directory/'.gitattributes').write_text('* -text\n')
 for name in ['WideText.pas','Pilot.dpr']:shutil.copyfile(OUT/'text05'/name,directory/name)
 rows=prove(directory);_,_,manifest,pins=p.inputs();layer=copy.deepcopy(manifest['pascal']);label='pascal-coverage-data/text'
 layer.update(source_directory=label,entry_point='Pilot.dpr',output_image='Pilot.dll',origin='recovered_pascal',module='wide_text',functions=rows,skipped=[],sources=[{'path':label+'/'+n,'sha256':p.sha((directory/n).read_bytes())}for n in ['WideText.pas','Pilot.dpr']],claim='Complete original UTF16 pointer utility bodies; no allocation, VMT, stub or RTL credit.')
 p.write_json(OUT/'layer-text.json',layer)
 archive=OUT/'text-production-proof';archive.mkdir()
 for name in ['Pilot.dll','Pilot.map','compiler.log']:shutil.copyfile(directory/'build'/name,archive/name)
 result=fixture(OUT/'text-fixture');p.write_json(OUT/'text-fixture-report.json',result);print(json.dumps(result))
if __name__=='__main__':main()
