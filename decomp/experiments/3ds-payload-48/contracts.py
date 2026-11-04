"""Native64-byte reader view and exact compiler-managed frame contract."""
import json,struct
from address_link import image_bytes,sha
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]

def metadata(build,c,n,names,bindings,rows):
 meta=build.parent.meta;cv,=meta.vmts(c,'TFile3DSPayload');base,=meta.vmts(c,'TFile3DS');nv=0x54aa2c
 assert nv in meta.vmts(n,'TFile3DS')
 assert u32(c,cv-40)==u32(c,base-40)==u32(n,nv-40)==64
 assert u32(c,u32(c,cv-36))==base
 assert meta.managed(c,cv,64)==[]
 assert meta.managed(c,base,64)==meta.managed(n,nv,64)==[48]
 row=next(q for q in rows if q['va']==0x54c79c);raw=bytes.fromhex(row['native']);seh=row['native_graph']['seh']
 assert raw.startswith(bytes.fromhex('558becb91f0000006a006a004975f9'))
 cleanup=image_bytes(n,seh['cleanup'],seh['handler']-seh['cleanup']);ins=list(build.p.decode(cleanup,seh['cleanup']))
 calls=[i.operands[0].imm for i in ins if i.mnemonic=='call'];assert calls==[0x405400,0x405424,0x405400]
 assert cleanup.count(bytes.fromhex('ba0f000000'))==1
 release=next(q for q in rows if q['va']==0x547c2c)
 calls=[]
 for offset,size in release['native_graph']['instructions']:
  i=next(build.capstone.Cs(build.capstone.CS_ARCH_X86,build.capstone.CS_MODE_32).disasm(bytes.fromhex(release['native'])[offset:offset+size],release['va']+offset))
  if i.mnemonic=='call':calls.append(int(i.op_str,16))
 assert calls and len(set(calls))==1 and not(set(calls)&{0x405400,0x405424,0x406224})
 return {'source_reader_size':64,'native_reader_size':64,'source_parent':'TFile3DS','native_vmt_retained':nv,'inherited_managed_offsets':[48],'source_vmts_installed':False,'stack_zero_initialization_bytes':248,'cleanup':{'calls':[0x405400,0x405424,0x405400],'scalar_string_offsets':[-248,-128],'string_array_offset':-200,'string_array_count':15,'original_strict_SEH_envelope':True,'non_address_frame_bytes_pinned_during_edits':True},'canonical_copy_instructions':len(row['graph']['string_copies']),'raw_release':{'external_call_targets':sorted(set(calls)),'managed_finalization_inserted':False,'scope':'Original raw-block release does not finalize payload-owned strings. Owned fixtures finalize fields explicitly or adopt/release an observed stranded reference; no engine ownership repair is claimed.'},'scope':'New class is a zero-field ABI view over the original64-byte reader. Native factories, VMTs, utility implementations and external memory-manager policy remain original.'}

def boundaries(build,c,n,names,bindings,rows,index):
 owned={q['va']for q in rows};result=[]
 for key,va in sorted(build._binding_names.items()):
  if key not in names or va in owned:continue
  chunks=index['ranges'].get(str(va))
  if chunks:result.append({'symbol':key,'native_va':va,'source_credit':False,'spans':[{'start':s['start'],'end':s['end'],'sha256':sha(image_bytes(n,s['start'],s['end']-s['start']))}for s in chunks['chunks']]})
  else:result.append({'symbol':key,'native_va':va,'source_credit':False,'size':4,'sha256':sha(image_bytes(n,va,4))})
 return result
