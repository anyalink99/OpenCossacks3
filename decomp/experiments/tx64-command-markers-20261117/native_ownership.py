"""Native-only marker ownership, entry-state mutation and bridge stack ABI."""
import json
import build
from address_link import image_bytes,decode,sha
def run():
 n,index,_,_=build.base.p.inputs();rows=[]
 for va,size in zip(build.API.values(),[17,88,405]):
  raw,graph=build.prior.bound(n,va,va+size,0x404d1c);assert len(raw)==size
  chunks=index['ranges'][str(va)]['chunks'];assert chunks==[dict(start=va,end=va+size)]
  rows.append(dict(va=va,size=size,native=raw.hex(),native_graph=graph,indexed_chunks=chunks))
 boundaries=[]
 for symbol,target in build.TARGETS.items():
  refs=[]
  for row in rows:
   for i in decode(bytes.fromhex(row['native']),row['va']):
    if(i.mnemonic=='call'and i.op_str==hex(target))or(symbol.endswith('DebugBridgeNative')and i.mnemonic=='mov'and i.op_str==f'edx, {hex(target)}'):
     refs.append(dict(caller=row['va'],site=i.address,bytes=i.bytes.hex(),kind='code_address'if symbol.endswith('DebugBridgeNative')else'direct_call'))
  assert refs,(symbol,hex(target));boundaries.append(dict(symbol=symbol,native_va=target,prefix_size=8,prefix_sha256=sha(image_bytes(n,target,8)),native_references=refs))
 # This is an ABI witness only: the bridge body is neither installed nor credited.
 bridge,graph=build.old.nested.bounded(n,0x51d010,0x51d0c4,0x404d1c,2)
 assert bridge[-3:]==bytes.fromhex('c21000')
 reads=[i for i in decode(bridge,0x51d010)if i.disp_size and i.disp in(8,12,16,20)and'ebp +'in i.op_str]
 assert {i.disp for i in reads}=={8,12,16,20}
 source=json.loads((build.D/'reference/delphi_metadata.json').read_bytes());program,=[q for q in source['classes']if q['name']=='TDSProgram'];assert program['size']==128
 value=dict(rows=rows,native_boundaries=boundaries,bridge_abi=dict(va=0x51d010,size=len(bridge),native=bridge.hex(),graph=graph,return_pop_bytes=16,stack_argument_offsets=[8,12,16,20],source_credit=0),entry_state=dict(offset=52,width=1,initial_required_value=0,claimed_value=1),native_program=program,binary_sha256=sha((build.D/'game/cossacks.exe').read_bytes()),index_sha256=sha((build.D/'reference/native_ranges.json').read_bytes()),reason='Independent fixed owners/full native CFG; real mutable entry byte; actual command/literal/code references; full existing strict native bridge CFG and RET16 ABI, zero bridge source credit')
 p=build.EXP/'ownership.json';assert not p.exists();p.write_bytes(build.ENC(value));print('Native ownership510 indexed bytes and original4-stack-argument bridge ABI pinned')
if __name__=='__main__':run()
