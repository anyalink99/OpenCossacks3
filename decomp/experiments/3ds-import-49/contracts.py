"""Real class/VMT/frame contracts; borrowed owner prefix is never installed."""
import json,struct
from address_link import image_bytes,sha
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]
def initial_bytes(pe,at,width):
 rva=at-pe.OPTIONAL_HEADER.ImageBase
 for section in pe.sections:
  if section.VirtualAddress+section.SizeOfRawData<=rva and rva+width<=section.VirtualAddress+section.Misc_VirtualSize:
   return b'\0'*width
 return image_bytes(pe,at,width)
NATIVE={'TImportDataFile':(0x4c3060,12,[8]),'TImportVectorFile':(0x4f6b7c,20,[]),'TOSW3DSVectorFile':(0x54ef64,20,[]),'TImportMesh':(0x4f5fd4,96,[]),'TImportGroup':(0x4f6708,36,[]),'TImportNormalizer':(0x4a89f8,40,[])}

def metadata(build,c,n,names,bindings,rows):
 result=[]
 for cls,(nv,size,managed)in NATIVE.items():
  cv,=build.meta.vmts(c,cls)
  assert u32(c,cv-40)==u32(n,nv-40)==size
  assert build.meta.managed(c,cv,size)==managed
  if cls in ['TImportDataFile','TImportVectorFile','TOSW3DSVectorFile']:assert build.meta.managed(n,nv,size)==managed
  result.append({'source_class':cls,'native_vmt':nv,'instance_size':size,'source_own_managed_offsets':managed})
 child,=build.meta.vmts(c,'TOSW3DSVectorFile');parent,=build.meta.vmts(c,'TImportVectorFile');data,=build.meta.vmts(c,'TImportDataFile')
 owner,=build.meta.vmts(c,'TImportOwner');assert u32(c,owner-40)==200
 assert u32(c,u32(c,child-36))==parent and u32(c,u32(c,parent-36))==data
 assert u32(n,u32(n,0x54ef64-36))==0x4f6b7c and u32(n,u32(n,0x4f6b7c-36))==0x4c3060
 slots=[]
 for offset,key,va in [(0x10,'C3Import3DS.TOSW3DSVectorFile.Capabilities',0x54efd8),(0x20,'C3Import3DS.TOSW3DSVectorFile.LoadFromStream',0x54f314)]:
  assert u32(c,child+offset)==names[key]and u32(n,0x54ef64+offset)==va
  slots.append({'offset':offset,'symbol':key,'native_va':va})
 row=next(q for q in rows if q['va']==0x54f314);duplicate=next(q for q in rows if q['va']==0x54f230)
 prefix=bytes.fromhex('558bec81c474ffffff53565733c9898d74ffffff8955e88945fc33c05568')
 for raw in [bytes.fromhex(row['code']),bytes.fromhex(row['native'])]:
  assert raw.startswith(prefix)
  assert raw.count(bytes.fromhex('ff92bc000000'))==1 and raw.count(bytes.fromhex('ff524c'))==1
 for graph in [row['graph'],row['native_graph']]:
  assert graph['profile']==build.import_bounds.PROFILE and len(graph['frames'])==2 and len(graph['fs_instructions'])==6
  assert graph['frames'][0]['registration']<graph['frames'][1]['registration']<graph['frames'][1]['continuation']<=graph['frames'][0]['unlink']
 for raw in [bytes.fromhex(duplicate['code']),bytes.fromhex(duplicate['native'])]:assert raw.startswith(bytes.fromhex('558bec83c4f45356578bf08b7d0883c7ec'))
 imports=[]
 for label,key,slot,data,width in [('NullVector','C3MeshSlots.NullVector',0x8fc308,0x8f4a98,12),('MaterialPolicy','C3ImportSlots.vGLVectorFileObjectsAllocateMaterials',0x8fbee8,0x8f5c68,1)]:
  source_slot=names['C3Import3DS.Import_'+label];assert u32(c,source_slot)==names[key]and u32(n,slot)==data
  expected=b'\0'*12 if width==12 else b'\1';assert initial_bytes(c,names[key],width)==image_bytes(n,data,width)==expected
  imports.append({'name':label,'native_slot':slot,'native_data':data,'width':width,'hex':expected.hex()})
 return {'classes':result,'installed_virtual_slots':slots,'inherited_parent_chain_matched':True,'source_VMTs_installed':False,'imported_data':imports,'owner_prefix':{'borrowed_bytes':200,'mesh_getter_virtual_offset':188,'normalizer_virtual_offset':76,'owning_native_allocation_or_copy_authority':False},'frame':{'stack_bytes':140,'Self':-4,'smooth_indices':-8,'marker':-12,'mesh':-16,'vertex_count':-20,'stream':-24,'managed_result_temporary':-140,'source_native_captured_offsets_proved_by_complete_bytes':True,'two_nested_ordinary_finally_frames':True},'scope':'Only the three selected bodies are installed. Native factories, VMTs, managed descriptors, material typed-except helper, allocator, bit services and extraction services remain original. Source factory/owner/material implementations are explicit uninstalled CPU models.'}

def boundaries(build,c,n,names,bindings,rows,index):
 expected=json.loads((build.EXP/'retained-native.json').read_bytes())['spans']
 for q in expected:
  assert q['source_credit']is False
  assert sha(image_bytes(n,q['start'],q['size']))==q['sha256'],q['name']
 return expected
