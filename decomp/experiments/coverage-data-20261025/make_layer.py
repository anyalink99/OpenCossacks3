"""Freeze production source/complete proof independently from the proposal round."""
import copy,json,shutil,sys
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import code_symbols,bounded_body
from address_link import prove_body
from library_batch import map_entries
import build as b
def main():
 frozen=OUT/'pass05';old=p.read(frozen/'report.json');assert all(r['status']=='exact'for r in old['functions'])
 native,index,manifest,pins=p.inputs();directory=ROOT/'recovered/pascal-coverage-data';directory.mkdir(exist_ok=True)
 (directory/'.gitattributes').write_text('* -text\n')
 for name in ['StorageList.pas','Pilot.dpr']:shutil.copyfile(frozen/name,directory/name)
 layer=copy.deepcopy(manifest['pascal']);label='pascal-coverage-data'
 layer.update(source_directory=label,entry_point='Pilot.dpr',output_image='Pilot.dll',origin='recovered_pascal',module='persistent_list',functions=[],skipped=[],
  sources=[{'path':label+'/'+n,'sha256':p.sha((directory/n).read_bytes())}for n in ['StorageList.pas','Pilot.dpr']],
  claim='Complete Pascal persistent-list algorithms. Only listed functions installed; compiler-only IndexOf, anchors, VMT and RTL bodies excluded.')
 pe=compile_pascal(ROOT/'recovered',layer);maps=(directory/'build/Pilot.map').read_text();symbols={s['name']:s for s in code_symbols(maps,pe,'StorageList',allow_methods=True).values()}
 bindings={symbols[n]['va']:va for n,va in {**b.CONTRACTS,**{'TStorageList.IndexOf':0x89DF38}}.items()}
 for e in map_entries(maps,pe):
  if e['symbol'].casefold()in{k.casefold():v for k,v in b.EXTERNAL.items()}:bindings[e['address']]={k.casefold():v for k,v in b.EXTERNAL.items()}[e['symbol'].casefold()]
 for name,va in b.CONTRACTS.items():
  s=symbols[name];chunk=index['ranges'][str(va)]['chunks'];assert len(chunk)==1 and chunk[0]['start']==va
  size=chunk[0]['end']-va;original=p.image_bytes(native,va,size);code,_=bounded_body(pe,s['va'],s['upper_bound'],profile='recovery')
  patches=prove_body(code,s['va'],pe,original,va,native,bindings)
  proof={'schema':1,'compiled_va':s['va'],'native_va':va,'size':size,'compiled_sha256':p.sha(code),'native_sha256':p.sha(original),'instruction_sizes':[i.size for i in p.decode(code,s['va'])],'patches':patches,'compiled_finally_handlers':[]}
  layer['functions'].append({'name':name,'unit':'StorageList','map_symbol':'StorageList.'+name,'va':va,'size':size,'file_offset':native.get_offset_from_rva(va-native.OPTIONAL_HEADER.ImageBase),'baseline_sha256':p.sha(original),'instructions':len(p.decode(code,s['va'])),'link_proof':proof,'indexed_bytes':size})
 p.write_json(OUT/'layer.json',layer)
 # Full production DLL/MAP/log retained so the manifest proof has its carrier.
 archive=OUT/'production-proof';archive.mkdir(exist_ok=True)
 for name in ['Pilot.dll','Pilot.map','compiler.log']:shutil.copyfile(directory/'build'/name,archive/name)
 p.write_json(OUT/'production-proof.json',{'pins':pins,'bindings':bindings,'artifacts':{n:p.sha((archive/n).read_bytes())for n in ['Pilot.dll','Pilot.map','compiler.log']},'layer_sha256':p.sha((OUT/'layer.json').read_bytes()),'source_bodies':len(layer['functions']),'indexed_bytes':sum(r['size']for r in layer['functions'])})
if __name__=='__main__':main()
