"""Focused rejection tests for the two new retained ABI contracts."""
from address_link import decode,load_pe
import strcat_contract,addchange_contract

def check(report,n,c):
 checks=[]
 def reject(label,fn):
  try:fn()
  except (ValueError,AssertionError,KeyError,StopIteration):checks.append(label)
  else:raise AssertionError('Accepted mutation: '+label)
 def mutate(pe,at,value):
  raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(value)]=value;return load_pe(bytes(raw))
 row,=[q for q in report['native_boundaries'] if q.get('kind')=='complete_retained_StrCat_ABI']
 for key,at,targets in [('code',row['compiled_va'],{0x408f14:'StrEnd',0x408f38:'StrCopy'}),('native',row['native_va'],{0x40d6a8:'StrEnd',0x40d6cc:'StrCopy'})]:
  raw=bytes.fromhex(row[key]);strcat_contract.trace(raw,at,targets)
  positions=[0,len(raw)-1,next(i.address-at+1 for i in decode(raw,at) if i.mnemonic=='call')]
  for off in positions:
   bad=bytearray(raw);bad[off]^=1
   reject(key+' StrCat '+str(off),lambda:strcat_contract.trace(bytes(bad),at,targets))
 row,=[q for q in report['native_boundaries'] if q.get('kind')=='complete_retained_addchange_exception_ABI']
 for pe,key,at,runtimes in [(c,'graph',row['compiled_va'],dict(any_except=0x40364c,done_except=0x4039b4,free=0x40316c,raise_again=0x403960)),(n,'native_graph',row['native_va'],dict(any_except=0x404a68,done_except=0x404dd0,free=0x404574,raise_again=0x404d7c))]:
  g=row[key];upper=at+row['size'];addchange_contract.shape(pe,at,upper,runtimes)
  for label,address,data in [('handler',g['registration']+4,(g['handler']+1).to_bytes(4,'little')),('unlink',g['handler']-5,b'\x90'),('free_call',g['handler']+9,b'\0\0\0\0'),('return_pop',upper-2,b'\x08'),('normal_skip',g['handler']-1,b'\x16')]:
   reject(key+' '+label,lambda:addchange_contract.shape(mutate(pe,address,data),at,upper,runtimes))
 assert len(checks)==16
 return dict(passed=True,rejected_mutations=len(checks),cases=checks)
