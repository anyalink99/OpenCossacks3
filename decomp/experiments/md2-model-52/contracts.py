"""Whole class layouts, real virtual bindings and a bounded3DS frontier audit."""
import json,struct
from address_link import image_bytes,sha,relocation_types
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]
CLASSES=[('TFileMD2','TFileMD2',28,[]),('TMD2VectorFile','TOSWMD2VectorFile',20,[8]),('TMeshMorphTarget','TMeshMorphTarget',52,[8]),('TMeshMorphTargetList','TMeshMorphTargetList',32,[]),('TMorphableMeshObject','TMorphableMeshObject',100,[8]),('TMD2BaseMesh','TBaseMeshObject',48,[8]),('TMD2Mesh','TMeshObject',96,[8]),('TMD2VectorList','TAffineVectorList',40,[]),('TMD2FaceGroup','TFGIndexTexCoordList',40,[12]),('TImportVectorFile','TVectorFile',20,[8]),('TImportDataFile','TDataFile',12,[8]),('TPersistentObjectList','TPersistentObjectList',28,[])]

def managed_all(build,pe,vmt,size):
 fields=[];visited=set()
 while vmt:
  assert vmt not in visited and len(visited)<20;visited.add(vmt);fields+=build.meta.managed(pe,vmt,size)
  parent=u32(pe,vmt-36);vmt=u32(pe,parent)if parent else 0
 assert len(fields)==len(set(fields));return sorted(fields)

def metadata(build,c,n,names,bindings,rows,constants):
 result=[];pairs={};slots=[];owned={q['va']:q for q in rows}
 native_meta=json.loads((build.D/'reference/delphi_metadata.json').read_bytes())
 for source,native,size,managed in CLASSES:
  cv,=build.meta.vmts(c,source);nv,=build.meta.vmts(n,native)
  assert u32(c,cv-40)==u32(n,nv-40)==size
  assert managed_all(build,c,cv,size)==managed_all(build,n,nv,size)==managed
  pairs[source]=(cv,nv);result.append(dict(source=source,native=native,size=size,managed_offsets=managed,native_vmt=nv))
  cls=next(q for q in native_meta['classes']if q['name']==native)
  for q in cls['virtual_methods']+[{'offset':-4,'address':u32(n,nv-4)}]:
   if q['address']not in owned:continue
   row=owned[q['address']];assert u32(c,cv+q['offset'])==row['compiled_va']and u32(n,nv+q['offset'])==row['va']
   slots.append(dict(source_class=source,offset=q['offset'],native_va=row['va'],symbol=row['symbol']))
 for child,parent in [('TFileMD2','TObject'),('TMD2VectorFile','TImportVectorFile'),('TMeshMorphTarget','TMD2BaseMesh'),('TMeshMorphTargetList','TPersistentObjectList'),('TMorphableMeshObject','TMD2Mesh'),('TMD2Mesh','TMD2BaseMesh')]:
  cv,nv=pairs[child]
  if parent=='TObject':cp,=build.meta.vmts(c,parent);np,=build.meta.vmts(n,parent)
  else:cp,np=pairs[parent]
  assert u32(c,u32(c,cv-36))==cp and u32(n,u32(n,nv-36))==np
 # Explicit ancestor-call aliases are taken from this actual native parent VMT.
 cp,np=pairs['TPersistentObjectList'];assert u32(n,np-4)==bindings[names['C3MeshNative.TPersistentObjectList.Destroy']]==0x89dd4c
 assert u32(n,np+0x48)==bindings[names['C3MeshNative.TPersistentObjectList.Clear']]==0x89de2c
 for q in constants:
  assert image_bytes(c,q['compiled_va'],len(bytes.fromhex(q['hex'])))==image_bytes(n,q['native_va'],len(bytes.fromhex(q['hex'])))==bytes.fromhex(q['hex'])
 return dict(classes=result,installed_virtual_slots=slots,constants=[{k:v for k,v in q.items()if k!='compiled_va'}for q in constants],field_contracts={'reader':{'frames':[4,4],'vertices':[8,4],'triangles':[12,4],'owning_buffer':[16,4],'borrowed_indices':[20,4],'borrowed_frame_pointers':[24,4]},'morph_target_owner':[48,4],'morph_list_owner':[28,4],'morph_mesh_targets':[96,4],'wire_widths':{'header':68,'triangle':12,'vertex_index':36,'decoded_vertex':12,'frame_pointer':4}},source_VMTs_or_ABI_models_installed=False)

def frontier(build,n,index):
 rows={}
 for module in ['3ds-support-47','3ds-payload-48','3ds-import-49','3ds-material-50','3ds-mesh-51']:
  for q in json.loads((build.D/'experiments'/module/'proof.json').read_bytes())['functions']:
   if 0x547a94<=q['va']<0x54a88e:rows[q['va']]=q
 assert len(rows)==38
 spans=[];gaps=[];cursor=0x547a94
 literals={p['native_target']:p for q in rows.values()for p in q['patches']if p.get('literal_read')and p.get('access_width')==4}
 for va,q in sorted(rows.items()):
  if cursor<va:
   raw=image_bytes(n,cursor,va-cursor);pool=[]
   if len(raw)>3:
    aligned=(cursor+3)&~3;assert raw[:aligned-cursor]==bytes(aligned-cursor)and(va-aligned)%4==0
    for at in range(aligned,va,4):
     ref=literals[at];blob=image_bytes(n,at,4);assert ref['dependency']['size']==4 and ref['dependency']['sha256']==sha(blob)
     pool.append(dict(va=at,width=4,hex=blob.hex(),evidence=ref['evidence']))
   else:assert raw in [bytes.fromhex(s)for s in ['90','9090','909090','8bc0','8d4000']]+[bytes(k)for k in range(1,4)]
   gaps.append(dict(start=cursor,end=va,hex=raw.hex(),readonly_literals=pool))
  end=va+q['size'];spans.append(dict(va=va,end=end,symbol=q['symbol'],sha256=sha(image_bytes(n,va,end-va))));cursor=end
 assert cursor==0x54a88e
 entries=sorted(int(k)for k in index['ranges']if 0x547a94<=int(k)<cursor);assert entries==sorted(rows)
 return dict(schema=1,module='3ds-linked-utility-frontier',native_start=0x547a94,native_end=cursor,proved_bodies=38,spans=spans,alignment_gaps=gaps,following_metadata=[{'name':'TMaterialList','vmt':0x54a914},{'name':'TObjectList','vmt':0x54a974},{'name':'TKeyFramer','vmt':0x54a9d0}],scope='All indexed entries and all non-padding bytes in this mapped Utils3DS code block are accounted by existing complete source proofs. Historical high-level light/camera/keyframer readers are absent from this block; this is not a global completeness claim for the EXE or an index audit. Raw light/camera/track chunk decoding is already part of batch48. No new source credit.')

def boundaries(build,n,index,rows):
 owned={q['va']for q in rows};targets={p['native_target']for q in rows for p in q['patches']if p['relative']and p['native_target']not in owned and not q['va']<=p['native_target']<q['va']+q['size']}
 result=[dict(native_va=at,chunks=[dict(start=x['start'],end=x['end'],sha256=sha(image_bytes(n,x['start'],x['end']-x['start'])))for x in index['ranges'][str(at)]['chunks']],source_credit=False)for at in sorted(targets)if str(at)in index['ranges']]
 result.append(dict(native_va=0x4fb88c,size=154,sha256=sha(image_bytes(n,0x4fb88c,154)),reason='Deferred compiler register allocation mismatch; native interpolation retained; source boundary is explicitly uninstalled.',source_credit=False))
 return result
