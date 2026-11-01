"""Reject corrupted case data and guards on the pinned original image."""
import struct
import d7_case_link as cases
import ghidra_rpc_pilot as p

def run(n,index):
 checks=[]

 def reject(name,call):
  try:call()
  except(ValueError,AssertionError)as e:checks.append({'case':name,'rejected':True,'reason':str(e)})
  else:raise AssertionError('Accepted invalid proof: '+name)
 def mutate(at,value):
  raw=bytearray(n.__data__);off=n.get_offset_from_rva(at-n.OPTIONAL_HEADER.ImageBase);raw[off:off+len(value)]=value;return p.load_pe(bytes(raw))
 for va in [0x70b220,0x70b3b4,0x70b54c,0x70a2bc,0x70a59c]:
  upper=min(int(k)for k in index['ranges']if int(k)>va);code,g,ins,fields=cases.bounded(n,va,upper,(0x404d1c,))
  for t in g['tables']:
   at=va+t['offset'];dispatch=va+t['dispatch'];guard=va+t['guard'];cmp=va+t['compare'];label='%08X-%X'%(va,t['offset'])
   def run(pe):return cases.bounded(pe,va,upper,(0x404d1c,))
   reject('external_cell-'+label,lambda at=at:run(mutate(at,(va+0x10000).to_bytes(4,'little'))))
   reject('data_cell-'+label,lambda at=at:run(mutate(at,at.to_bytes(4,'little'))))
   target=va+t['targets'][1];reject('middle_of_instruction-'+label,lambda at=at,target=target:run(mutate(at,(target+1).to_bytes(4,'little'))))
   guard_op=p.image_bytes(n,guard,1);replacement=b'\x82'if guard_op==b'\x0f'else b'\x72';where=guard+1 if guard_op==b'\x0f'else guard
   reject('signed_or_lower_guard-'+label,lambda:run(mutate(where,replacement)))
   reject('mismatched_guard_register-'+label,lambda:run(mutate(cmp+1,b'\xf9')))
   reject('wrong_table_scale-'+label,lambda:run(mutate(dispatch+2,b'\x45')))
   reject('missing_table_relocation-'+label,lambda:run(mutate(dispatch+3,(at+1).to_bytes(4,'little'))))
   reject('oversized_case_count-'+label,lambda:run(mutate(cmp+2,b'\x7f')))
   reject('undersized_case_count-'+label,lambda:run(mutate(cmp+2,b'\x00')))
   reject('guard_branches_to_dispatch-'+label,lambda:run(mutate(guard+2,(dispatch-(guard+6)).to_bytes(4,'little',signed=True)))if guard_op==b'\x0f'else run(mutate(guard+1,(dispatch-(guard+2)).to_bytes(1,'little',signed=True))))
   reject('truncated_map_bound-'+label,lambda:cases.bounded(n,va,at+4*t['count']-1,(0x404d1c,)))
  if isinstance(g.get('seh'),dict):reject('wrong_finally_runtime-%08X'%va,lambda:cases.bounded(n,va,upper,(0x404d1d,)))
 return checks
