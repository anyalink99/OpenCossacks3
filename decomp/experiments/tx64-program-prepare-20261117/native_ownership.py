"""Native-only prologue pass bounds and concrete ABI witnesses before source probing."""
import build
from address_link import sha,image_bytes,decode
def run():
 n,index,_,_=build.base.p.inputs();va=0x52ea54
 raw,graph=build.bound(n,va,va+705);assert len(raw)==705
 instructions=list(decode(raw,va));boundaries=[]
 for symbol,target in build.TARGETS.items():
  if symbol.startswith('System.')or symbol.endswith(('DebugBefore','DebugAfter')):continue
  calls=[dict(site=i.address,bytes=i.bytes.hex())for i in instructions if i.mnemonic=='call'and i.op_str==hex(target)]
  assert calls,(symbol,hex(target))
  boundaries.append(dict(symbol=symbol,native_va=target,native_calls=calls,prefix_size=8,prefix_sha256=sha(image_bytes(n,target,8))))
 calls=[i for i in decode(image_bytes(n,0x52e908,60),0x52e908)if i.mnemonic=='call'and i.op_str==hex(va)];assert len(calls)==1
 value=dict(va=va,size=705,native=raw.hex(),native_graph=graph,indexed_chunks=index['ranges'][str(va)]['chunks'],binary_sha256=sha((build.D/'game/cossacks.exe').read_bytes()),index_sha256=sha((build.D/'reference/native_ranges.json').read_bytes()),entry_witness=dict(caller=0x52e908,site=calls[0].address,bytes=calls[0].bytes.hex()),native_boundaries=boundaries,retained_debug_cells=[0x8f6134,0x8f6138],literal_names={str(v):image_bytes(n,v,32).split(b'\0')[0].decode('ascii')for v in[0x52ed20,0x52ed30,0x52ed40,0x52ed50,0x52ed5c]},reason='Fixed705-byte owner, accepted caller, complete return52ED14 and following literal area excluded; native arguments, field offsets and callee prefixes independently recorded. Names alone are not identity evidence.')
 p=build.EXP/'ownership.json';assert not p.exists();p.write_bytes(build.ENC(value));print('Native ownership and concrete callee witnesses saved;705 indexed bytes, no data credit')
if __name__=='__main__':run()
