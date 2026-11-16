"""Focused rejection tests for the exact four-frame property-streaming profile."""
from address_link import load_pe
import mixed_four

def check(report,n,c):
 row,=[q for q in report['functions'] if q['profile']=='mixed4'];checks=[]
 def reject(label,fn):
  try:fn()
  except (AssertionError,ValueError,KeyError):checks.append(label)
  else:raise AssertionError('Accepted mutation: '+label)
 def mutate(pe,at,value):
  raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(value)]=value;return load_pe(bytes(raw))
 for pe,at,g,rt in [(c,row['compiled_va'],row['graph'],row['compiled_finally_handlers'][0]),(n,row['va'],row['native_graph'],0x404d1c)]:
  mixed_four.bounded(pe,at,g['upper_bound'],rt,4)
  reject(str(at)+' wrong_count',lambda:mixed_four.bounded(pe,at,g['upper_bound'],rt,3))
  for i,f in enumerate(g['frames']):
   for label,address,value in [('register',f['registration']+1,b'\xc9'),('unlink',f['unlink']+5,b'\x90'),('thunk',f['handler']+1,b'\0\0\0\0')]:
    reject(str(at)+' '+str(i)+' '+label,lambda:mixed_four.bounded(mutate(pe,address,value),at,g['upper_bound'],rt,4))
 assert len(checks)==26
 return dict(passed=True,rejected_mutations=len(checks),cases=checks)
