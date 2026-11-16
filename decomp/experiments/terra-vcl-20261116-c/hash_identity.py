"""One complete original ASM helper identity, explicitly excluded from source credit."""
import re
from address_link import image_bytes,relocation_types,decode,address_fields,closed_cfg,prove_body,sha
from geometry_catalog import linked_body

def pin(c,n,names,entries,index,source,idr):
 assert re.search(r'function GetHashCode\(const Buffer; Count: Integer\): Word; assembler;\s*asm',source)
 records=re.findall(r'\bGraphics\.GetHashCode_([0-9A-Fa-f]{8})\b',idr)
 assert len(records)==1;na=int(records[0],16);ca=names['Graphics.GetHashCode']
 nu=max(q['end']for q in index['ranges'][str(na)]['chunks'])
 assert index['ranges'][str(na)]['chunks']==[dict(start=na,end=nu)]
 cu=min(q['address']for q in entries if q['segment']==1 and q['address']>ca)
 code,raw=linked_body(c,ca,cu),linked_body(n,na,nu)
 assert code and raw and code==raw and len(raw)==nu-na==17
 for pe,at,data in[(c,ca,code),(n,na,raw)]:
  assert not any(at<=x<at+len(data)for x in relocation_types(pe))
  rows=decode(data,at);fields=address_fields(rows,at,pe)
  assert all(f.relative and at<=f.target<at+len(data)for f in fields)
  closed_cfg(rows,at,fields)
 patches=prove_body(code,ca,c,raw,na,n,{})
 return {ca:na},[dict(kind='complete_literal_native_ASM_helper_identity',symbol='Graphics.GetHashCode',compiled_va=ca,native_va=na,size=17,code=code.hex(),native_sha256=sha(raw),patches=patches,instruction_sizes=[q.size for q in decode(code,ca)],native_chunks=index['ranges'][str(na)]['chunks'],MAP_upper=cu,native_upper=nu,ABI='original assembler(const Buffer;Count:Integer):Word; existing callers provide positive resource-data size',source_credit=0,installed=False)]
