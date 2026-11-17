"""Native-only ownership and table evidence, run before any source byte probe."""
import json
import build
from address_link import sha,image_bytes
def run():
 n,index,_,_=build.base.p.inputs();rows=[]
 for va,size in[(0x51b46c,94),(0x517ec0,82),(0x52d7b8,12),(0x51b52c,32)]:
  if va==0x517ec0:
   raw,graph,ins,fields=build.cases.bounded(n,va,va+size)
   assert len(raw)==82 and sum(i.size for i in ins)==54
   table,=graph['tables'];assert table['offset']==15 and table['count']==7
   assert table['targets']==[79,43,49,55,61,67,73]
   data=[[va+15,va+43]]
  else:
   raw,graph=build.prior.bound(n,va,va+size,0x404d1c);data=[]
  assert len(raw)==size
  chunks=index['ranges'][str(va)]['chunks'];assert sum(q['end']-q['start']for q in chunks)==size-sum(b-a for a,b in data)
  rows.append(dict(va=va,size=size,native=raw.hex(),native_graph=graph,indexed_chunks=chunks,inline_data_ranges=data))
 value=dict(binary_sha256=sha((build.D/'game/cossacks.exe').read_bytes()),index_sha256=sha((build.D/'reference/native_ranges.json').read_bytes()),rows=rows,reason='Independent fixed owners bound all instructions. The missing28 bytes are an immediately adjacent seven-cell HIGHLOW table reached only through CMP EAX6/JA default/JMP EAX*4, with every target a complete owned instruction. Existing unchanged dense-case profile checks all bytes, cells, bounds and incoming edges; no presumed library extent.')
 path=build.EXP/'ownership.json';assert not path.exists();path.write_bytes(build.ENC(value));print(json.dumps(dict(owned_bodies=4,full_bytes=220,indexed=192,generated_inline_table=28)))
if __name__=='__main__':run()
