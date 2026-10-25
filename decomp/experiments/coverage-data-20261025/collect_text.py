import sys
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from recovery_gate import preflight
def main():
 native,index,manifest,pins=p.inputs();rows=[]
 accepted={x['va']for x in p.read(ROOT.parent/'recovery/accepted.json')['functions']}
 for va in [0x53E360,0x53E3B8]:
  assert va not in accepted
  chunk=index['ranges'][str(va)]['chunks'];assert len(chunk)==1 and chunk[0]['start']==va
  size=chunk[0]['end']-va;code=p.image_bytes(native,va,size)
  row={'va':va,'size':size,'sha256':p.sha(code),'preflight':preflight(native,index,va),'asm':[i.mnemonic+' '+i.op_str for i in p.decode(code,va)],'decompile':p.rpc('decompile','cossacks.exe',hex(va),'--timeout',15),'cfg':p.rpc('basic-blocks','cossacks.exe',hex(va),'--limit',100)}
  rows.append(row);print(hex(va),row['preflight']['status'],'\n'+'\n'.join(row['asm']))
 p.write_json(OUT/'text-evidence.json',{'pins':pins,'functions':rows})
if __name__=='__main__':main()
