"""Pinned native service bodies and captured-frame ABI; no source credit."""
from address_link import image_bytes,sha,load_pe
PINS={4431852: {'chunks': [{'start': 4431852, 'end': 4431893}], 'sha256': 'ad6150abe7a5c9f2c5924b21fda8134abd9f5e32473b89d57d9e0832187c6cda'}, 4432116: {'chunks': [{'start': 4432116, 'end': 4432157}], 'sha256': '07874d9242bcdf8e98cc88d4972cfcc91cf3e0456c3eaa3bbef0d1e035ddb369'}, 4858180: {'chunks': [{'start': 4858180, 'end': 4858204}], 'sha256': '8d64257d15a82eca1a172b498f1710ffe1d078baadbee57047cf34ef1218d490'}, 4862460: {'chunks': [{'start': 4862460, 'end': 4862481}], 'sha256': 'cde44da38ef7f7232c27f2d09b5c6ddd84fe1ab81ba41c052260ed322c602c8f'}, 5309408: {'chunks': [{'start': 5309408, 'end': 5309457}], 'sha256': '2efcc96368eaa0f6c6bb1586be7c34d8dbd0093e2167a8e4e531ba3d8cd71341'}, 8201164: {'chunks': [{'start': 8201164, 'end': 8201173}], 'sha256': 'f33c9c66267664b606005d33ee119236f60ae58818e843563cfc4182840281e1'}, 8201176: {'chunks': [{'start': 8201176, 'end': 8201220}], 'sha256': 'ec067f1c17f053ba1032ae21b255d0378b047c133bbb4426dcb7440cecf08369'}, 8229748: {'chunks': [{'start': 8229748, 'end': 8229831}], 'sha256': '4003171da3dec02e1c4e155cd0dc3a20beb4ee627acf5216e03749437ccb210a'}, 8237508: {'chunks': [{'start': 8237508, 'end': 8237538}], 'sha256': '94d1e263530c3b7da73f26f63dc38e3fa4600ce4e0e0cd7f63db153293f709f6'}, 8238184: {'chunks': [{'start': 8238184, 'end': 8238299}], 'sha256': 'a400e1f4621ea09d3b3b33faa80cbb1256ce5bd95afc68ebbb3255e7d0fa7419'}, 8239560: {'chunks': [{'start': 8239560, 'end': 8242556}], 'sha256': 'a3c14779b37f2738f55c47c7db3f15ae4e74e4fce9994503ee22012538253cab'}, 8261004: {'chunks': [{'start': 8261004, 'end': 8271048}], 'sha256': '584af4768f58812c9831a7d0a170a9e0010cdf8300ca0773c4a6eea4657d9fdf'}, 8693156: {'chunks': [{'start': 8693156, 'end': 8693718}], 'sha256': 'aff1d3d841b5ac452cfae2739ee93d508a991380d7a88f6afac1ad514784e188'}, 8693720: {'chunks': [{'start': 8693720, 'end': 8693807}, {'start': 8693839, 'end': 8693941}, {'start': 8693973, 'end': 8694064}], 'sha256': '048f1c1bcda22a064e5f79a76f8b1ce73bc27459332523799d1ff20345bee579'}, 8694104: {'chunks': [{'start': 8694104, 'end': 8694358}, {'start': 8694390, 'end': 8694515}, {'start': 8694547, 'end': 8695707}, {'start': 8695739, 'end': 8695838}, {'start': 8695870, 'end': 8696010}], 'sha256': '1e69fc402a55ae8b5f6e9c0f4bc79ac8dc951a97656d2be663c409fc7d1c3af3'}, 8981800: {'chunks': [{'start': 8981800, 'end': 8981810}], 'sha256': 'ae5ca9d3a49b9d361e9bbab29c0588613c2369b77a572bcac76e995ca38d218c'}, 9035568: {'chunks': [{'start': 9035568, 'end': 9035575}], 'sha256': '6ab203347fa10080365e794e7807481ee93e9e5f590e3ebaae3633cc7872712e'}}
def check(n,index):
 rows=[]
 for va,pin in PINS.items():
  assert index['ranges'][str(va)]['chunks']==pin['chunks']
  raw=b''.join(image_bytes(n,q['start'],q['end']-q['start'])for q in pin['chunks']);assert sha(raw)==pin['sha256']
  rows.append({'native_va':va,'native_chunks':pin['chunks'],'indexed_bytes':len(raw),'native_sha256':sha(raw),'source_credit':False})
 return {'complete_owned_native_spans':rows,'contracts':[
 'Two nested helpers retain a parent-frame pointer pushed by the caller and popped by the caller. Parent slots: Points reference -4, clip scratch X -8/Y -12, Self -16, mode -20, compaction high -24. NextEnabled takes index EAX; Advance takes array reference EAX, index reference EDX and vector reference ECX. The native smoothing caller remains pinned and unmodified.',
 'MakeVector uses hidden result EAX and three Single stack arguments; VectorLength and planar distance return Single in x87; IsNaN takes Single stack4, returns AL, ret4. Floor takes Extended stack12, returns EAX, ret12. CPU finite inputs model these boundaries explicitly.',
 'Grid conversion takes parent EAX, vector EDX and packed output ECX. Odd dimension conversion is floor(2*coordinate)+dimension div2. Helper cell queries instead use floor(2*coordinate+dimension/2), preserving the original distinction.',
 'Predicate takes context EAX, X EDX, Y ECX, returns AL. Snap takes context EAX, vector EDX, result ECX, mask stack4 and ret4. Clip takes Self EAX, mode EDX, near-X pointer ECX, four Single stack coordinates and three output pointers, returns AL and ret28. Relocation uses far outputs even when Clip returns False.',
 'List count +12/Get EDX; worker graphic +68 and movement +204; graphic position +28, movement position +16 and explicit flag +28. These are borrowed field prefixes, not owning native allocations. Model classes are fixture-only and are never installed.',
 'PlanDefault forwards OtherIndex, OtherValue and flag6 to retained Plan, Self EAX/mode EDX/context ECX/flag stack4, ret4. Full planner and smoothing remain native and earn no source credit.'
 ]}
def frame_contract(c,n,names):
 import capstone
 md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
 host=names['C3RoutePlanner.TPlanner.HelperHost']
 source=list(md.disasm(image_bytes(c,host,37),host))
 native=list(md.disasm(image_bytes(n,0x7db9c8,2996),0x7db9c8))
 stores=[('mov','dword ptr [ebp - 0x14], ecx'),('mov','dword ptr [ebp - 4], edx'),('mov','dword ptr [ebp - 0x10], eax')]
 for seq in [source,native]:
  actual=[(i.mnemonic,i.op_str)for i in seq]
  for store in stores:assert store in actual
 assert source[2].mnemonic=='add'and source[2].op_str=='esp, -0x18'
 def calls(seq,targets):
  found=[]
  for k,i in enumerate(seq):
   if i.mnemonic!='call'or not i.op_str.startswith('0x')or int(i.op_str,16)not in targets:continue
   assert seq[k+1].mnemonic=='pop'and seq[k+1].op_str=='ecx'
   pushes=[q for q in seq[:k]if q.mnemonic=='push'];assert pushes[-1].op_str=='ebp'
   found.append(int(i.op_str,16))
  return found
 assert calls(source,{names['C3RoutePlanner.Advance']})==[names['C3RoutePlanner.Advance']]
 actual=calls(native,{0x7db764,0x7db7a8});assert set(actual)=={0x7db764,0x7db7a8}
 return {'parent_slots':{'points':-4,'scratch_x':-8,'scratch_y':-12,'self':-16,'mode':-20,'high':-24},'source_host_stack_bytes':24,'source_host_installed':False,'native_caller_helper_calls':len(actual),'caller_pops_parent_frame':True}

def frame_negative_checks(c,n,names):
 data=bytearray(c.__data__);at=names['C3RoutePlanner.TPlanner.HelperHost']+8
 offset=c.get_offset_from_rva(at-c.OPTIONAL_HEADER.ImageBase);assert data[offset]==0xEC
 data[offset]=0xE8
 try:frame_contract(load_pe(bytes(data)),n,names)
 except(AssertionError,ValueError):return [{'case':'changed_captured_mode_slot','rejected':True}]
 raise AssertionError('Accepted changed captured frame')

def negative_checks(n,index):
 checks=[]
 for at in sorted(PINS):
  data=bytearray(n.__data__);offset=n.get_offset_from_rva(at-n.OPTIONAL_HEADER.ImageBase);data[offset]^=1;bad=load_pe(bytes(data))
  try:check(bad,index)
  except(AssertionError,ValueError):checks.append({'case':'native_entry_%08X'%at,'rejected':True})
  else:raise AssertionError('Accepted changed native service')
 return checks
