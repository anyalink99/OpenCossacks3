"""One complete retained runtime intrinsic including its owned empty UTF-16 literal; zero credit."""
from address_link import image_bytes,relocation_types,sha

def pin(c,n,names,index):
 ca=names['System.@WStrToPWChar'];na=0x405d74
 # TEST EAX/EAX; JE null; RET; alignment NOP; DW 0; null: MOV EAX,@DW; RET.
 # Both reachable paths are fully accounted for. Bytes 5..7 are padding/data,
 # never instructions or recovered Pascal. The returned literal is within this owner.
 def verify(pe,at):
  raw=image_bytes(pe,at,14)
  assert raw[:8]==bytes.fromhex('85c07404c3900000')
  assert raw[8:9]==b'\xb8' and raw[13:]==b'\xc3'
  assert int.from_bytes(raw[9:13],'little')==at+6
  assert relocation_types(pe).get(at+9)==3
  assert image_bytes(pe,at+6,2)==b'\0\0'
  return raw
 code,raw=verify(c,ca),verify(n,na)
 row=index['ranges'][str(na)]
 assert all(na<=r['start']<r['end']<=na+14 for r in row['chunks'])
 assert min(r['start']for r in row['chunks'])==na
 return {ca:na},[dict(kind='complete_retained_runtime_with_inline_null_literal',symbol='System.@WStrToPWChar',compiled_va=ca,native_va=na,size=14,compiled_hex=code.hex(),native_hex=raw.hex(),native_sha256=sha(raw),reachable_instruction_offsets=[0,2,4,8,13],owned_padding_offsets=[5],owned_utf16_literal_offset=6,owned_utf16_literal_size=2,native_chunks=row['chunks'],source_credit=0,source_data_installed=False)]
