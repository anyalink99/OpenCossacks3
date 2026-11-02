"""Adversarial tests of complete case-data and finally ownership. No source credit."""
import struct
import case_finally as cases
from address_link import image_bytes,load_pe,sha


def run(n,index):
 va=0x70bb04;upper=min(int(k)for k in index['ranges']if int(k)>va);handlers=(0x404d1c,)
 code,g,ins,fields=cases.bounded(n,va,upper,handlers);checks=[]
 assert len(code)==527 and len(g['tables'])==2 and code[-3:]==bytes.fromhex('c21000')
 def reject(name,call):
  try:call()
  except(ValueError,AssertionError)as e:checks.append({'case':name,'rejected':True,'reason':str(e)})
  else:raise AssertionError('Accepted invalid case/finally proof: '+name)
 def mutate(at,value):
  raw=bytearray(n.__data__);off=n.get_offset_from_rva(at-n.OPTIONAL_HEADER.ImageBase);raw[off:off+len(value)]=value;return load_pe(bytes(raw))
 def bounds(pe):return cases.bounded(pe,va,upper,handlers)
 for t in g['tables']:
  at=va+t['offset'];dispatch=va+t['dispatch'];guard=va+t['guard'];cmp=va+t['compare'];label='%X'%t['offset']
  reject('external_cell-'+label,lambda at=at:bounds(mutate(at,(va+0x10000).to_bytes(4,'little'))))
  reject('cell_targets_data-'+label,lambda at=at:bounds(mutate(at,at.to_bytes(4,'little'))))
  target=va+t['targets'][1]
  reject('middle_of_instruction-'+label,lambda at=at,target=target:bounds(mutate(at,(target+1).to_bytes(4,'little'))))
  guard_op=image_bytes(n,guard,1);replacement=b'\x82'if guard_op==b'\x0f'else b'\x72';where=guard+1 if guard_op==b'\x0f'else guard
  reject('wrong_unsigned_guard-'+label,lambda where=where,replacement=replacement:bounds(mutate(where,replacement)))
  reject('guard_register-'+label,lambda cmp=cmp:bounds(mutate(cmp+1,b'\xf9')))
  reject('table_scale-'+label,lambda dispatch=dispatch:bounds(mutate(dispatch+2,b'\x45')))
  reject('table_location-'+label,lambda dispatch=dispatch,at=at:bounds(mutate(dispatch+3,(at+1).to_bytes(4,'little'))))
  reject('oversized_table-'+label,lambda cmp=cmp:bounds(mutate(cmp+2,b'\x7f')))
  reject('undersized_table-'+label,lambda cmp=cmp:bounds(mutate(cmp+2,b'\x00')))
  reject('guard_bypass-'+label,lambda guard=guard,dispatch=dispatch,guard_op=guard_op:bounds(mutate(guard+2,(dispatch-(guard+6)).to_bytes(4,'little',signed=True)))if guard_op==b'\x0f'else bounds(mutate(guard+1,(dispatch-(guard+2)).to_bytes(1,'little',signed=True))))
  reject('truncated_table-'+label,lambda at=at,t=t:cases.bounded(n,va,at+4*t['count']-1,handlers))
  def missing_relocation(at=at):
   copy=load_pe(n.__data__);found=0
   for block in copy.DIRECTORY_ENTRY_BASERELOC:
    for entry in block.entries:
     if copy.OPTIONAL_HEADER.ImageBase+entry.rva==at:entry.type=0;found+=1
   assert found==1
   return bounds(copy)
  reject('missing_cell_highlow-'+label,missing_relocation)
 seh=g['seh'];reg=seh['registration'];unlink=seh['unlink'];handler=seh['handler'];cleanup=seh['cleanup']
 reject('wrong_runtime',lambda:cases.bounded(n,va,upper,(0x404d1d,)))
 reject('additional_runtime_identity',lambda:cases.bounded(n,va,upper,(0x404d1c,0x404d1d)))
 reject('registration_handler',lambda:bounds(mutate(reg+4,(handler+1).to_bytes(4,'little'))))
 reject('registration_fs',lambda:bounds(mutate(reg+8,b'\x65')))
 reject('unlink_pop',lambda:bounds(mutate(unlink+2,b'\x5b')))
 reject('unlink_continuation',lambda:bounds(mutate(unlink+9,(seh['continuation']+1).to_bytes(4,'little'))))
 reject('thunk_runtime',lambda:bounds(mutate(handler+1,(handlers[0]+1-(handler+5)).to_bytes(4,'little',signed=True))))
 reject('cleanup_back_jump',lambda:bounds(mutate(handler+6,b'\x00')))
 reject('cleanup_segment',lambda:bounds(mutate(cleanup,bytes.fromhex('648b03'))))
 body_at=next(i.address for i in ins if i.address>reg+14 and i.size==3 and i.mnemonic=='movzx') if any(i.address>reg+14 and i.size==3 and i.mnemonic=='movzx'for i in ins)else next(i.address for i in ins if i.address>reg+14 and i.size==3 and i.mnemonic=='mov')
 reject('extra_body_fs',lambda:bounds(mutate(body_at,bytes.fromhex('648b03'))))
 reject('truncated_epilogue',lambda:cases.bounded(n,va,va+len(code)-1,handlers))
 # Baseline-to-itself is only a positive test of the validator. It is never
 # registered as Pascal, runtime-source or library coverage.
 bindings={f.target:f.target for f in fields if not va<=f.target<va+len(code)}
 cases.prove(code,va,n,code,va,n,bindings,finally_handlers=handlers)
 def prove_mutation(at,value):
  pe=mutate(at,value);raw=image_bytes(pe,va,len(code));return cases.prove(raw,va,pe,code,va,n,bindings,finally_handlers=handlers)
 call=next(i for i in ins if cleanup<=i.address<handler and i.mnemonic=='call');target=call.operands[0].imm
 reject('cleanup_call_identity',lambda:prove_mutation(call.address+1,(target+1-(call.address+5)).to_bytes(4,'little',signed=True)))
 reject('return_stack_abi',lambda:prove_mutation(va+len(code)-2,b'\x14\x00'))
 reject('extra_unowned_body_byte',lambda:cases.prove(code+b'\x90',va,n,code+b'\x90',va,n,bindings,finally_handlers=handlers))
 changed=bytearray(code);changed[0]^=1
 reject('image_body_disagreement',lambda:cases.prove(bytes(changed),va,n,code,va,n,bindings,finally_handlers=handlers))
 return {'native_va':va,'size':len(code),'tables':2,'table_bytes':sum(t['count']*4 for t in g['tables']),'instructions':len(ins),'source_credit':False,'negative_checks':checks}
