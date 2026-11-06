"""Exact semantic grammar for the named GL lookup sequence; not a general CFG walker.
The original2048-instruction walker and all old proofs remain unchanged.
"""
from address_link import image_bytes,decode,address_fields,closed_cfg,relocation_types,LinkFailure
import capstone
from capstone.x86_const import X86_REG_EAX,X86_OP_IMM,X86_OP_MEM,X86_OP_REG

def bounded(pe,start,upper,records,slots,lookup,tail,fallback=None):
 if not start<upper or upper-start>65536:raise LinkFailure('loader_map_bound_invalid')
 md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True;cursor=start;instructions=[];evidence=[];relocs=relocation_types(pe)
 def take():
  nonlocal cursor
  width=min(15,upper-cursor)
  if width<=0:raise LinkFailure('loader_truncated_at_map_boundary')
  q=next(md.disasm(image_bytes(pe,cursor,width),cursor,count=1),None)
  if q is None or q.address!=cursor or q.address+q.size>upper:raise LinkFailure('loader_decode_failed')
  instructions.append(q);cursor+=q.size;return q
 def relocated(at):
  if relocs.get(at)!=3:raise LinkFailure('loader_missing_highlow_relocation')
 def store(slot):
  q=take()
  if q.size!=5 or bytes(q.bytes[:1])!=b'\xa3'or int.from_bytes(q.bytes[1:],'little')!=slot:raise LinkFailure('loader_destination_not_named_slot')
  relocated(q.address+1)
 def direct(target):
  q=take()
  if q.size!=5 or bytes(q.bytes[:1])!=b'\xe8'or q.operands[0].type!=X86_OP_IMM or q.operands[0].imm!=target:raise LinkFailure('loader_call_not_named_boundary')
  if start<=target<upper:raise LinkFailure('loader_external_service_inside_map_body')
 for k,record in enumerate(records):
  if fallback and k==fallback['after']:
   at=cursor;dest=slots[fallback['destination']];source=slots[fallback['source']];q=take()
   if q.size!=7 or bytes(q.bytes[:2])!=b'\x83\x3d'or int.from_bytes(q.bytes[2:6],'little')!=dest or q.bytes[6]!=0:raise LinkFailure('loader_fallback_null_guard_changed')
   relocated(q.address+2);q=take()
   if bytes(q.bytes)!=b'\x75\x0a'or q.operands[0].imm!=at+19:raise LinkFailure('loader_fallback_skip_not_exact')
   q=take()
   if q.size!=5 or bytes(q.bytes[:1])!=b'\xa1'or int.from_bytes(q.bytes[1:],'little')!=source:raise LinkFailure('loader_fallback_source_changed')
   relocated(q.address+1);store(dest)
  q=take()
  if q.size!=5 or bytes(q.bytes[:1])!=b'\xb8':raise LinkFailure('loader_export_name_not_direct_eax')
  address=int.from_bytes(q.bytes[1:],'little');relocated(q.address+1);literal=record['export'].encode('ascii')+b'\0'
  if image_bytes(pe,address,len(literal))!=literal:raise LinkFailure('loader_export_name_or_terminator_changed')
  evidence.append(dict(name=record['export'],symbol=record['symbol'],literal=address,slot=slots[record['symbol']]))
  direct(lookup);store(slots[record['symbol']])
 for target in tail:direct(target)
 q=take()
 if bytes(q.bytes)!=b'\xc3':raise LinkFailure('loader_final_ret_not_exact')
 code=image_bytes(pe,start,cursor-start);full=decode(code,start)
 if len(full)!=len(instructions)or sum(i.size for i in full)!=len(code):raise LinkFailure('loader_instruction_extent_differs')
 fields=address_fields(full,start,pe);closed_cfg(full,start,fields)
 return code,dict(kind='named_gl_lookup_sequence57',instructions=len(full),lookups=len(records),tail_calls=len(tail),single_forward_null_fallback=bool(fallback),complete_bytes=len(code),registry=evidence)
