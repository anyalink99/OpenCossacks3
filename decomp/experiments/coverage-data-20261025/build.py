"""Compile complete list algorithms; strict MAP/CFG/native proofs only."""
import argparse,json,sys,shutil
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import bounded_body,code_symbols
from address_link import prove_body,LinkFailure
from library_batch import map_entries
CONTRACTS={
'TStorageList.Add':0x89DD90,'TStorageList.AddList':0x89DDF4,
'TStorageList.Clear':0x89DE2C,'TStorageList.Delete':0x89DE54,'TStorageList.DeleteRange':0x89DE84,
'TStorageList.Exchange':0x89DEC0,'TStorageList.Get':0x89DF30,'TStorageList.Insert':0x89DF80,
'TStorageList.Last':0x89DFCC,'TStorageList.MoveItem':0x89DFD8,'TStorageList.Put':0x89E030,
'TStorageList.Remove':0x89E038,'TStorageList.Pack':0x89E058,'TStorageList.SetCapacity':0x89E0C8,
'TStorageList.SetCount':0x89E0F0,'TStorageList.DeleteAndFree':0x89E128,'TStorageList.RemoveAndFree':0x89E150,
'TStorageList.FreeItems':0x89E17C,'TStorageList.Clean':0x89E1A0,'TStorageList.CleanAndDestroy':0x89E1B4,
'TStorageList.Push':0x89E558,'TStorageList.Pop':0x89E560,'QuickSort':0x89E57C,'TStorageList.Sort':0x89E600}
EXTERNAL={'TStorageList.IndexOf':0x89DF38,'System.Move':0x403104,'System.@FillChar':0x4039EC,
          'System.@ReallocMem':0x402ECC,'System.TObject.Free':0x404574}
def main():
 parser=argparse.ArgumentParser();parser.add_argument('--round',required=True);args=parser.parse_args()
 folder=OUT/args.round
 if folder.exists():raise ValueError('Never overwrite a frozen round')
 folder.mkdir();shutil.copyfile(OUT/'StorageList.pas',folder/'StorageList.pas')
 (folder/'Pilot.dpr').write_text('library Pilot;uses StorageList;exports Anchor;begin end.\n')
 native,index,manifest,pins=p.inputs();settings=p.settings_for(manifest,args.round)
 pe=compile_pascal(OUT,settings);maps=(folder/'build/Pilot.map').read_text();symbols=code_symbols(maps,pe,'StorageList',allow_methods=True)
 names={s['name']:s for s in symbols.values()};bindings={names[n]['va']:va for n,va in {**CONTRACTS,**{'TStorageList.IndexOf':0x89DF38}}.items()}
 runtime={n.casefold():va for n,va in EXTERNAL.items()}
 for symbol in map_entries(maps,pe):
  if symbol['symbol'].casefold()in runtime:bindings[symbol['address']]=runtime[symbol['symbol'].casefold()]
 results=[]
 for name,va in CONTRACTS.items():
  s=names[name];chunks=index['ranges'][str(va)]['chunks'];assert len(chunks)==1 and chunks[0]['start']==va
  size=chunks[0]['end']-va;original=p.image_bytes(native,va,size);row={'name':name,'va':va,'native_bytes':size,'compiled_va':s['va']}
  try:
   code,fields=bounded_body(pe,s['va'],s['upper_bound'],profile='recovery');row.update(compiled_size=len(code),compiled_sha256=p.sha(code))
   row['proof']=prove_body(code,s['va'],pe,original,va,native,bindings);row['status']='exact'
  except LinkFailure as e:
   row.update(status='rejected',reason=e.reason,detail=str(e))
   try:
    code,_=bounded_body(pe,s['va'],s['upper_bound'],profile='recovery');row['compiled_asm']=[i.mnemonic+' '+i.op_str for i in p.decode(code,s['va'])]
   except LinkFailure:pass
  results.append(row);print(name,row['status'],row.get('compiled_size'),row.get('detail',''),flush=True)
 p.write_json(folder/'report.json',{'pins':pins,'bindings':bindings,'functions':results,'source_sha256':p.sha((folder/'StorageList.pas').read_bytes()),'external':EXTERNAL,'claim':'Only exact functions earn source credit; VMT anchors, placeholders and native runtime dependencies excluded.'})
 print('Exact',sum(r['status']=='exact'for r in results),'bytes',sum(r['native_bytes']for r in results if r['status']=='exact'))
if __name__=='__main__':main()
