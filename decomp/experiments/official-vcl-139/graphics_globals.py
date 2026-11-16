"""Native Graphics initializer ownership: stock handles, locks and object lists."""
import re
from address_link import image_bytes,decode,relocation_types,sha
from graph_link import bounded_body

def pin(c,n,names,index,prior,txt,source,idr):
 # IDR's independently named unit initializer is an identity anchor, never source credit.
 assert len(re.findall(r'Graphics.Initialization_0043969C\b',idr))==1
 assert len(re.findall(r'MultiMon._GetSystemMetrics_00439880\b',idr))==1
 offsets={int(q,16)for q in re.findall(r'^\s*0001:([0-9A-Fa-f]+)\s+Graphics\s*$',txt,re.M)}
 assert len(offsets)==1
 co=c.OPTIONAL_HEADER.ImageBase+next(s.VirtualAddress for s in c.sections if s.Characteristics&0x20)+offsets.pop()
 no=0x43969c;nr,cr=relocation_types(n),relocation_types(c)
 raw,ng=bounded_body(n,no,0x439880,profile='recovery')
 code,cg=bounded_body(c,co,co+512,profile='recovery')
 ni,ci=list(decode(raw,no)),list(decode(code,co))
 body=source.split('\ninitialization\n')[1].split('\nfinalization\n')[0]
 assert 'InitializeCriticalSection(BitmapImageLock);\n  InitializeCriticalSection(CounterLock);'in body
 assert 'FontManager := TResourceManager.Create(SizeOf(TFontData));\n  PenManager := TResourceManager.Create(SizeOf(TPenData));\n  BrushManager := TResourceManager.Create(SizeOf(TBrushData));'in body
 assert 'BitmapCanvasList := TThreadList.Create;\n  CanvasList := TThreadList.Create;'in body
 bindings={};report=[]
 def identity(pe,at):
  data=image_bytes(pe,at,6);assert data[:2]==b'\xff\x25'
  return prior.imports(pe)[int.from_bytes(data[2:],'little')]
 def writable(pe,at,width):
  sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase);assert sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000
  rel=at-pe.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress;assert rel>=0 and rel+width<=sec.Misc_VirtualSize
  if rel<sec.SizeOfRawData:assert image_bytes(pe,at,width)==bytes(width)
 def add(symbol,ns,cs,width,kind,anchor):
  assert cs==names[symbol]
  writable(n,ns,width);writable(c,cs,width);bindings[cs]=ns
  def cells(pe,rel,value):
   return [a for a,k in rel.items()if k==3 and not pe.get_section_by_rva(a-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000 and int.from_bytes(image_bytes(pe,a,4),'little')==value]
  cc,nc=cells(c,cr,cs),cells(n,nr,ns)
  if cc:assert len(cc)==len(nc)==1;bindings[cc[0]]=nc[0]
  report.append(dict(kind=kind,symbol=symbol,native_va=ns,compiled_va=cs,width=width,native_initializer=no,native_initializer_size=len(raw),native_initializer_sha256=sha(raw),compiled_initializer=co,source_initializer_sha256=sha(body.encode('latin1')),anchor=anchor,compiled_cells=cc,native_cells=nc,source_credit=0,source_data_installed=False))
 # Import identity plus exact stock identifier distinguishes each handle independently.
 for symbol,value,entry in [('StockPen',7,'GetStockObject'),('StockBrush',5,'GetStockObject'),('StockFont',13,'GetStockObject'),('StockIcon',0x7f00,'LoadIconA')]:
  def find(seq,pe,rel):
   hits=[]
   for i,x in enumerate(seq):
    if x.mnemonic!='call' or x.bytes[0]!=0xe8:continue
    try:imp=identity(pe,x.operands[0].imm)
    except (AssertionError,KeyError,ValueError):continue
    if imp[1]!=entry:continue
    before=seq[i-2:i]if entry=='LoadIconA'else seq[i-1:i]
    vals=[q.operands[0].imm for q in before if q.mnemonic=='push'and q.operands[0].type==2]
    if vals!=([value,0]if entry=='LoadIconA'else[value]):continue
    st=seq[i+1];assert st.bytes[0]==0xa3 and rel.get(st.address+1)==3
    hits.append((int.from_bytes(st.bytes[1:],'little'),x.address,imp))
   assert len(hits)==1;return hits[0]
  a,b=find(ni,n,nr),find(ci,c,cr);assert a[2]==b[2]
  add('Graphics.'+symbol,a[0],b[0],4,'retained_native_stock_handle',dict(import_identity=a[2],argument=value,call=a[1]))
 # These two critical sections are distinct typed variables, initialized in source order.
 def locks(seq,pe,rel):
  out=[]
  for i,x in enumerate(seq):
   if x.mnemonic!='call'or x.bytes[0]!=0xe8:continue
   try:imp=identity(pe,x.operands[0].imm)
   except (AssertionError,KeyError,ValueError):continue
   if imp[1]!='InitializeCriticalSection':continue
   prev=seq[i-1];assert prev.bytes[0]==0x68 and rel.get(prev.address+1)==3
   out.append((prev.operands[0].imm,x.address))
  assert len(out)==2;return out
 for symbol,a,b in zip(['BitmapImageLock','CounterLock'],locks(ni,n,nr),locks(ci,c,cr)):
  add('Graphics.'+symbol,a[0],b[0],24,'retained_native_initialized_critical_section',dict(import_name='InitializeCriticalSection',call=a[1],source_order=['BitmapImageLock','CounterLock']))
 # Self-identifying named VMTs and explicit allocation flag distinguish object families.
 for cls,syms,ctor in [('TResourceManager',['FontManager','PenManager','BrushManager'],0x430b20),('TPatternManager',['PatternManager'],0x4392e8),('TThreadList',['BitmapCanvasList','CanvasList'],0x4252f0)]:
  cv,nv=prior.class_identity(c,n,cls)
  unit='Classes'if cls=='TThreadList'else'Graphics'
  assert re.search(r'\b'+unit+r'\.'+cls+r'\.Create_'+f'{ctor:08X}'+r'\b',idr)
  def allocs(seq,pe,rel,vmt,callee):
   out=[]
   for i,x in enumerate(seq):
    if x.bytes[:1]!=b'\xa1'or int.from_bytes(x.bytes[1:],'little')!=vmt-76:continue
    assert seq[i-1].bytes==b'\xb2\x01'and rel.get(x.address+1)==3
    assert seq[i+1].mnemonic=='call'and seq[i+1].operands[0].imm==callee
    st=seq[i+2];assert st.bytes[0]==0xa3 and rel.get(st.address+1)==3
    if cls=='TResourceManager':assert seq[i-2].bytes[:2]==b'\x66\xb9'
    out.append((int.from_bytes(st.bytes[1:],'little'),x.address,seq[i-2].operands[1].imm if cls=='TResourceManager'else None))
   assert len(out)==len(syms);return out
  na,ca=allocs(ni,n,nr,nv,ctor),allocs(ci,c,cr,cv,names[unit+'.'+cls+'.Create'])
  if cls=='TResourceManager':assert [x[2]for x in na]==[x[2]for x in ca]==[44,16,16]
  for symbol,a,b in zip(syms,na,ca):
   add('Graphics.'+symbol,a[0],b[0],4,'retained_native_initialized_object_reference',dict(class_name=cls,native_vmt=nv,constructor=ctor,allocation=a[1],source_order=syms,resource_data_size=a[2]))
 return bindings,report
