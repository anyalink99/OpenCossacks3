"""Native borrowed views, array RTTI and retained ABI evidence; no source credit."""
import importlib.util,json,struct,subprocess,sys
from pathlib import Path
from address_link import image_bytes,sha,relocation_types
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
# Published source epoch; maintenance d5 changes only verifier routing, not VAs.
BASELINE='4b5a4a90d6080c69a16f4e0d97fcf76a39efe113'
spec=importlib.util.spec_from_file_location('_child42_vmt',EXP.parent/'save-replay-18/metadata_contract.py')
vmt=importlib.util.module_from_spec(spec);spec.loader.exec_module(vmt)
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]

VIEWS=[('TObjectWriter',428,0x7c3160,440),('TGroupView',4,0x7af5e8,432),('TPlayerView',4,0x789980,128),('TRenderView',4,0x81ec58,128)]

def ansi(pe,at):
 assert u32(pe,at-8)==0xFFFFFFFF
 length=u32(pe,at-4);assert length<256
 return image_bytes(pe,at,length).decode('ascii')

def metadata(c,n,names):
 rel=relocation_types(c);native_rel=relocation_types(n);rows=[]
 for cls,prefix,slot,full in VIEWS:
  cv,=vmt.vmts(c,cls);nv=u32(n,slot)
  assert native_rel.get(slot)==3 and nv==slot+76 and u32(n,nv-76)==nv
  assert u32(c,cv-40)==prefix and u32(n,nv-40)==full and prefix<=full
  assert vmt.managed(c,cv,prefix)==[]
  assert names['C3ObjectWriter.Native'+cls+'ClassRef']==cv-76
  rows.append({'source_class':cls,'source_vmt':cv,'prefix_size':prefix,'native_class_ref_slot':slot,'native_vmt':nv,'native_full_size':full,'source_managed_offsets':[],'source_VMT_installed':False,'owning_native_type':False})
 for cls,size,fields in [('TCameraCollection',24,[]),('TModelView',248,[]),('TModelDefinition',256,[]),('TParameters',60,[]),('TSelection',40,[]),('TLoadConfig',44,[]),('TDecalView',172,[168]),('TSceneView',108,[]),('TSourceModel',88,[])]:
  cv,=vmt.vmts(c,cls);assert u32(c,cv-40)==size and vmt.managed(c,cv,size)==fields
  rows.append({'source_class':cls,'source_vmt':cv,'prefix_size':size,'source_managed_offsets':fields,'native_full_extent_claimed':False,'source_VMT_installed':False,'owning_native_type':False})
 collection,=vmt.vmts(c,'TCameraCollection');base,=vmt.vmts(c,'TCollection')
 assert u32(c,u32(c,collection-36))==base and rel.get(collection-36)==3
 assert u32(c,base-40)==u32(n,0x42272c-40)==24
 assert vmt.managed(c,base,24)==vmt.managed(n,0x42272c,24)==[20]
 getter=names['C3ObjectWriter.ReferenceTagsAddress'];raw=image_bytes(c,getter,6);assert raw[0]==0xa1 and raw[5]==0xc3
 slot=struct.unpack('<I',raw[1:5])[0];assert names['C3ObjectWriter.ImportReferenceTags']==slot and rel.get(getter+1)==3 and rel.get(slot)==3
 assert u32(c,slot)==names['C3GraphNames.ReferenceTags']
 table=u32(n,0x8fc4f0);assert native_rel.get(0x8fc4f0)==3
 tags=[]
 for i in range(7):
  assert native_rel.get(table+i*4)==3;tags.append(ansi(n,u32(n,table+i*4)))
 return {'views':rows,'collection_base':{'compiled_vmt':base,'native_vmt':0x42272c,'instance_size':24,'inherited_managed_offsets':[20],'lifetime':'Owned fixtures use real TCollection storage and owning proxy items; native collection ownership remains engine-controlled.'},'reference_tags':{'compiled_import_slot':slot,'native_slot':0x8fc4f0,'native_table':table,'labels':tags,'width':28,'sha256':sha(image_bytes(n,table,28)),'source_credit':False},'scalar_contracts':{'time_delta':'Double8 from scene source offset50 minus object offset148','vectors':'three Single4 values','Fast':'full Integer32 forwarded unchanged','source_metadata_installed':False},'source_credit':False}

def runtime_spans(c,n,names,entries,rows,bindings):
 sys.path.insert(0,str(EXP.parent/'save-replay-01'));from runtime_identity import normalized
 used={q['compiled_target']for row in rows for q in row['patches']};result=[]
 for name,at in sorted(names.items()):
  if at not in used or not(name.startswith('System.@')or name.startswith('Classes.TCollection.')):continue
  assert at in bindings,name
  va=bindings[at];upper=min(q['address']for q in entries if q['segment']==1 and q['address']>at)
  code=image_bytes(c,at,upper-at);raw=image_bytes(n,va,len(code));assert normalized(c,code,at)==normalized(n,raw,va),name
  result.append({'symbol':name,'compiled_va':at,'native_va':va,'size':len(code),'compiled_sha256':sha(code),'native_sha256':sha(raw),'source_credit':False})
 assert {'System.@HandleFinally','System.@IsClass','Classes.TCollection.Clear','Classes.TCollection.GetCount'}<={q['symbol']for q in result}
 return result

def preimages(n,index,rows,names,bindings,spans):
 accepted=json.loads(subprocess.check_output(['git','cat-file','blob',BASELINE+':recovery/accepted.json'],cwd=ROOT))
 accepted={q['va']for q in accepted['functions']};used={q['compiled_target']for row in rows for q in row['patches']};own={q['va']for q in rows};bytarget={}
 for name,at in sorted(names.items()):
  if at in used and at in bindings:bytarget.setdefault(bindings[at],[]).append(name)
 result=[]
 for va,aliases in sorted(bytarget.items()):
  if va in own:continue
  stock=next((s for s in spans if s['native_va']==va),None)
  if stock:result.append({'va':va,'symbols':aliases,'kind':'complete_verified_stock_runtime_span','width':stock['size'],'sha256':stock['native_sha256'],'source_credit':False});continue
  if va in [0x7c3160,0x7af5e8,0x789980,0x81ec58,0x8fc4f0]:
   result.append({'va':va,'symbols':aliases,'kind':'verified_native_metadata_or_global_slot','width':4,'sha256':sha(image_bytes(n,va,4)),'source_credit':False});continue
  chunks=index['ranges'][str(va)]['chunks'];result.append({'va':va,'symbols':aliases,'kind':'previous_accepted_source'if va in accepted else'retained_native_index_inventory','chunks':chunks,'indexed_bytes':sum(q['end']-q['start']for q in chunks),'sha256':sha(b''.join(image_bytes(n,q['start'],q['end']-q['start'])for q in chunks)),'source_credit':False})
 return result
