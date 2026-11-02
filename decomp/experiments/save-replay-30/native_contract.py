"""Retained native geometry/scalar service pins; no source credit."""
from address_link import image_bytes,sha,load_pe
PINS={4431852: {'chunks': [{'start': 4431852, 'end': 4431893}], 'sha256': 'ad6150abe7a5c9f2c5924b21fda8134abd9f5e32473b89d57d9e0832187c6cda'}, 4858180: {'chunks': [{'start': 4858180, 'end': 4858204}], 'sha256': '8d64257d15a82eca1a172b498f1710ffe1d078baadbee57047cf34ef1218d490'}, 4859140: {'chunks': [{'start': 4859140, 'end': 4859165}], 'sha256': '56cbb8ede755c3f57c5962a356243c004bf51c5782f1af79fe1c87440f87f50a'}, 4862460: {'chunks': [{'start': 4862460, 'end': 4862481}], 'sha256': 'cde44da38ef7f7232c27f2d09b5c6ddd84fe1ab81ba41c052260ed322c602c8f'}, 4862604: {'chunks': [{'start': 4862604, 'end': 4862727}], 'sha256': 'fe204bf756b313c8114a514d2c56055b48b4f1f13acbae490a2a7857274684c4'}, 4863444: {'chunks': [{'start': 4863444, 'end': 4863476}], 'sha256': '8eee996381a7883f22b301554692eef8fc50c9becf7ff521af6b57c2e1e2bb05'}, 4877180: {'chunks': [{'start': 4877180, 'end': 4877217}], 'sha256': 'a72bc3eae5937d43ccffd5439d2b34838fd01f631bd92d673285d202af814dc3'}, 5300216: {'chunks': [{'start': 5300216, 'end': 5300557}], 'sha256': '00b718036772035150d76f294c87e5daec1d77a8d0d9b498425b28f708dd7583'}, 5309408: {'chunks': [{'start': 5309408, 'end': 5309457}], 'sha256': '2efcc96368eaa0f6c6bb1586be7c34d8dbd0093e2167a8e4e531ba3d8cd71341'}, 8229748: {'chunks': [{'start': 8229748, 'end': 8229831}], 'sha256': '4003171da3dec02e1c4e155cd0dc3a20beb4ee627acf5216e03749437ccb210a'}, 8237508: {'chunks': [{'start': 8237508, 'end': 8237538}], 'sha256': '94d1e263530c3b7da73f26f63dc38e3fa4600ce4e0e0cd7f63db153293f709f6'}, 8237540: {'chunks': [{'start': 8237540, 'end': 8237906}], 'sha256': 'd189288ba6fab3d25515b3d68641f6a0a75cb16e3e2ae618d42e4ac4fac676de'}, 8238184: {'chunks': [{'start': 8238184, 'end': 8238299}], 'sha256': 'a400e1f4621ea09d3b3b33faa80cbb1256ce5bd95afc68ebbb3255e7d0fa7419'}, 8257044: {'chunks': [{'start': 8257044, 'end': 8258093}], 'sha256': 'd3808b4f968bb3815ec7c5fd08eb609afe1b144ba2f26dead119ce75432c5647'}, 8694104: {'chunks': [{'start': 8694104, 'end': 8694358}, {'start': 8694390, 'end': 8694515}, {'start': 8694547, 'end': 8695707}, {'start': 8695739, 'end': 8695838}, {'start': 8695870, 'end': 8696010}], 'sha256': '1e69fc402a55ae8b5f6e9c0f4bc79ac8dc951a97656d2be663c409fc7d1c3af3'}}
def check(n,index):
 rows=[]
 for va,pin in PINS.items():
  assert index['ranges'][str(va)]['chunks']==pin['chunks']
  raw=b''.join(image_bytes(n,q['start'],q['end']-q['start'])for q in pin['chunks']);assert sha(raw)==pin['sha256']
  rows.append({'native_va':va,'native_chunks':pin['chunks'],'indexed_bytes':len(raw),'native_sha256':sha(raw),'source_credit':False})
 return {'complete_owned_native_spans':rows,'contracts':[
 'Parent WorldToGrid uses Self EAX,12-byte vector EDX and packed8-byte grid ECX; only vector X/Z are read. Width/height +4/+8 and context +54 are borrowed prefixes, not native allocation sizes.',
 'Clip uses Self EAX, mode EDX, near-X pointer ECX, four Single stack coordinates and three output pointers; AL result and ret28. ClearPosition uses Self EAX, two Single stack coordinates, AL and ret8. Both remain explicit geometry boundaries.',
 'BuildContour uses Self EAX, owning point-array reference EDX, four Single stack coordinates, AL and ret16. It may return False with a partial owning array; Smooth preserves that partial insertion. Native child implementations are reused through their physical accepted entries.',
 'MakeVector/SubtractVector return a complete12-byte unmanaged value through hidden EAX; vector references occupy the remaining register arguments. Length/distance/minimum return Single in x87. Normalize and scale mutate a12-byte vector; scale takes Single stack4. Floor accepts Extended stack12 and returns EAX/ret12.',
 'IntersectSegments takes output X EAX/Y EDX plus eight Single stack coordinates; AL result and ret32. CPU callbacks explicitly provide intersection decisions and coordinates; the native intersection algorithm is not replaced.',
 'Smoothing retains uninitialized unused vector Y components, the missing-following-index hazard and native failure behavior. CPU cases use finite X/Z, valid enabled endpoints and explicit geometry callbacks.']}
def negative_checks(n,index):
 checks=[]
 for at in sorted(PINS):
  data=bytearray(n.__data__);offset=n.get_offset_from_rva(at-n.OPTIONAL_HEADER.ImageBase);data[offset]^=1;bad=load_pe(bytes(data))
  try:check(bad,index)
  except(AssertionError,ValueError):checks.append({'case':'native_entry_%08X'%at,'rejected':True})
  else:raise AssertionError('Accepted changed native service')
 return checks

def frame_contract(c,n,names):
 import capstone
 md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True;result={}
 for label,pe,at,targets in [('compiled',c,names['C3RouteSmoothing.TPlanner.Smooth'],{names['C3RouteSmoothing.NextEnabled'],names['C3RouteSmoothing.Advance']}),('native',n,0x7db9c8,{0x7db764,0x7db7a8})]:
  raw=image_bytes(pe,at,3013);assert raw[:9]==bytes.fromhex('558bec81c44cffffff')
  ins=list(md.disasm(raw,at));assert ins[-1].mnemonic=='ret'and ins[-1].address+ins[-1].size==at+3013
  actual=[(i.mnemonic,i.op_str)for i in ins]
  for store in [('mov','dword ptr [ebp - 0x14], ecx'),('mov','dword ptr [ebp - 4], edx'),('mov','dword ptr [ebp - 0x10], eax')]:assert store in actual
  uses=[];escaped=[];calls=[]
  for k,i in enumerate(ins):
   for op in i.operands:
    if op.type!=capstone.x86.X86_OP_MEM or op.mem.base!=capstone.x86.X86_REG_EBP:continue
    assert op.mem.index==0;disp=op.mem.disp
    if i.mnemonic=='lea':
     escaped.append(disp);assert not(disp<-0x20 and -0x24<disp+16)
    else:
     uses.append((disp,op.size));assert not(disp<-0x20 and -0x24<disp+op.size)
   if i.mnemonic=='call'and i.op_str.startswith('0x')and int(i.op_str,16)in targets:
    assert ins[k+1].mnemonic=='pop'and ins[k+1].op_str=='ecx';pushes=[q for q in ins[:k]if q.mnemonic=='push'];assert pushes[-1].op_str=='ebp';calls.append(int(i.op_str,16))
  assert set(calls)==targets and len(calls)==8
  assert image_bytes(pe,at+0x7dc1dd-0x7db9c8,4)==bytes.fromhex('8bde03db')
  result[label]={'frame_bytes':180,'unreferenced_word':[-36,-32],'direct_ebp_accesses':len(uses),'unique_ebp_fields':sorted(set(uses)),'escaped_ebp_addresses':sorted(set(escaped)),'nested_calls':len(calls),'caller_pops_parent_frame':True,'xy_lane_bytes':8,'owning_point_bytes':16,'cached_lane_index_scale':2}
 assert result['compiled']==result['native']
 return result|{'scope':'Existing full-body proof owns all code/finally bytes. EBP memory accesses and conservative16-byte LEA spans do not overlap the reserved word. Whole-frame arguments go to the already proved helpers (captured offsets through-0x18) or unchanged generic SEH. The uninitialized word is an observed frame-layout constraint, not filler operations or an owning data object. The XY lane view is read-only by use and never allocated or freed.'}

def frame_negative_checks(c,n,names):
 import capstone
 at=names['C3RouteSmoothing.TPlanner.Smooth'];md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True
 ins=list(md.disasm(image_bytes(c,at,3013),at));lea=next(i for i in ins if i.mnemonic=='lea'and any(o.type==capstone.x86.X86_OP_MEM and o.mem.base==capstone.x86.X86_REG_EBP and o.mem.disp==-0x54 for o in i.operands))
 variants=[('changed_frame_width',at+5,0x50),('changed_captured_mode_slot',at+19,0xE8),('changed_lane_scale',at+0x7dc1e0-0x7db9c8,0xF3),('escaped_reserved_word',lea.address+lea.disp_offset,0xDC)]
 checks=[]
 for label,address,value in variants:
  data=bytearray(c.__data__);offset=c.get_offset_from_rva(address-c.OPTIONAL_HEADER.ImageBase);assert data[offset]!=value;data[offset]=value
  try:frame_contract(load_pe(bytes(data)),n,names)
  except(AssertionError,ValueError):checks.append({'case':label,'rejected':True})
  else:raise AssertionError('Accepted malformed smoothing frame '+label)
 return checks
