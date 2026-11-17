"""Independent original ownership and callee/managed-class ABI witnesses."""
import build
from address_link import sha,image_bytes,decode
def run():
 n,index,_,_=build.base.p.inputs();rows=[]
 for va,size in zip(build.API.values(),[63,54,125]):
  raw,graph=build.prior.bound(n,va,va+size,0x404d1c);assert len(raw)==size
  chunks=index['ranges'][str(va)]['chunks'];assert chunks==[dict(start=va,end=va+size)]
  rows.append(dict(va=va,size=size,native=raw.hex(),native_graph=graph,indexed_chunks=chunks))
 boundaries=[]
 for symbol,target in build.TARGETS.items():
  calls=[]
  for row in rows:calls.extend(dict(caller=row['va'],site=i.address,bytes=i.bytes.hex())for i in decode(bytes.fromhex(row['native']),row['va'])if i.mnemonic=='call'and i.op_str==hex(target))
  assert calls;boundaries.append(dict(symbol=symbol,native_va=target,prefix_size=8,prefix_sha256=sha(image_bytes(n,target,8)),native_calls=calls))
 prior=build.EXP.parent/'ds-token-consumption-20261117/proof.json';identity=__import__('json').loads(prior.read_bytes())['rtl_identity']
 assert identity['native_va']==0x40be30 and identity['size']==35 and identity['source_credit']==0
 assert image_bytes(n,0x40be30,35).hex()==identity['native']
 assert int.from_bytes(image_bytes(n,0x52202c,4),'little')==0x522078 and int.from_bytes(image_bytes(n,0x522078-40,4),'little')==12
 report=dict(rows=rows,native_boundaries=boundaries,same_text_prior_report=str(prior.relative_to(build.ROOT)).replace('\\','/'),same_text_prior_sha256=sha(prior.read_bytes()),group_class=dict(cell=0x52202c,vmt=0x522078,size=12,managed_name_offset=4,list_offset=8,constructor=0x522108),binary_sha256=sha((build.D/'game/cossacks.exe').read_bytes()),index_sha256=sha((build.D/'reference/native_ranges.json').read_bytes()),reason='Independent fixed owners and full CFG; native constructor/class cells and actual callee operands; existing complete SameText identity establishes case folding, not pseudocode labels')
 p=build.EXP/'ownership.json';assert not p.exists();p.write_bytes(build.ENC(report));print('Native ownership:3 bodies /242 indexed bytes; managed group and prior SameText ABI pinned')
if __name__=='__main__':run()
