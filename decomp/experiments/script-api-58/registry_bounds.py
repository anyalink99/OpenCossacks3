"""Exact straight-line script-registration grammar. No historical checker changes."""
from address_link import image_bytes,decode,address_fields,closed_cfg,relocation_types,ansi_literal,LinkFailure

def bounded(pe,start,upper,records,callbacks,chain=None,source_identities=False):
 size=4+17*len(records)+(10 if chain is not None else 5)
 if not records or size>65536 or not start<start+size<=upper:raise LinkFailure('script_registry_MAP_bound')
 code=image_bytes(pe,start,size);relocs=relocation_types(pe)
 if code[:4]!=bytes.fromhex('53568bd8'):raise LinkFailure('script_registry_receiver_prolog')
 literal_refs=[];callback_refs=[]
 for i,record in enumerate(records):
  off=4+17*i;raw=code[off:off+17];at=start+off
  if raw[0]!=0xb9 or raw[5]!=0xba or raw[10:12]!=bytes.fromhex('8bc3'):raise LinkFailure('script_registry_argument_encoding')
  if relocs.get(at+1)!=3 or relocs.get(at+6)!=3:raise LinkFailure('script_registry_missing_HIGHLOW')
  callback=int.from_bytes(raw[1:5],'little');literal=int.from_bytes(raw[6:10],'little')
  section=pe.get_section_by_rva(callback-pe.OPTIONAL_HEADER.ImageBase)
  if source_identities:
   if callback!=callbacks[record['handler']]:raise LinkFailure('script_registry_named_source_identity')
   if image_bytes(pe,callback,4)!=(0x53580000|record['ordinal']).to_bytes(4,'little'):raise LinkFailure('script_registry_linkage_identity')
   if any(callback<=a<callback+4 for a in relocs):raise LinkFailure('script_registry_identity_has_relocation')
  else:
   if callback!=callbacks[record['handler']]:raise LinkFailure('script_registry_named_handler')
   if not section or not section.Characteristics&0x20000000:raise LinkFailure('script_registry_handler_not_code')
  value=ansi_literal(pe,literal);expected=bytes.fromhex(record['declaration_hex'])
  if not value or value[8:-1]!=expected:raise LinkFailure('script_registry_full_AnsiString')
  if raw[12:]!=(bytes.fromhex('8b18ff5330')if i==len(records)-1 and chain is None else bytes.fromhex('8b30ff5630')):raise LinkFailure('script_registry_virtual_slot_or_receiver')
  literal_refs.append(literal);callback_refs.append(callback)
 off=4+17*len(records)
 if chain is None:
  if code[off:]!=bytes.fromhex('b0015e5bc3'):raise LinkFailure('script_registry_success_return')
 else:
  tail=code[off:]
  if tail[:3]!=bytes.fromhex('8bc3e8')or tail[7:]!=bytes.fromhex('5e5bc3'):raise LinkFailure('script_registry_chained_epilog')
  if start+off+7+int.from_bytes(tail[3:7],'little',signed=True)!=chain:raise LinkFailure('script_registry_named_chain')
 ins=decode(code,start);fields=address_fields(ins,start,pe);closed_cfg(ins,start,fields)
 return code,dict(kind='script_registration_exact_named_sequence58',complete_bytes=size,instructions=len(ins),registrations=len(records),virtual_slot=0x30,receiver_field_prefix=4,success_return=chain is None,chain=chain,literal_refs=literal_refs,callback_refs=callback_refs)
