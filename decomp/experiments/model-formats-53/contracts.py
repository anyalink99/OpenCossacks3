"""Complete source/native class sizes, managed schemas and virtual bindings."""
import json,struct
from address_link import image_bytes,relocation_types,sha
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]
EXTRA=[('TLWOVectorFile','TOSWLWOVectorFile'),('TModelVectorList','TAffineVectorList'),('TModelIndices','TIntegerList'),('TModelBaseMesh','TBaseMeshObject'),('TModelMesh','TMeshObject'),('TModelNormalFaceGroup','TFGVertexNormalTexIndexList'),('TOBJVectorFile','TOSWOBJVectorFile'),('TMTLFile','TOSWMTLFile'),('EGLOBJFileError','EGLOBJFileError')]
def managed(build,pe,vmt,size):
 result=[];seen=set()
 while vmt:
  assert vmt not in seen and len(seen)<20;seen.add(vmt);init=u32(pe,vmt-64)
  if init:
   assert relocation_types(pe).get(vmt-64)==3 and image_bytes(pe,init,2)==b'\x0e\0'
   width,count=struct.unpack('<II',image_bytes(pe,init+2,8));assert width==0 and count<=16
   for i in range(count):
    at=init+10+8*i;assert relocation_types(pe).get(at)==3
    slot=u32(pe,at);offset=u32(pe,at+4);assert 4<=offset and offset+4<=size
    result.append(dict(offset=offset,structure=build.rtti53.schema(pe,slot)))
  parent=u32(pe,vmt-36);vmt=u32(pe,parent)if parent else 0
 assert len({q['offset']for q in result})==len(result)
 return sorted(result,key=lambda q:q['offset'])
def metadata(build,c,n,names,bindings,rows,constants):
 md=json.loads((build.D/'reference/delphi_metadata.json').read_bytes());classes=json.loads((build.EXP/'classes.json').read_bytes())
 pairs=[(x,x)for x in classes]+EXTRA;owned={q['va']:q for q in rows};result=[];slots=[]
 for source,native in pairs:
  cv,=build.meta.vmts(c,source);nv,=build.meta.vmts(n,native);cl=next(q for q in md['classes']if q['name']==native)
  size=u32(c,cv-40);assert size==u32(n,nv-40)==cl['size']
  a=managed(build,c,cv,size);z=managed(build,n,nv,size);assert a==z,(source,a,z)
  cp=u32(c,cv-36);np=u32(n,nv-36)
  assert bool(cp)==bool(np)
  if cp:
   widths=(u32(c,u32(c,cp)-40),u32(n,u32(n,np)-40))
   if source=='TModelIndices':assert widths==(40,36),'Explicit CPU-only capacity adapter; no native model VMT installed'
   else:assert widths[0]==widths[1],(source,widths)
  result.append(dict(source=source,native=native,native_vmt=nv,size=size,managed_fields=a))
  for q in cl['virtual_methods']+[dict(offset=-4,address=u32(n,nv-4))]:
   if q['address']in owned:
    row=owned[q['address']];assert u32(c,cv+q['offset'])==row['compiled_va']
    slots.append(dict(source=source,offset=q['offset'],symbol=row['symbol'],native_va=row['va']))
 for q in constants:
  a,z=q['compiled_va'],q['native_va'];value=bytes.fromhex(q['hex'])
  if 'compiled_pointee'in q:
   assert relocation_types(c).get(a)==relocation_types(n).get(z)==3
   assert u32(c,a)==q['compiled_pointee']and u32(n,z)==q['native_pointee'];a,z=q['compiled_pointee'],q['native_pointee']
  assert image_bytes(c,a,len(value))==image_bytes(n,z,len(value))==value
 return dict(classes=result,selected_virtual_slots=slots,source_VMTs_or_ABI_models_installed=False,fields={'LWO_importer':{'object_file':20,'points':24},'OBJ_lexer':{'stream':20,'buffer':24,'line':28,'line_number':32,'eof':36,'buffer_position':40},'normal_face_group':{'normal_indices':36,'texture_indices':40}})
def boundaries(build,n,index,rows):
 owned={q['va']for q in rows};targets={p['native_target']for q in rows for p in q['patches']if p['relative']and p['native_target']not in owned and not q['va']<=p['native_target']<q['va']+q['size']}
 return [dict(native_va=at,source_credit=False,chunks=[dict(start=x['start'],end=x['end'],sha256=sha(image_bytes(n,x['start'],x['end']-x['start'])))for x in index['ranges'].get(str(at),{}).get('chunks',[])])for at in sorted(targets)]
