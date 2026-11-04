"""Real compiler/native class layouts, imported slots and retained frame boundary."""
import struct
from address_link import image_bytes,sha,relocation_types
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]

def metadata(build,c,n,names,bindings,rows):
 classes=[]
 for source,native,size in [('TPersistentObject','TPersistentObject',8),('TPersistentObjectList','TPersistentObjectList',28),('TBaseList','TBaseList',36),('TAffineVectorList','TAffineVectorList',40),('TTexPointList','TTexPointList',40),('TVectorList','TVectorList',40),('TFaceGroup','TFaceGroup',28),('TFaceGroups','TFaceGroups',32),('TBaseMeshObject','TBaseMeshObject',48),('TMeshObject','TMeshObject',96),('TMeshObjectList','TMeshObjectList',44)]:
  cvset=build.meta.vmts(c,source);nvset=build.meta.vmts(n,native);assert len(cvset)==len(nvset)==1,(source,cvset,nvset)
  cv,=cvset;nv,=nvset
  assert u32(c,cv-40)==u32(n,nv-40)==size,(source,size)
  classes.append({'source_type':source,'native_type':native,'source_size':size,'native_size':size,'native_vmt':nv})
 cv,=build.meta.vmts(c,'TBaseMeshObject');nv,=build.meta.vmts(n,'TBaseMeshObject')
 cp,=build.meta.vmts(c,'TPersistentObject');np,=build.meta.vmts(n,'TPersistentObject')
 assert u32(c,u32(c,cv-36))==cp and u32(n,u32(n,nv-36))==np
 cm,=build.meta.vmts(c,'TMeshObject');nm,=build.meta.vmts(n,'TMeshObject')
 assert u32(c,u32(c,cm-36))==cv and u32(n,u32(n,nm-36))==nv
 assert build.meta.managed(c,cv,48)==build.meta.managed(n,nv,48)
 assert build.meta.managed(c,cm,96)==build.meta.managed(n,nm,96)
 # Every installed virtual binding is checked at its real slot, including
 # inherited entries. Source VMTs and interface pointers are never installed.
 native_meta=__import__('json').loads((build.D/'reference/delphi_metadata.json').read_bytes())
 bynative={q['va']:q for q in rows};slots=[]
 for label in ['TBaseMeshObject','TMeshObject','TMeshObjectList']:
  sc,=build.meta.vmts(c,label);nc=next(q for q in native_meta['classes']if q['name']==label)
  for v in nc['virtual_methods']:
   va=v['address'];off=v['offset']
   if va not in bynative:continue
   assert u32(c,sc+off)==bynative[va]['compiled_va']and u32(n,nc['vmt']+off)==va
   slots.append({'class':label,'offset':off,'installed_native_va':va,'symbol':bynative[va]['symbol']})
 assert len(slots)==20
 imports=[]
 for key,va in sorted(build._binding_names.items()):
  if not key.startswith('C3MeshGeometry.Import'):continue
  at=names[key];assert relocation_types(c).get(at)==relocation_types(n).get(va)==3
  target=u32(c,at);expected_name='C3MeshSlots.NullVector'if key.endswith('NullVector')else 'C3MeshGL.'+key.split('Import_',1)[1]
  assert target==names[expected_name]
  imports.append({'symbol':key,'native_slot':va,'native_slot_sha256':sha(image_bytes(n,va,4)),'source_variable':expected_name,'width':12 if key.endswith('NullVector')else(1 if '.Import_GL_'in key else 4)})
 assert len(imports)==10
 assert image_bytes(n,u32(n,0x8fc308),12)==bytes(12)
 zero=names['C3MeshSlots.NullVector']-c.OPTIONAL_HEADER.ImageBase;section=c.get_section_by_rva(zero)
 assert section.Name==b'BSS\x00\x00\x00\x00\x00'and section.Characteristics==0xc0000000 and section.SizeOfRawData==0
 assert section.VirtualAddress<=zero and zero+12<=section.VirtualAddress+section.Misc_VirtualSize
 # This is a live external class-registration slot, initially nil. It is not
 # evidence identifying or recovering an external skeleton class implementation.
 ext,=build.meta.vmts(c,'TExternalSkeletonMesh');assert u32(c,ext-76)==ext and u32(n,0x8f20b8)==0
 assert bindings[ext-76]==0x8f20b8
 return {'classes':classes,'installed_virtual_slots':slots,'managed_base_fields':build.meta.managed(c,cv,48),'imports':imports,'external_skeleton_class_slot':{'address':0x8f20b8,'baseline_value':0,'meaning':'Dynamic native class registration boundary; no native skeleton type/lifetime recovery claimed'},'native_fields':{'base':{'name':[8,4],'vertices':[12,4],'normals':[16,4],'visible':[20,1],'cached_min':[24,12],'cached_max':[36,12]},'mesh':{'owner':[48,4],'texcoords':[52,4],'lightmap':[56,4],'colors':[60,4],'facegroups':[64,4],'mode':[68,1],'options':[69,1],'arrays_declared':[70,1],'lightmap_enabled':[71,1],'last_lightmap':[72,4],'extra_uv_lists':[76,4],'primary_uv':[80,4],'secondary_uv':[84,4],'mapping_cache':[88,4],'native_flag':[92,1]},'list':{'owner':[28,4],'unknown20':[32,4],'morph_count_cache':[36,4],'expanded_vertex_buffer':[40,4]},'render_context':{'material_library':[76,4],'draw_state':[96,1],'ignore_materials':[258,1]}},'source_vmts_installed':False,'scope':'Native object allocation and virtual dispatch keep the original VMTs. Carrier object/interface-slot models authorize owned fixtures only, not native owning-record allocation/copy/finalization.'}

def boundaries(build,c,n,names,bindings,rows,index):
 # Full immutable baseline + every retained code/index span. These are native
 # boundaries, never claimed as recovered source or natural behavior tests.
 results=[];owned={q['va']for q in rows}
 for key,va in sorted(build._binding_names.items()):
  if key not in names or va in owned:continue
  spec=index['ranges'].get(str(va))
  if spec:
   spans=[[s['start'],s['end']]for s in spec['chunks']]
   results.append({'symbol':key,'native_va':va,'kind':'retained_indexed_code','spans':[{'start':a,'end':b,'sha256':sha(image_bytes(n,a,b-a))}for a,b in spans],'source_credit':False})
  else:results.append({'symbol':key,'native_va':va,'kind':'retained_address_preimage','size':4,'sha256':sha(image_bytes(n,va,4)),'source_credit':False})
 helper=0x4f7554;raw=image_bytes(n,helper,104);ins=list(build.p.decode(raw,helper))
 assert raw[:9]==bytes.fromhex('558bec5153568955fc')and raw[-7:]==bytes.fromhex('8bc35e5b595dc3')
 calls=[i.operands[0].imm for i in ins if i.mnemonic=='call'];assert calls==[0x4aa618,0x4a9c10,0x4aa664,0x4a23f8]
 parent=next(q for q in rows if q['va']==0x4f75bc);assert bytes.fromhex(parent['code'])[:6]==bytes.fromhex('558bec83c4bc')
 helper_at=names['C3MeshGeometry.TranslateNewNormal'];instructions=list(build.p.decode(bytes.fromhex(parent['code']),parent['compiled_va']))
 sites=[j for j,i in enumerate(instructions)if i.mnemonic=='call'and i.operands[0].imm==helper_at]
 assert len(sites)==6
 for at in sites:
  assert bytes(instructions[at-5].bytes)==b'\x55'
  assert instructions[at-2].mnemonic=='call'and bindings[instructions[at-2].operands[0].imm]==0x4aa618
  assert bytes(instructions[at-1].bytes)==bytes.fromhex('8d55e0')
 return {'bindings':results,'captured_native_normal_helper':{'native_va':helper,'native_size':104,'native_sha256':sha(raw),'source_fixture_model_installed':False,'source_credit':False,'caller':parent['va'],'calls':6,'parent_frame_size':68,'parent_slots':{'new_normal_index_map':-4,'normal_base_count':-8,'self':-12},'entry_abi':{'vertex_index':'EAX','delta_pointer':'EDX','parent_ebp':'stack+4'},'scope':'Complete parent body is exact; each static link pushes the same parent EBP. Retained full native helper and its capture offsets remain pinned. Editing the uninstalled helper model is unsupported.'}}
