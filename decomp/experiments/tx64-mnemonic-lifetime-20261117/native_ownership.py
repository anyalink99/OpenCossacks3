"""Native-only constructor ownership and original factories before any probe."""
import json
import build
from address_link import image_bytes,sha,decode
def run():
 n,index,_,_=build.base.p.inputs();va=0x522108
 raw,graph=build.ctor.constructor_body(n,va,va+73,(0x4048ec,0x404944));assert len(raw)==73
 calls=[]
 for symbol,target in build.TARGETS.items():
  call,=[i for i in decode(raw,va)if i.mnemonic=='call'and i.op_str==hex(target)]
  calls.append(dict(symbol=symbol,native_va=target,site=call.address,bytes=call.bytes.hex(),prefix_size=8,prefix_sha256=sha(image_bytes(n,target,8))))
 cells=[];meta=json.loads((build.D/'reference/delphi_metadata.json').read_bytes())
 for name,cell,vmt,size in [('TDSList',0x517114,0x517160,28),('TX64_LibMnemonics',0x52202c,0x522078,12)]:
  cls,=[q for q in meta['classes']if q['name']==name];assert cls['size']==size and cls['vmt']==vmt and int.from_bytes(image_bytes(n,cell,4),'little')==vmt
  cells.append(dict(class_name=name,cell=cell,vmt=vmt,extent=size,managed_fields=cls['managed_fields']))
 witness=image_bytes(n,0x5225f3,5);ins,=decode(witness,0x5225f3);assert ins.mnemonic=='call'and ins.op_str==hex(va)
 value=dict(va=va,size=73,native=raw.hex(),native_graph=graph,indexed_chunks=index['ranges'][str(va)]['chunks'],entry_witness=dict(caller=0x5225d4,site=0x5225f3,bytes=witness.hex()),native_calls=calls,class_cells=cells,binary_sha256=sha((build.D/'game/cossacks.exe').read_bytes()),index_sha256=sha((build.D/'reference/native_ranges.json').read_bytes()),reason='Independent73-byte owner plus accepted GroupFor call, exact existing conditional allocation/unlink grammar, managed Name4/list8 and original28-byte TDSList class allocation. Runtime catalog names/masks alone are not acceptance evidence.')
 p=build.EXP/'ownership.json';assert not p.exists();p.write_bytes(build.ENC(value));print('Native constructor ownership73 indexed bytes and original class cells pinned')
if __name__=='__main__':run()
