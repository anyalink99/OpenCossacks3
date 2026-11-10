from pathlib import Path
import struct,json
def pin(c,n,names,index,bindings,config):
 from address_link import image_bytes,sha
 rows=[]
 for q in config:
  assert q['type']=='Single'and q['width']==4
  expected=struct.pack('<f',q['value']);at=names[q['symbol']];va=q['native_va']
  assert image_bytes(c,at,4)==image_bytes(n,va,4)==expected,'Typed scalar payload mismatch'
  assert not any(a['start']<va+4 and va<a['end']for r in index['ranges'].values()for a in r['chunks']),'Scalar overlaps indexed instruction ownership'
  for pe,addr in [(c,at),(n,va)]:
   section=pe.get_section_by_rva(addr-pe.OPTIONAL_HEADER.ImageBase);assert section and addr+4<=pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+section.Misc_VirtualSize
  assert not n.get_section_by_rva(va-n.OPTIONAL_HEADER.ImageBase).Characteristics&0x80000000,'Native coefficient must stay read-only'
  assert at not in bindings or bindings[at]==va;bindings[at]=va
  rows.append(dict(q,compiled_va=at,payload_sha256=sha(expected),source_data_installed=False,source_credit=0,role='Named typed Single equals original four-byte read-only non-instruction coefficient; only its address identity is bound, no bytes skipped'))
 return rows
