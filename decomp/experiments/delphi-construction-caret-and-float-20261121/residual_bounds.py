"""Local complete body bounds for independently identified Delphi residuals."""
from capstone.x86_const import X86_OP_MEM,X86_REG_FS
from address_link import LinkFailure,address_fields,closed_cfg,decode,image_bytes,relocation_types
from runtime_slots import call,slot

LAYOUT={
 'dialogs.tmessageform.createnew':(118,bytes.fromhex('8bc65e5b8be55dc3'),bytes.fromhex('8bc0')),
 'math.isnan':(41,bytes.fromhex('5dc20400'),bytes.fromhex('8d4000')),
 'synedit.tcustomsynedit.invalidaterect':(34,bytes.fromhex('5f5e5bc3'),bytes.fromhex('8bc0')),
 'synedit.tcustomsynedit.setcaretxyex':(575,bytes.fromhex('5f5e5b8be55dc3'),b'\x90'),
}
def bounded(v,pe,start,top,handler,runtime,name,source):
 def require(condition,reason):
  if not condition:raise LinkFailure('residual_'+reason)
 size,tail,pad=LAYOUT[name]
 require(top-start==size+len(pad) and image_bytes(pe,top-len(pad),len(pad))==pad,'map_extent')
 code=image_bytes(pe,start,size)
 require(code.endswith(tail),'terminal_abi')
 ins=decode(code,start)
 indexed={i.address:i for i in ins}
 rel=relocation_types(pe)
 owned=set()
 if name.endswith('.createnew'):
  require(code.startswith(bytes.fromhex('558bec81c4acfeffff535684d2740883c4f0e8'))
          and call(pe,start+0x12)==runtime[0] and call(pe,start+0x5f)==runtime[1]
          and code[0x5b:0x5f]==bytes.fromhex('84db740f')
          and code[0x64:0x6e]==bytes.fromhex('648f050000000083c40c'),
          'extended_stack_constructor_abi')
  owned.add(start+0x64)
 elif name=='math.isnan':
  require(source['declaration'].casefold()=='function isnan(const avalue: single): boolean;'
          and code[8:25]==bytes.fromhex('8bd081e20000807f81fa0000807f7507a9')
          and any(i.mnemonic=='test' and i.op_str=='eax, 0x7fffff'
                  and i.address+i.imm_offset not in rel for i in ins),'single_significand_mask_and_four_byte_abi')
 elif name.endswith('.setcaretxyex'):
  for reg,begin,unlink,h,end in ((0,0x1a,0x21b,0x231,0x238),(2,0x136,0x1e3,0x1f9,0x208)):
   cleanup=unlink+13
   require(code[begin:begin+4]==bytes([0x33,0xc0+9*reg,0x55,0x68])
           and code[begin+8:begin+14]==bytes([0x64,0xff,0x30+reg,0x64,0x89,0x20+reg])
           and slot(pe,start+begin+4)==start+h,'scoped_finally_registration')
   dest=int.from_bytes(code[h+1:h+5],'little',signed=True)+start+h+5
   require(code[unlink:unlink+9]==bytes.fromhex('33c05a595964891068')
           and slot(pe,start+unlink+9)==start+end
           and code[h-1:h+1]==b'\xc3\xe9' and dest==handler
           and indexed[start+h+5].mnemonic=='jmp' and indexed[start+h+5].size==2
           and indexed[start+h+5].operands[0].imm==start+cleanup,
           'finally_unlink_and_return')
   owned.update((start+begin+8,start+begin+11,start+unlink+5))
 actual={i.address for i in ins for operand in i.operands
         if operand.type==X86_OP_MEM and operand.mem.segment==X86_REG_FS}
 foreign=[i for i in ins for operand in i.operands if operand.type==X86_OP_MEM
          and operand.mem.segment not in (0,X86_REG_FS)]
 require(not any(i.mnemonic!='movsd' or i.bytes!=b'\xa5' for i in foreign) and actual==owned,
         'complete_fs_and_movsd_ownership')
 fields=address_fields(ins,start,pe)
 closed_cfg(ins,start,fields,(handler,))
 return code,dict(profile='delphi-residual-closed-v1',end=start+size,upper_bound=top,
                  fs_instructions=sorted(owned),instructions=[[i.address-start,i.size] for i in ins])
