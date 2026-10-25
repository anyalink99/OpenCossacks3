"""Collect already analyzed transform routines; never reanalyze the binary."""
import json,sys
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from recovery_gate import preflight
VAS=[0x890acc,0x890af4,0x890b1c,0x890b44,0x890b6c,0x890b8c,0x890ba4,0x890bbc,0x890bdc,0x890bf0,0x890c10,0x890c38,0x890c60,0x890c7c,0x890c98,0x890ca4,0x890cd0,0x890d00,0x890d28,0x890d34]
def main():
 native,index,_,pins=p.inputs();out=OUT/'evidence';out.mkdir(exist_ok=True)
 rows=[]
 for va in VAS:
  path=out/(f'{va:08X}.json')
  if path.exists():continue
  chunks=index['ranges'][str(va)]['chunks'];size=chunks[0]['end']-va
  row={'va':va,'owned_chunks':chunks,'native_bytes':size,'preflight':preflight(native,index,va),
       'asm':[{'va':i.address,'bytes':i.bytes.hex(),'text':i.mnemonic+' '+i.op_str}for i in p.decode(p.image_bytes(native,va,size),va)],
       'ghidra':p.rpc('decompile','cossacks.exe',hex(va),'--timeout',15)}
  path.write_text(json.dumps(row,indent=2)+'\n');rows.append(row)
 (OUT/'selection.json').write_text(json.dumps({'pins':pins,'functions':[{'va':va,'chunks':index['ranges'][str(va)]['chunks']}for va in VAS]},indent=2)+'\n')
 print('Collected',len(rows),'new dossiers')
if __name__=='__main__':main()
