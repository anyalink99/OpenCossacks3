"""Native command-buffer ownership and dynamic-array ABI before source probing."""
import json
import build
from address_link import sha,image_bytes,decode
def run():
 n,index,_,_=build.base.p.inputs();rows=[]
 for va,size in zip(build.API.values(),[50,6,11,115,93,43]):
  raw,graph=build.bound(n,va,va+size);assert len(raw)==size
  chunks=index['ranges'][str(va)]['chunks'];assert chunks==[dict(start=va,end=va+size)]
  rows.append(dict(va=va,size=size,native=raw.hex(),native_graph=graph,indexed_chunks=chunks))
 boundaries=[]
 for symbol,target in build.TARGETS.items():
  calls=[]
  for row in rows:
   calls.extend(dict(caller=row['va'],site=i.address,bytes=i.bytes.hex())for i in decode(bytes.fromhex(row['native']),row['va'])if i.mnemonic=='call'and i.op_str==hex(target))
  assert calls;boundaries.append(dict(symbol=symbol,native_va=target,prefix_size=8,prefix_sha256=sha(image_bytes(n,target,8)),native_calls=calls))
 cell=0x528ef4;ti=0x528ef8;assert int.from_bytes(image_bytes(n,cell,4),'little')==ti
 kind,length=image_bytes(n,ti,2);assert kind==17 and image_bytes(n,ti+2,length)==b'TX64_CommandsArray'
 data=image_bytes(n,ti+2+length,16);assert data==bytes.fromhex('3900000000000000ffffffff00000000')
 metadata=json.loads((build.D/'reference/delphi_metadata.json').read_bytes());cls,=[q for q in metadata['classes']if q['name']=='TX64_Commands']
 assert cls['size']==16 and cls['managed_fields']==[dict(offset=4,type='TX64_CommandsArray',type_ref=cell)]
 move,=[q for q in json.loads((build.D/'reference/library_matches.json').read_bytes())['matches']if q['symbol']=='System.Move']
 assert move['address']=='0x00403104'and move['size']==64 and move['proof']=='raw_and_complete_reference_free_cfg'
 assert sha(image_bytes(n,0x403104,64))==move['code_sha256']
 result=dict(rows=rows,native_boundaries=boundaries,array_typeinfo=dict(cell=cell,ti=ti,kind=kind,name='TX64_CommandsArray',element_size=57,managed_element_type=0,shape_hex=data.hex(),source_data_credit=0),native_class=cls,move_runtime_identity=move,binary_sha256=sha((build.D/'game/cossacks.exe').read_bytes()),index_sha256=sha((build.D/'reference/native_ranges.json').read_bytes()),reason='Six independent fixed owners; strict unchanged A4/A5 copy CFG, managed field metadata and concrete native cells/calls; no shape-only callee or interval identity')
 p=build.EXP/'ownership.json';assert not p.exists();p.write_bytes(build.ENC(result));print(json.dumps(dict(owned_bodies=6,indexed_bytes=318,actual_indexed_bytes=sum(q['size']for q in rows),data_credit=0)))
if __name__=='__main__':run()
