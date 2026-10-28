import copy,json,shutil,sys,tempfile,re,struct
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical
sys.path.insert(0,str(D/'experiments/save-replay-02'))
sys.path.insert(0,str(D/'experiments/object-graph-01'))
sys.path.insert(0,str(EXP))
sys.path.insert(0,str(D/'experiments/object-graph-05'))
from result_bounds import bounded
sys.path.insert(0,str(D/'experiments/glscene-lifecycle-20261025'))
from constructor_bounds import constructor_body,runtime_pairs
sys.path.insert(0,str(EXP))

def integer_array(pe,holder,expected_name,expected_unit):
 info=struct.unpack('<I',p.image_bytes(pe,holder,4))[0]
 head=p.image_bytes(pe,info,2);assert head[0]==17
 name=p.image_bytes(pe,info+2,head[1]).decode('ascii');assert name==expected_name
 data=info+2+head[1];size,managed,vartype,element=struct.unpack('<IIII',p.image_bytes(pe,data,16))
 assert(size,managed,vartype)==(4,0,3)
 elem=struct.unpack('<I',p.image_bytes(pe,element,4))[0];eh=p.image_bytes(pe,elem,2);assert eh[0]==1
 en=p.image_bytes(pe,elem+2,eh[1]).decode('ascii');assert en=='Integer'
 ed=p.image_bytes(pe,elem+2+eh[1],9);assert ed[0]==4 and struct.unpack('<ii',ed[1:])==(-2147483648,2147483647)
 unitlen=p.image_bytes(pe,data+16,1)[0];unit=p.image_bytes(pe,data+17,unitlen).decode('ascii');assert unit==expected_unit
 return {'holder':holder,'info':info,'kind':17,'name':name,'element_size':size,'managed_element':managed,'variant_type':vartype,'element_kind':1,'element_name':en,'ordinal_type':4,'min':-2147483648,'max':2147483647,'unit':unit,'raw_sha256':p.sha(p.image_bytes(pe,info,2+head[1]+17+unitlen))}

def record_descriptor(pe,ptr,expected):
 info=struct.unpack('<I',p.image_bytes(pe,ptr,4))[0];header=p.image_bytes(pe,info,2);assert header[0]==14
 name=p.image_bytes(pe,info+2,header[1]).decode('ascii');assert name==expected
 tab=p.image_bytes(pe,info+2+header[1],40);size,count=struct.unpack_from('<II',tab);assert(size,count)==(20,4)
 fields=[struct.unpack_from('<II',tab,8+i*8)for i in range(count)]
 assert [offset for typ,offset in fields]==[0,4,8,12]
 assert all(p.image_bytes(pe,struct.unpack('<I',p.image_bytes(pe,typ,4))[0],1)==bytes([10])for typ,offset in fields)
 return {'name':name,'pointer':ptr,'descriptor':info,'size':size,'offsets':[off for typ,off in fields],'descriptor_sha256':p.sha(p.image_bytes(pe,info,2+header[1]+40))}

def run():
 n,index,manifest,pins=p.inputs();settings=copy.deepcopy(manifest['pascal'])
 for k in ['compiler','library_directory']:settings[k]=str((D/'recovered'/settings[k]).resolve())
 for k in ['libraries','compiler_support']:
  for r in settings.get(k,[]):r['path']=str((D/'recovered'/r['path']).resolve())
 settings.update(source_directory='src',entry_point='IndicesProbe.dpr',output_image='IndicesProbe.dll',unit_directories=['pascal-osw-search','pascal-osw-graph','pascal-osw-codecs','pascal-castle-import','pascal-map-io'])
 out=Path(tempfile.mkdtemp(prefix='c3import-'));(out/'src').mkdir()
 for dr in ['pascal-castle-graph','pascal-map-io','pascal-castle-import','pascal-castle-presets','pascal-osw-codecs','pascal-osw-graph','pascal-osw-search','pascal-osw-indices']:
  dest=out/('src'if dr=='pascal-osw-indices'else dr);dest.mkdir(exist_ok=True)
  for f in (D/'recovered'/dr).iterdir():
   if f.suffix in ['.pas','.dpr','.inc']:shutil.copy2(f,dest/f.name)
 try:c=compile_pascal(out,settings)
 except Exception as e:print(out,flush=True);raise
 text=(out/'src/build/IndicesProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda r:r['segment'],reverse=True)}
 overloads=sorted({r['address']for r in entries if r['symbol']=='SysUtils.IntToStr'})
 assert len(overloads)==2
 names['SysUtils.IntToStr(Integer)']=overloads[0]
 names['SysUtils.IntToStr(Int64)']=overloads[1]
 bs=json.loads((D/'experiments/save-replay-02/bindings.json').read_bytes());bs.update(json.loads((D/'experiments/object-graph-01/bindings.json').read_bytes()));bs.update(json.loads((EXP/'bindings.json').read_bytes()))
 bindings={names[k]:v for k,v in bs.items()if k in names};cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes());classfacts=[]
 sec=c.sections[0];data=sec.get_data();base=c.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress
 for off in range(len(data)-76):
  vmt=base+off+76
  if struct.unpack_from('<I',data,off)[0]!=vmt:continue
  try:
   np,sz,parent=struct.unpack_from('<III',data,off+32);ln=p.image_bytes(c,np,1)[0];name=p.image_bytes(c,np+1,ln).decode('ascii')
  except Exception:continue
  if name not in ['TRegExpr','TReferParser','TOSWParserRef','TStringList','TXBlockVariationItem','TXBlockVariationCollection','TXWallBlockItem','TXWallBlockCollection','TXMainWallBlockItem','TXMainWallBlockCollection','TXCastleItem','TXCastleCollection','TXCastleWall','TXCastleWallCell','TList','TOSWParserEx','TOSWParserStruct','TPersistentObject','TPersistentObjectList','TOSWDataConvertor_Base','TOSWDC_String','TOSWDC_Integer','TOSWDC_Word','TOSWDC_Single','TOSWDC_Boolean','TOSWDC_Byte','TOSWDC_Double','TOSWDC_LongWord']:continue
  rows=[r for r in metadata['classes']if r['name']==name];assert len(rows)==1;native=rows[0];assert sz==native['size'],(name,sz,native['size'])
  pv=struct.unpack('<I',p.image_bytes(c,parent,4))[0];pnp=struct.unpack('<I',p.image_bytes(c,pv-44,4))[0];pl=p.image_bytes(c,pnp,1)[0];pn=p.image_bytes(c,pnp+1,pl).decode('ascii');assert pn==native['parent_name'],(name,pn)
  bindings[base+off]=native['vmt_header'];bindings[vmt]=native['vmt'];classfacts.append({'name':name,'native_vmt':native['vmt'],'native_header':native['vmt_header'],'size':sz,'parent':pn})
 syms=code_symbols(text,c,'C3OSWIndices',allow_methods=True);pair=runtime_pairs(text,c,n,D);ctorc=tuple(pair[x][0]for x in ['System.@ClassCreate','System.@AfterConstruction']);ctorn=tuple(pair[x][1]for x in ['System.@ClassCreate','System.@AfterConstruction']);finallyc=next(a for a,b in bindings.items()if b==0x404d1c)
 def body(pe,at,upper,ctor,fc):
  try:return bounded_body(pe,at,upper,profile='recovery',finally_handlers=(fc,))
  except ValueError as e:
   if ctor:
    try:return constructor_body(pe,at,upper,ctor)
    except ValueError:return bounded(pe,at,upper,fc,1,constructor_helpers=ctor)
   failures=[]
   for count in [1,2,3]:
    try:return bounded(pe,at,upper,fc,count)
    except ValueError as nested:failures.append(str(nested))
   raise ValueError(str(e)+" / "+repr(failures))
 # Bind only after independently checking complete dynamic-array element metadata.
 pattern=bytes([17,9])+b'TIntArray';hits=[]
 for section in c.sections:
  data=section.get_data();pos=0
  while True:
   pos=data.find(pattern,pos)
   if pos<0:break
   info=c.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+pos
   if p.image_bytes(c,info-4,4)==struct.pack('<I',info):hits.append(info-4)
   pos+=1
 assert len(hits)==1,hits
 compiled_array=integer_array(c,hits[0],'TIntArray','C3OSWIndices');native_array=integer_array(n,0x89b1e4,'.2','OSWUtils')
 bindings[hits[0]]=0x89b1e4
 results=[]
 for selected in json.loads((EXP/'selection.json').read_bytes())['functions']:
  va=selected['va'];symbol=selected['map_symbol'];row=dict(selected)
  if symbol not in names:row.update(status='missing_MAP_symbol');results.append(row);print(hex(va),symbol,'missing',flush=True);continue
  at=names[symbol];upper=syms[at]['upper_bound'];nu=min(int(k)for k in index['ranges']if int(k)>va)
  try:
   code,g=body(c,at,upper,ctorc if selected['kind']=='constructor'else None,finallyc)
   native,ng=body(n,va,nu,ctorn if selected['kind']=='constructor'else None,0x404d1c)
   try:patches=p.prove_body(code,at,c,native,va,n,bindings,finally_handlers=(0x404d1c,));status='proved'
   except ValueError as e:patches=[];status=str(e)
   row.update(status=status,compiled_va=at,size=len(code),native_size=len(native),compiled_sha256=p.sha(code),native_sha256=p.sha(native),compiled_code=code.hex(),native_code=native.hex(),graph=g,native_graph=ng,map_bounds=syms[at],patches=patches,instruction_sizes=[i.size for i in p.decode(code,at)],compiled_finally_handlers=[finallyc],native_chunks=index['ranges'].get(str(va),{}).get('chunks',[]))
  except ValueError as e:row.update(status='bounds:'+str(e))
  results.append(row);print(f'{va:08x}',symbol.split('.')[-1],row.get('size'),row.get('native_size'),row['status'],flush=True)
 return dict(functions=results,pins={k:v for k,v in pins.items()if k!='manifest_sha256'},bindings=bs,classes=sorted(classfacts,key=lambda r:r['name']),integer_array_identity={'compiled':compiled_array,'native':native_array,'source_credit':False,'installed':False}),c,n,index,names,bindings,out,settings,entries
if __name__=='__main__':
 r,c,n,idx,names,bindings,out,s,entries=run()
 r.update(local_out=str(out),names=names,compiled_bindings=bindings)
 (ROOT/'.local/osw07-preview.json').write_text(json.dumps(r,indent=2,default=lambda x:vars(x))+'\n')
