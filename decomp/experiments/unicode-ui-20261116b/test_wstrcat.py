"""Positive and mutation checks for the new, local retained-runtime ABI model."""
import json
from pathlib import Path
import build
import wstrcat_contract as contract

def main():
 report=json.loads((Path(__file__).parent/'proof.json').read_bytes())
 row,=[q for q in report['native_boundaries'] if q.get('kind')=='retained_WStrCat_all_path_ABI']
 checked=0
 for evidence in row['proofs']:
  at=evidence['va'];raw=bytes.fromhex(evidence['bytes'])
  targets={0x404928:'len',0x4046c4:'new',0x402920:'move',0x4046dc:'set'} if at==0x404934 else {0x405d84:'len',0x405b20:'new',0x403104:'move',0x405b38:'set'}
  cases=((True,True),(True,False),(False,True),(False,False))
  for a,b in cases:contract.trace(raw,at,targets,a,b)
  mutations=[(0,0x90),(len(raw)-1,0xcc),(raw.index(b'\x74'),0x75),(raw.index(b'\xe8')+1,raw[raw.index(b'\xe8')+1]^1),(next(i.address-at for i in contract.decode(raw,at) if i.mnemonic=='add' and i.op_str=='ecx, ecx')+1,0xc8)]
  for offset,value in mutations:
   changed=bytearray(raw);changed[offset]=value
   try:
    for a,b in cases:contract.trace(bytes(changed),at,targets,a,b)
   except (AssertionError,KeyError,ValueError):checked+=1
   else:raise AssertionError(('mutation accepted',hex(at),offset))
 assert checked==10
 print(json.dumps(dict(passed=True,symbolic_paths=8,rejected_mutations=checked)))
if __name__=='__main__':main()
