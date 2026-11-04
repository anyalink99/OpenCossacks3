"""Native borrowed views, array RTTI and retained ABI evidence; no source credit."""
import importlib.util,json,struct,subprocess,sys
from pathlib import Path
from address_link import image_bytes,sha,relocation_types
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
# Published source epoch; maintenance d5 changes only verifier routing, not VAs.
BASELINE='4b5a4a90d6080c69a16f4e0d97fcf76a39efe113'
spec=importlib.util.spec_from_file_location('_child41_vmt',EXP.parent/'save-replay-18/metadata_contract.py')
vmt=importlib.util.module_from_spec(spec);spec.loader.exec_module(vmt)
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]

def array_shape(pe,slot,inner_width,scalar):
 rel=relocation_types(pe);result=[]
 for level in range(2):
  assert rel.get(slot)==3
  at=u32(pe,slot);kind,length=image_bytes(pe,at,2);assert kind==17
  data=at+2+length;width,element,vartype,typeinfo=struct.unpack('<IIII',image_bytes(pe,data,16))
  assert width==(4 if level==0 else inner_width)
  assert vartype==(4 if scalar else 0xFFFFFFFF)
  if scalar:
   assert rel.get(data+12)==3 and rel.get(typeinfo)==3
   assert image_bytes(pe,u32(pe,typeinfo),1)==b'\x04'
  else:assert typeinfo==0
  result.append({'level':level,'slot':slot,'type_info':at,'element_width':width,'variant_type':vartype,'managed_row':bool(element),'scalar_single':scalar})
  if level==0:assert element and rel.get(data+4)==3;slot=element
  else:assert element==0
 return result

# Source prefixes are independently checked against native class metadata.
VIEWS=[('TCollectionState',112,0x59784c,[4]),('TWaterState',172,0x73a944,[]),
 ('TDecalState',332,0x809788,[168,316,320,324,328]),('TRenderState',124,0x81eca4,[]),
 ('TTrackPointState',376,0x7d083c,[76,80,88,92,96,100,104,116,152,224,280,288]),
 ('TGUIState',256,0x867120,[252]),('TCycleState',56,0x86d94c,[32,44])]

def ansi(pe,at):
 assert u32(pe,at-8)==0xFFFFFFFF
 length=u32(pe,at-4);assert length<256
 return image_bytes(pe,at,length).decode('ascii')

def metadata(c,n,names):
 arrays=[]
 for label,slot,width,scalar in [('CellRowsTypeSlot',0x59b5ec,24,False),('VertexRowsTypeSlot',0x59b644,4,True)]:
  source=array_shape(c,names['C3ArchiveChildren.'+label],width,scalar);native=array_shape(n,slot,width,scalar)
  assert [{k:v for k,v in q.items()if k not in ['slot','type_info']}for q in source]==[{k:v for k,v in q.items()if k not in ['slot','type_info']}for q in native]
  arrays.append({'source':source,'native':native})
 catalog=json.loads((D/'reference/delphi_metadata.json').read_bytes());rows=[]
 for cls,prefix,nv,fields in VIEWS:
  cv,=vmt.vmts(c,cls);q=next(x for x in catalog['classes']if x['vmt']==nv)
  assert u32(c,cv-40)==prefix and u32(n,nv-40)==q['size'] and prefix<=q['size'],(cls,prefix,nv)
  assert vmt.managed(c,cv,prefix)==fields
  # Derived source WaterState inherits its string field from the proved parent.
  init=u32(n,nv-64);native_fields=[];native_descriptors=[]
  if init:
   assert image_bytes(n,init,2)==bytes([14,0]) and u32(n,init+2)==0
   assert relocation_types(n).get(nv-64)==3
   for i in range(u32(n,init+6)):
    field=init+10+i*8;assert relocation_types(n).get(field)==3
    slot=u32(n,field);assert relocation_types(n).get(slot)==3
    kind=image_bytes(n,u32(n,slot),1)[0];offset=u32(n,field+4)
    assert kind in [10,17]and 4<=offset<=q['size']-4
    native_descriptors.append([kind,offset])
    if kind==10:native_fields.append(offset)
  expected={0x59784c:[[10,4],[17,64],[17,68],[17,72],[17,76]],0x73a944:[[10,160]],0x809788:[[10,168],[10,316],[10,320],[10,324],[10,328]],0x81eca4:[],0x7d083c:[[10,x]for x in [76,80,88,92,96,100,104,116,152,224,280,288,332,336,340]],0x867120:[[10,252]],0x86d94c:[[10,8],[10,32],[10,36],[10,44]]}
  assert native_descriptors==expected[nv]and set(fields)<=set(native_fields)
  rows.append({'source_class':cls,'source_vmt':cv,'prefix_size':prefix,'native_class':q['name'],'native_vmt':nv,'native_full_size':q['size'],'source_managed_offsets':fields,'native_managed_offsets':native_fields,'source_VMT_installed':False,'owning_native_type':False})
 for cls,size,fields in [('TArchivePart',52,[]),('TNamedState',64,[4]),('TGlobalValue',28,[4,16]),('TScriptType',48,[]),('TScriptContext',184,[]),('TGlobalsState',8,[]),('TPointItem',24,[]),('TPointPreset',12,[8]),('TPointContext',348,[]),('TPointClock',84,[]),('TPointOwner',216,[]),('TNamedPart',20,[16]),('TDefinition',72,[]),('TNameOwner',20,[]),('TNameManager',52,[])]:
  cv,=vmt.vmts(c,cls);assert u32(c,cv-40)==size and vmt.managed(c,cv,size)==fields,(cls,u32(c,cv-40),size)
  rows.append({'source_class':cls,'source_vmt':cv,'prefix_size':size,'source_managed_offsets':fields,'native_extent_claimed':False,'source_VMT_installed':False,'owning_native_type':False})
 reader,=vmt.vmts(c,'TReader');assert names['C3ArchiveChildren.NativeReaderClassRef']==reader-76
 assert u32(n,0x4230d4)==0x423120 and u32(c,reader-40)==u32(n,0x423120-40)==124
 assert vmt.managed(c,reader,124)==vmt.managed(n,0x423120,124)==[112]
 labels=[]
 for sym,at,count in [('HAlignNames',0x8facd4,8),('VAlignNames',0x8facf4,4),('ActionNames',0x8fad60,4)]:
  values=[ansi(n,u32(n,at+i*4))for i in range(count)]
  assert len(set(values))==count
  labels.append({'symbol':'C3ProfileChildren.'+sym,'va':at,'values':values,'sha256':sha(image_bytes(n,at,count*4))})
 mode=u32(n,0x8fc560);labels.append({'symbol':'C3ProfileChildren.ModeNames','va':0x8fc560,'values':[ansi(n,u32(n,mode+i*4))for i in range(6)],'pointer_to_table':mode})
 default=u32(n,0x8fc33c);assert default!=0
 assert u32(n,0x8fc414)!=0 and u32(n,u32(n,0x8fc414))==0
 return {'views':rows,'terrain_arrays':arrays,'reader':{'native_class_slot':0x4230d4,'native_vmt':0x423120,'compiled_class_slot':reader-76,'instance_size':124,'managed_offsets':[112],'source_credit':False},'enum_tables':labels,'default_cell':{'slot':0x8fc33c,'address':default,'width':24,'sha256':sha(image_bytes(n,default,24))},'clock':{'slot':0x8fc414,'pointer_cell':u32(n,0x8fc414),'initial_cell_value':0},'callback':{'code_binding':0x7d4730,'record_bytes':8,'data':'borrowed Self','invocation_signature_claimed':False},'source_credit':False}

def runtime_spans(c,n,names,entries,rows,bindings):
 sys.path.insert(0,str(EXP.parent/'save-replay-01'));from runtime_identity import normalized
 used={q['compiled_target']for row in rows for q in row['patches']};result=[]
 for name,at in sorted(names.items()):
  if at not in used or not(name.startswith('System.@')or name.startswith('Classes.TStream.')or name in ['Classes.TFiler.Create','System.TObject.Free','System.Move','C3PointState.PointMake']):continue
  assert at in bindings,name
  va=bindings[at];upper=min(q['address']for q in entries if q['segment']==1 and q['address']>at)
  code=image_bytes(c,at,upper-at);raw=image_bytes(n,va,len(code));assert normalized(c,code,at)==normalized(n,raw,va),name
  result.append({'symbol':name,'compiled_va':at,'native_va':va,'size':len(code),'compiled_sha256':sha(code),'native_sha256':sha(raw),'source_credit':False})
 assert {'System.@HandleFinally','System.@DynArraySetLength','Classes.TFiler.Create','C3PointState.PointMake'}<={q['symbol']for q in result}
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
  if va in [0x59b5ec,0x59b644,0x4230d4,0x8fc33c,0x8fc414,0x8facd4,0x8facf4,0x8fad60,0x8fc560]:
   result.append({'va':va,'symbols':aliases,'kind':'verified_native_metadata_or_global_slot','width':4,'sha256':sha(image_bytes(n,va,4)),'source_credit':False});continue
  chunks=index['ranges'][str(va)]['chunks'];result.append({'va':va,'symbols':aliases,'kind':'previous_accepted_source'if va in accepted else'retained_native_index_inventory','chunks':chunks,'indexed_bytes':sum(q['end']-q['start']for q in chunks),'sha256':sha(b''.join(image_bytes(n,q['start'],q['end']-q['start'])for q in chunks)),'source_credit':False})
 return result
