"""Bounded persistent-list dossier. Reuses saved Ghidra; no analysis import."""
import json,sys
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from recovery_gate import preflight
VAS=[0x89DD90,0x89DDBC,0x89DDF4,0x89DE2C,0x89DE54,0x89DE84,0x89DEC0,0x89DF30,0x89DF38,0x89DF80,0x89DFCC,0x89DFD8,0x89E030,0x89E038,0x89E058,0x89E0C8,0x89E0F0,0x89E128,0x89E150,0x89E17C,0x89E1A0,0x89E1B4,0x89E558,0x89E560,0x89E57C,0x89E600]
def main():
 native,index,manifest,pins=p.inputs();accepted={r['va']for r in p.read(ROOT.parent/'recovery/accepted.json')['functions']}
 assert not accepted.intersection(VAS)
 status=p.rpc('status');p.write_json(OUT/'ghidra-status.json',status)
 assert status['response'].get('ok'),status
 rows=[]
 for va in VAS:
  chunks=index['ranges'][str(va)]['chunks'];assert len(chunks)==1 and chunks[0]['start']==va
  size=chunks[0]['end']-va;code=p.image_bytes(native,va,size)
  row={'va':va,'name':'sub_%08X'%va,'declared_bytes':size,'native_sha256':p.sha(code),'preflight':preflight(native,index,va),'asm':[{'address':i.address,'bytes':i.bytes.hex(),'text':i.mnemonic+' '+i.op_str}for i in p.decode(code,va)]}
  path=OUT/'evidence'/('%08X.json'%va);path.parent.mkdir(exist_ok=True)
  if path.exists():evidence=p.read(path)
  else:
   evidence={'decompile':p.rpc('decompile','cossacks.exe',hex(va),'--timeout',15),'cfg':p.rpc('basic-blocks','cossacks.exe',hex(va),'--limit',100)}
   p.write_json(path,evidence)
  rows.append(row);print(hex(va),size,row['preflight']['status'],flush=True)
 p.write_json(OUT/'selection.json',{'pins':pins,'functions':rows,'claim':'Owned indexed spans selected before source generation; no recovery credit until full proof.'})
if __name__=='__main__':main()
