"""Complete runtime spans and independent owning/borrowed metadata contracts."""
import importlib.util,json,struct
from pathlib import Path
from address_link import image_bytes,sha,relocation_types
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
def module(name,path):
 spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
vmt=module('_closure_vmt18',EXP.parent/'save-replay-18/metadata_contract.py')
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]

def string_element(c,n,names):
 # Same native managed-open-array ABI as save-replay-10, independently read
 # from both images. Only original System string RTTI is bound, never installed.
 holders=[names['System.Import_AnsiString_Closure'],0x401118];shapes=[]
 for pe,holder in zip([c,n],holders):
  assert relocation_types(pe).get(holder)==3
  target=u32(pe,holder);assert image_bytes(pe,target,8)==b'\x0a\x06String'
  shapes.append({'kind':10,'name':'String','element_width':4})
 assert shapes[0]==shapes[1]
 return shapes[0]|{'compiled_holder':holders[0],'native_holder':holders[1],'source_credit':False}

def metadata(c,n,names):
 meta=json.loads((D/'reference/delphi_metadata.json').read_bytes())
 cv,=vmt.vmts(c,'TPlayer');cls=next(q for q in meta['classes']if q['name']=='TXPlayer');nv=cls['vmt']
 assert u32(c,cv-40)==u32(n,nv-40)==cls['size']==128
 assert vmt.managed(c,cv,128)==vmt.managed(n,nv,128)==[12,88,92,96,100]
 result={'owning_player':{'source':'C3ClosurePlayerFactory.TPlayer','compiled_vmt':cv,'native_vmt':nv,'instance_size':128,'managed_string_offsets':[12,88,92,96,100],'contract':'Only the complete constructor body is installed; allocation binds the original full native player VMT. Source carrier VMTs are not installed.'},'retained_factories':[]}
 for symbol,slot,size in [('NativeListClass',0x89d1dc,28),('NativeControlClass',0x79135c,68),('NativeMachineClass',0x86245c,44),('NativeObjectsClass',0x789a8c,36),('NativeCommandsClass',0x7b0288,28),('NativeExtraClass',0x789804,20)]:
  at=names['C3ClosurePlayerFactory.'+symbol];rva=at-c.OPTIONAL_HEADER.ImageBase;sec=c.get_section_by_rva(rva)
  assert sec.Name.rstrip(bytes([0]))==b'BSS'and sec.SizeOfRawData==0 and not(sec.Characteristics&0x20000000)
  value=u32(n,slot);native=next(q for q in meta['classes']if q['vmt']==value)
  assert value-76==slot and u32(n,slot)==value and u32(n,value-40)==native['size']==size and relocation_types(n).get(slot)==3
  result['retained_factories'].append({'symbol':symbol,'slot':slot,'native_vmt':value,'native_class':native['name'],'native_full_instance_size':size,'managed_fields':native['managed_fields'],'metadata_sha256':sha(image_bytes(n,value-76,76)),'source_credit':False,'contract':'Borrowed source call facade; never allocated/copied/freed as an owning native object. The installed call binds this original native class slot.'})
 borrowed=[('TPacketTail',24),('TPlayerSave',128),('TPlayersGraph',140),('TContextTail',256),('TNodeTail',24),('TDefinitionLibraryTail',1100)]
 for symbol,size in borrowed:
  views=vmt.vmts(c,symbol);assert len(views)==1,(symbol,views)
  assert u32(c,views[0]-40)==size,(symbol,u32(c,views[0]-40))
 result['borrowed_views']=[{'source':s,'compiled_size':z,'native_factory':False}for s,z in borrowed]
 result['managed_open_array_element']=string_element(c,n,names)
 slot=names['C3ClosureGlobals.Import_EmptyPattern'];glob=names['C3ClosureGlobals.EmptyPattern']
 assert relocation_types(c).get(slot)==3 and u32(c,slot)==glob
 assert relocation_types(n).get(0x8fbd00)==3
 target=u32(n,0x8fbd00)
 section=c.get_section_by_rva(glob-c.OPTIONAL_HEADER.ImageBase)
 assert section.Name.rstrip(bytes([0]))==b'BSS' and section.SizeOfRawData==0
 assert section.VirtualAddress<=glob-c.OPTIONAL_HEADER.ImageBase and glob-c.OPTIONAL_HEADER.ImageBase+16<=section.VirtualAddress+section.Misc_VirtualSize
 assert section.Characteristics&0x80000000 and not section.Characteristics&0x20000000
 assert image_bytes(n,target,16)==bytes(16)
 result['empty_pattern_vector']={'compiled_holder':slot,'native_holder':0x8fbd00,'width':16,'hex':bytes(16).hex(),'source_credit':False}
 return result

def runtime_spans(c,n,names,entries):
 from runtime_identity import normalized,verify
 cr,nr,evidence=verify(c,n,entries)
 result=[]
 for name,va in [('System.@ClassCreate',0x4048ec),('System.@AfterConstruction',0x404944),('System.@HandleFinally',0x404d1c)]+[(x['symbol'],x['native_entry'])for x in evidence]:
  at=names[name];upper=min(q['address']for q in entries if q['segment']==1 and q['address']>at)
  code=image_bytes(c,at,upper-at);raw=image_bytes(n,va,len(code));assert normalized(c,code,at)==normalized(n,raw,va),name
  result.append({'symbol':name,'compiled_va':at,'native_va':va,'size':len(code),'compiled_sha256':sha(code),'native_sha256':sha(raw),'source_credit':False})
 return result

def preimages(n,index,rows,names,bindings,targets,spans):
 used={x['compiled_target']for row in rows for x in row['patches']}
 import epoch
 accepted={x['va']for x in epoch.historical('recovery/accepted.json')['functions']}
 assert accepted<={x['va']for x in json.loads((D.parent/'recovery/accepted.json').read_bytes())['functions']}
 bytarget={}
 for name,at in sorted(names.items()):
  if at in used and at in bindings:bytarget.setdefault(bindings[at],[]).append(name)
 result=[]
 for va,aliases in sorted(bytarget.items()):
  if va in set(targets.values()):continue
  chunks=index['ranges'].get(str(va),{}).get('chunks')
  kind='previous_accepted_source'if va in accepted else'retained_native_index_inventory'if chunks else'retained_data_slot'
  if not chunks and va in {s['native_va']for s in spans}:
   span=next(s for s in spans if s['native_va']==va);result.append({'va':va,'symbols':aliases,'kind':'complete_verified_stock_runtime_span','width':span['size'],'sha256':span['native_sha256'],'source_credit':False});continue
  if chunks:
   data=b''.join(image_bytes(n,q['start'],q['end']-q['start'])for q in chunks)
   result.append({'va':va,'symbols':aliases,'kind':kind,'chunks':chunks,'indexed_bytes':len(data),'sha256':sha(data),'source_credit':False})
  else:
   if va==0x401118:
    holder=u32(n,va);assert image_bytes(n,holder,8)==b'\x0a\x06String'
    result.append({'va':va,'symbols':aliases,'kind':'original_AnsiString_RTTI_holder','width':4,'sha256':sha(image_bytes(n,va,4)),'typeinfo_width':8,'typeinfo_sha256':sha(image_bytes(n,holder,8)),'element_width':4,'source_credit':False});continue
   # All non-function external targets used here are four-byte original class
   # reference slots or the imported mutable PlayerSide slot. Literal bytes
   # have independent address-link dependencies and never pass this branch.
   assert va in [0x89d1dc,0x79135c,0x86245c,0x789a8c,0x7b0288,0x789804,0x8fcc08,0x8fbd00],(hex(va),aliases)
   result.append({'va':va,'symbols':aliases,'kind':kind,'width':4,'sha256':sha(image_bytes(n,va,4)),'source_credit':False})
 return result
