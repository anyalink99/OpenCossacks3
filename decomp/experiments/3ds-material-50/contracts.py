"""Source/native layout, managed data, captured-frame and resource contracts."""
import struct
from address_link import image_bytes,resource_string_identity,relocation_types,sha
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]
NATIVE={'TMaterialUpdateable':(0x890110,24,[]),'TMaterialColor':(0x4e6cf0,44,[]),'TMaterialFace':(0x4e869c,44,[]),'TMaterialImage':(0x4e6f54,40,[]),'TMaterialTexture':(0x4e7ea8,224,[]),'TSurfaceMaterial':(0x4e8ac4,76,[40,60]),'TLibraryMaterial':(0x4e8dcc,132,[16,104]),'TLibraryMaterials':(0x4e8ff8,28,[]),'ETexture':(0x4e9230,12,[]),'TMipmapView':(0x4e7d90,24,[])}
def metadata(build,c,n,names,bindings,rows):
 classes=[]
 for cls,(nv,size,managed)in NATIVE.items():
  cv,=build.meta.vmts(c,cls)
  assert u32(c,cv-40)==u32(n,nv-40)==size,(cls,u32(c,cv-40),u32(n,nv-40),size)
  assert build.meta.managed(c,cv,size)==build.meta.managed(n,nv,size)==managed,cls
  classes.append({'class':cls,'native_vmt':nv,'size':size,'own_managed_offsets':managed})
 for cls,size in [('TMaterialMeshView',200),('TMaterialLibraryView',56)]:
  cv,=build.meta.vmts(c,cls);assert u32(c,cv-40)==size
 e,=build.meta.vmts(c,'ETexture');exception,=build.meta.vmts(c,'Exception')
 assert u32(c,u32(c,e-36))==exception and u32(c,e-40)==u32(c,exception-40)==12
 q=next(q for q in rows if q['va']==0x54efe4)
 assert q['graph']['instructions']==q['native_graph']['instructions']
 for raw in [bytes.fromhex(q['code']),bytes.fromhex(q['native'])]:
  assert raw[:19]==bytes.fromhex('558bec83c4d453565733db895dd4894dfc8bfa')
  assert raw[42:48]==bytes.fromhex('8b45088b40fc')
  assert raw[431:437]==bytes.fromhex('8b45088b40fc')
  assert raw[494:497]==bytes.fromhex('8d45d4')
 # The existing installed parent stores Self at EBP-4. The new wrapper is
 # fixture-only, and must produce the same hidden captured-frame contract.
 host=names['C3Material3DS.TMaterialResolver.Resolve'];hostraw=image_bytes(c,host,48)
 assert bytes.fromhex('8945fc')in hostraw
 before=__import__('json').loads((build.D/'experiments/3ds-import-49/proof.json').read_bytes())
 parent=next(x for x in before['functions']if x['va']==0x54f314)
 assert bytes.fromhex('8945fc')in bytes.fromhex(parent['native'])[:32]
 slot=names['C3MaterialPacket.Import_InvalidChunk'];ns=0x8fcb60
 assert relocation_types(c).get(slot)==relocation_types(n).get(ns)==3
 a=resource_string_identity(c,u32(c,slot));b=resource_string_identity(n,u32(n,ns));assert a and b and a[1]==b[1] and bindings[a[0]]==b[0]
 enum_info=u32(n,0x4e7c9c);kind,length=image_bytes(n,enum_info,2)
 assert kind==3 and image_bytes(n,enum_info+2,length)==b'TOSWTextureMode'
 enum_data=enum_info+2+length
 assert image_bytes(n,enum_data,1)==b'\x01' and u32(n,enum_data+1)==0 and u32(n,enum_data+5)==3 and u32(n,enum_data+9)==0x4e7c9c
 at=enum_data+13;enum_names=[]
 for i in range(4):
  width=image_bytes(n,at,1)[0];enum_names.append(image_bytes(n,at+1,width).decode('ascii'));at+=width+1
 assert enum_names==['tmDecal','tmModulate','tmBlend','tmReplace']
 return {'classes':classes,'borrowed_views':[{'class':'TMaterialMeshView','source_extent':200,'native_extent':220,'material_library_offset':172,'ignore_missing_textures_offset':198},{'class':'TMaterialLibraryView','source_extent':56,'native_extent':84,'materials_offset':52}],
 'captured_Self_offset':-4,'hidden_parent_frame_argument':8,'managed_trim_temporary':-44,'typed_exception_table':{'count':1,'native_class_ref_slot':0x4e91e4,'native_catch_entry':0x54f193,'class_and_target_HIGHLOW':True},
 'texture_mode':{'native_type_slot':0x4e7c9c,'width':1,'minimum':0,'maximum':3,'names':enum_names,'historical_tmAdd_not_in_game_RTTI':True},
 'resource':{'native_import_slot':ns,'languages':sorted(a[1]),'texts':a[1]},'source_VMTs_and_fixture_factories_installed':False}
def boundaries(build,n,rows):
 current={q['va']for q in rows};index=build.p.inputs()[1];targets=set()
 for q in rows:
  for f in q['patches']:
   if f['relative']and f['native_target']not in current and not q['va']<=f['native_target']<q['va']+q['size']:targets.add(f['native_target'])
 spans=[]
 for at in sorted(targets):
  if str(at)in index['ranges']:
   for chunk in index['ranges'][str(at)]['chunks']:
    size=chunk['end']-chunk['start'];spans.append({'callee':at,'start':chunk['start'],'size':size,'sha256':sha(image_bytes(n,chunk['start'],size)),'source_credit':False})
 return spans
