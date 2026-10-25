import json,sys,shutil
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import code_symbols,bounded_body
from address_link import prove_body,LinkFailure
CONTRACTS={'FindWideSubstring':0x53E360,'CopyWideLimited':0x53E3B8}
def main():
 folder=OUT/sys.argv[1]
 if folder.exists():raise ValueError('Never overwrite a frozen round')
 folder.mkdir();shutil.copyfile(OUT/'WideText.pas',folder/'WideText.pas')
 (folder/'Pilot.dpr').write_text('library Pilot;uses WideText;exports FindWideSubstring,CopyWideLimited;begin end.\n')
 native,index,manifest,pins=p.inputs();pe=compile_pascal(OUT,p.settings_for(manifest,folder.name))
 symbols={s['name']:s for s in code_symbols((folder/'build/Pilot.map').read_text(),pe,'WideText').values()};rows=[]
 for name,va in CONTRACTS.items():
  s=symbols[name];code,_=bounded_body(pe,s['va'],s['upper_bound'],profile='recovery');chunk=index['ranges'][str(va)]['chunks'];assert len(chunk)==1 and chunk[0]['start']==va
  size=chunk[0]['end']-va;row={'name':name,'va':va,'size':size,'compiled_va':s['va'],'compiled_size':len(code),'compiled_sha256':p.sha(code)}
  try:row.update(patches=prove_body(code,s['va'],pe,p.image_bytes(native,va,size),va,native,{}),status='exact')
  except LinkFailure as e:row.update(status='rejected',detail=str(e),asm=[i.mnemonic+' '+i.op_str for i in p.decode(code,s['va'])])
  rows.append(row);print(name,row['status'],row['compiled_size'],row.get('detail',''))
 p.write_json(folder/'report.json',{'pins':pins,'functions':rows})
if __name__=='__main__':main()
