"""Fresh complete source proofs and behavior fixtures; never rewrites archives."""
import json,shutil,sys,tempfile
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import bounded_body,code_symbols
from address_link import prove_body
from library_batch import map_entries
import build as b
import fixtures
def main():
 archive=p.read(OUT/'archive.json')
 for name,expected in archive['artifacts'].items():assert p.sha((OUT/name).read_bytes())==expected,name
 layer=p.read(OUT/'layer.json');native,index,manifest,pins=p.inputs()
 for key in ['binary_sha256','index_sha256','checker_sha256','bounds_checker_sha256']:
  assert archive['pins'][key]==pins[key],key
 source=ROOT/'recovered'
 for item in layer['sources']:assert p.sha((source/item['path']).read_bytes())==item['sha256']
 local=ROOT/'.local';local.mkdir(exist_ok=True)
 with tempfile.TemporaryDirectory(prefix='coverage-data-verify-',dir=local)as folder:
  root=Path(folder);fresh=root/'fresh';fresh.mkdir()
  for name in ['StorageList.pas','Pilot.dpr']:shutil.copyfile(source/layer['source_directory']/name,fresh/name)
  pe=compile_pascal(root,p.settings_for(manifest,'fresh'));maps=(fresh/'build/Pilot.map').read_text()
  symbols={s['name']:s for s in code_symbols(maps,pe,'StorageList',allow_methods=True).values()}
  bindings={symbols[n]['va']:va for n,va in {**b.CONTRACTS,**{'TStorageList.IndexOf':0x89DF38}}.items()}
  external={n.casefold():va for n,va in b.EXTERNAL.items()}
  for item in map_entries(maps,pe):
   if item['symbol'].casefold()in external:bindings[item['address']]=external[item['symbol'].casefold()]
  for row in layer['functions']:
   symbol=symbols[row['name']];chunks=index['ranges'][str(row['va'])]['chunks'];assert chunks==[{'start':row['va'],'end':row['va']+row['size']}]
   code,_=bounded_body(pe,symbol['va'],symbol['upper_bound'],profile='recovery')
   original=p.image_bytes(native,row['va'],row['size']);patches=prove_body(code,symbol['va'],pe,original,row['va'],native,bindings)
   proof=row['link_proof'];assert p.sha(code)==proof['compiled_sha256'] and p.sha(original)==proof['native_sha256'] and patches==proof['patches'],row['name']
  fixture=fixtures.run(root/'fixture')
  old=p.read(OUT/'fixture-report.json');assert fixture['result']==old['result']
 result={'status':'passed','fresh_complete_source_bodies':len(layer['functions']),'indexed_bytes':sum(r['size']for r in layer['functions']),'fixtures':fixture['result'],'runtime_tested':False}
 p.write_json(local/'coverage-data-verification.json',result);print(json.dumps(result))
if __name__=='__main__':main()
