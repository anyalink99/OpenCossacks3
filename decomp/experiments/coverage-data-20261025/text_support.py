import json,sys,subprocess,shutil
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import code_symbols,bounded_body
from address_link import prove_body
CONTRACTS={'FindWideSubstring':0x53E360,'CopyWideLimited':0x53E3B8}
def prove(directory):
 native,index,manifest,pins=p.inputs();pe=compile_pascal(directory,p.settings_for(manifest,'.'))
 symbols={s['name']:s for s in code_symbols((directory/'build/Pilot.map').read_text(),pe,'WideText').values()};rows=[]
 for name,va in CONTRACTS.items():
  s=symbols[name];chunks=index['ranges'][str(va)]['chunks'];assert len(chunks)==1 and chunks[0]['start']==va
  size=chunks[0]['end']-va;code,_=bounded_body(pe,s['va'],s['upper_bound'],profile='recovery');original=p.image_bytes(native,va,size)
  patches=prove_body(code,s['va'],pe,original,va,native,{})
  proof={'schema':1,'compiled_va':s['va'],'native_va':va,'size':size,'compiled_sha256':p.sha(code),'native_sha256':p.sha(original),'instruction_sizes':[i.size for i in p.decode(code,s['va'])],'patches':patches,'compiled_finally_handlers':[]}
  rows.append({'name':name,'unit':'WideText','map_symbol':'WideText.'+name,'va':va,'size':size,'file_offset':native.get_offset_from_rva(va-native.OPTIONAL_HEADER.ImageBase),'baseline_sha256':p.sha(original),'instructions':len(p.decode(code,s['va'])),'link_proof':proof,'indexed_bytes':size})
 return rows
def fixture(directory):
 directory.mkdir(parents=True)
 shutil.copyfile(ROOT/'recovered/pascal-coverage-data/text/WideText.pas',directory/'WideText.pas')
 shutil.copyfile(OUT/'TextTests.dpr',directory/'TextTests.dpr')
 _,_,manifest,_=p.inputs();settings=p.settings_for(manifest,'.');settings.update(entry_point='TextTests.dpr',output_image='TextTests.exe');compile_pascal(directory,settings)
 result=json.loads(subprocess.run([str(directory/'build/TextTests.exe')],capture_output=True,text=True,check=True,timeout=15).stdout)
 assert result['status']=='passed';return result
