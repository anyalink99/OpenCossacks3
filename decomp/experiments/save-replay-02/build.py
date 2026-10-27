import copy,json,shutil,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];root=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import code_symbols,bounded_body
from library_batch import map_entries
from rtl_catalog import canonical
from recovery_seh import native_finally_handlers

def run():
    n,index,manifest,pins=p.inputs();s=copy.deepcopy(manifest['pascal'])
    for key in ['compiler','library_directory']:s[key]=str((root/'decomp/recovered'/s[key]).resolve())
    for key in ['libraries','compiler_support']:
     for r in s.get(key,[]):r['path']=str((root/'decomp/recovered'/r['path']).resolve())
    s.update(source_directory='src',entry_point='MapProbe.dpr',output_image='MapProbe.dll')
    out=Path(tempfile.mkdtemp(prefix='c3map-'));(out/'src').mkdir()
    for f in (root/'decomp/recovered/pascal-map-io').iterdir():
     if f.suffix in ['.pas','.dpr']:shutil.copy2(f,out/'src'/f.name)
    for f in (root/'decomp/recovered/pascal-save-replay').glob('*.pas'):shutil.copy2(f,out/'src'/f.name)
    c=compile_pascal(out,s);text=(out/'src/build/MapProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda r:r['segment'],reverse=True)}
    binding_names=json.loads((EXP/'bindings.json').read_bytes())
    bindings={names[k]:v for k,v in binding_names.items()if k in names}
    catalog=json.loads((root/'decomp/reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
    for r in catalog['matches']+catalog['identities']:
     if canonical(r['symbol']) in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
    sys.path.insert(0,str(root/'decomp/experiments/save-replay-02'))
    from finally_bounds import bounded
    # A Delphi class reference reads the VMT self-pointer at VMT-76.
    # Establish both class names, instance sizes and parent names independently.
    import struct
    metadata=json.loads((root/'decomp/reference/delphi_metadata.json').read_bytes())
    cls=next(r for r in metadata['classes']if r['name']=='TOSWProgressStream')
    assert cls['size']==16 and cls['parent_name']=='TStream' and cls['vmt']==0x4a1524
    sec=c.sections[0];data=sec.get_data();base=c.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress
    candidates=[]
    for off in range(len(data)-76):
     vmt=base+off+76
     if struct.unpack_from('<I',data,off)[0]!=vmt:continue
     nameptr,size,parentptr=struct.unpack_from('<III',data,off+32)
     try:
      name=p.image_bytes(c,nameptr,1)[0];name=p.image_bytes(c,nameptr+1,name).decode('ascii')
     except Exception:continue
     if name!='TOSWProgressStream' or size!=16:continue
     parent=struct.unpack('<I',p.image_bytes(c,parentptr,4))[0]
     pn=struct.unpack('<I',p.image_bytes(c,parent-44,4))[0];pl=p.image_bytes(c,pn,1)[0]
     assert p.image_bytes(c,pn+1,pl)==b'TStream'
     candidates.append(base+off)
    assert len(candidates)==1,candidates
    bindings[candidates[0]]=cls['vmt']-76
    # The second constructor class reference is the stock TBitmap native boundary.
    for off in range(len(data)-76):
     vmt=base+off+76
     if struct.unpack_from('<I',data,off)[0]!=vmt:continue
     try:
      np,sz=struct.unpack_from('<II',data,off+32);ln=p.image_bytes(c,np,1)[0];nm=p.image_bytes(c,np+1,ln)
     except Exception:continue
     if nm in [b'TBitmap',b'TStringList']:
      target,size={b'TBitmap':(0x43087c,60),b'TStringList':(0x4229d8,48)}[nm]
      assert sz==size
      bindings[base+off]=target
    symbols=code_symbols(text,c,'C3MapIO',allow_methods=True);symbols.update(code_symbols(text,c,'C3MapNative',allow_methods=True));symbols.update(code_symbols(text,c,'C3MapTags',allow_methods=True));results=[]
    for name,va in [('SaveMapFile',0x71228c),('LoadMapFile',0x714270),('WriteReplayContainer',0x714660),('SaveMapState',0x7128a4),('ReadNativeString',0x846a44),('WriteNativeString',0x846a88),('FindNativeSection',0x846b40),('SkipNativeSection',0x846c40),('NativeLowerCase',0x40bd3c),('SaveMapStream',0x712448),('RecordCustomBeginTagObject',0x685c6c)]:
     at=names[('C3MapTags.' if name=='RecordCustomBeginTagObject' else 'C3MapNative.' if name.endswith(('String','Section')) or name=='NativeLowerCase' else 'C3MapIO.TXMapIOView.')+name];runtime=next(a for a,b in bindings.items()if b in native_finally_handlers(n));frames={'WriteReplayContainer':3,'SaveMapState':1,'WriteNativeString':1,'FindNativeSection':1,'SkipNativeSection':1,'SaveMapStream':1}.get(name,2)
     if name in ['ReadNativeString','NativeLowerCase','RecordCustomBeginTagObject']:code,graph=bounded_body(c,at,symbols[at]['upper_bound'],profile='recovery')
     else:code,graph=bounded(c,at,symbols[at]['upper_bound'],runtime,frames)
     chunks=index['ranges'][str(va)]['chunks'];end=max(r['end']for r in chunks)
     # Full original finally extent is independently bounded by its registered handler and return.
     upper=min(int(k)for k in index['ranges']if int(k)>va)
     if name in ['ReadNativeString','NativeLowerCase','RecordCustomBeginTagObject']:original=p.image_bytes(n,va,end-va);nativegraph=None
     else:original,nativegraph=bounded(n,va,upper,native_finally_handlers(n)[0],frames)
     size=len(original)
     spans=[]
     if name=='WriteReplayContainer':
      from address_link import address_fields,ansi_literal,readonly_literal,has_relocation
      tag=b'GameMapRecordBegin\x00'
      for field in address_fields(p.decode(code,at),at,c):
       if field.kind=='image_immediate' and ansi_literal(c,field.target) is None and p.image_bytes(c,field.target,len(tag))==tag and not c.get_section_by_rva(field.target-c.OPTIONAL_HEADER.ImageBase).Characteristics & 0x80000000 and not has_relocation(c,field.target,len(tag)):
        native_literal=ansi_literal(n,0x714910)
        assert native_literal==b'\xff\xff\xff\xff'+(len(tag)-1).to_bytes(4,'little')+tag
        spans.append({'rebuilt':field.target,'native':0x714910,'size':len(tag)})
      assert len(spans)==1
     try:
      patches=p.prove_body(code,at,c,original,va,n,bindings,spans=spans,finally_handlers=native_finally_handlers(n))
      for patch in patches:
       if patch['evidence'].startswith('typed_symbol_span_'):
        span=next(x for x in spans if x['rebuilt']==patch['compiled_target'])
        patch['dependency']={'va':span['rebuilt'],'size':span['size'],'sha256':p.sha(p.image_bytes(c,span['rebuilt'],span['size']))}
      status='proved'
     except ValueError as e:status=str(e);patches=[]
     row={'name':name,'map_symbol':('C3MapTags.' if name=='RecordCustomBeginTagObject' else 'C3MapNative.' if name.endswith(('String','Section')) or name=='NativeLowerCase' else 'C3MapIO.TXMapIOView.')+name,'va':va,'compiled_va':at,'compiled_sha256':p.sha(code),'native_sha256':p.sha(original),'instruction_sizes':[i.size for i in p.decode(code,at)],'compiled_finally_handlers':[runtime] if name!='ReadNativeString' else [],'native_graph':nativegraph,'native_chunks':chunks,'size':len(code),'native_size':size,'status':status,'compiled_code':code.hex(),'native_code':original.hex(),'graph':graph,'patches':patches,'map_bounds':symbols[at]}
     results.append(row);print(name,len(code),size,status,flush=True)
    return {'functions':results,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'bindings':binding_names},c,n,index,names,bindings,out,s,entries

if __name__ == "__main__": run()
