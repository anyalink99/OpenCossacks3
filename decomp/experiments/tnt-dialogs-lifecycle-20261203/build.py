"""Source revision build: the TntDialogs unit lifecycle bodies from TNT Unicode Controls' own TntDialogs.pas.

TntDialogs has no initialization/finalization section; its `ButtonNames: array[TMsgDlgBtn] of WideString` (11 typed
WideString initial values) makes DCC32 emit the unit initializer (InitWideStrings over a (variable, literal) table) and
the finalizer (FinalizeArray(ButtonNames, TypeInfo(WideString), 11)). Natively these are 0x8DFDA0 (20 B,
game-template-bodies-300) and 0x8DFCFC (69 B, game-template-bodies-87), installed from template stand-ins. A carrier
`uses TntDialogs` (unit directory pascal-fast-tnt-112, unchanged TNT 2.3.0 sources) is compiled with the base profile.

Bindings are structural, as indy-status-array-finalization-20261124 binds IdStati's finalizer:
* the native pair (0x8DFDA0, 0x8DFCFC) is one unit's (initializer, finalizer) entry of the native startup table and the
  compiled pair is the MAP's (TntDialogs.TntDialogs, TntDialogs.Finalization) entry of the compiled startup table;
* guard: the counter of `sub [X],1` (initializer) equals the counter of `inc [X]` (finalizer), in each image;
* array: the finalizer's array operand; compiled = MAP TntDialogs.ButtonNames (DATA, 44 B);
* type cell: the finalizer's TypeInfo cell points to TypeInfo `0B 0A 'WideString'` (tkWString), in each image;
* FinalizeArray / InitWideStrings / HandleFinally: compiled MAP System publics; native targets are installed accepted
  bodies whose MAP symbols name the same routine (InitWideStrings, FinalizeArray) / the pinned @HandleFinally 0x404D1C;
* table: the initializer's table operand; count 11, entry i = (array + 4*(10-i), WideString literal) in each image, the
  literal bytes (length dword, UTF-16 text, NUL) equal and equal to the declaration's text.
"""
import sys,json,copy,shutil,tempfile,struct,re
if sys.flags.optimize:raise RuntimeError('TntDialogs revision requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path[:0]=[str(D/'toolchain/c3'),str(D/'experiments/save-replay-38'),str(D/'experiments/save-replay-13')]
import ghidra_rpc_pilot as p,carrier_compile
from library_batch import map_entries
from address_link import image_bytes,relocation_types,prove_body,decode
from d7_unit_lifecycle import select_table
UNIT='pascal-tnt-dialogs';LIB='pascal-fast-tnt-112';ENTRY='TntDialogsProbe.dpr';IMAGE='TntDialogsProbe.dll';MODULE='tnt-dialogs-lifecycle-20261203'
FINALLY=0x404D1C
TARGETS=[('TntDialogs.Finalization',0x8DFCFC,69,'game-template-bodies-87-20261123'),('TntDialogs.TntDialogs',0x8DFDA0,20,'game-template-bodies-300-20261123')]
BUTTONS=['Yes','No','OK','Cancel','Abort','Retry','Ignore','All','NoToAll','YesToAll','Help']

def settings(m):
 cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory=UNIT,entry_point=ENTRY,output_image=IMAGE,unit_directories=[LIB])
 return cfg

def declaration():
 text=(D/'recovered'/LIB/'TntDialogs.pas').read_text(encoding='latin1')
 body,=re.findall(r'ButtonNames:\s*array\[TMsgDlgBtn\]\s*of\s*WideString\s*=\s*\((.*?)\);',text,re.S)
 labels=[t.strip().strip("'") for t in body.split(',')];assert labels==BUTTONS
 assert not re.search(r'^\s*(initialization|finalization)\b',text,re.M|re.I)
 return labels

def wide_literal(pe,at):
 size,=struct.unpack('<I',image_bytes(pe,at-4,4));data=image_bytes(pe,at-4,4+size+2)
 assert size%2==0 and data[-2:]==b'\0\0';return data

def witness(pe,ini,fin,labels):
 rel=relocation_types(pe);u=lambda a:(assert_reloc(rel,a),struct.unpack('<I',image_bytes(pe,a,4))[0])[1]
 assert image_bytes(pe,ini,2)==b'\x83\x2d' and image_bytes(pe,ini+6,2)==b'\x01\x73' and image_bytes(pe,ini+9,1)==b'\xb8'
 assert image_bytes(pe,fin+17,2)==b'\xff\x05' and image_bytes(pe,fin+30,5)==b'\xb9\x0b\x00\x00\x00'
 guard=u(ini+2);assert guard==u(fin+19)
 array=u(fin+26);cell=u(fin+37);typeinfo=u(cell);assert image_bytes(pe,typeinfo,12)==b'\x0b\x0aWideString'
 table=u(ini+10);assert struct.unpack('<I',image_bytes(pe,table,4))[0]==11
 literals=[]
 for i in range(11):
  dst=u(table+4+8*i);src=u(table+8+8*i);assert dst==array+4*(10-i)
  lit=wide_literal(pe,src);assert lit[4:-2].decode('utf-16-le')==labels[10-i];literals.append((src,lit))
 return dict(guard=guard,array=array,cell=cell,typeinfo=typeinfo,table=table,literals=literals)

def assert_reloc(rel,a):
 assert rel.get(a)==3,hex(a)

def accepted_symbol(m,va):
 rows=[(L.get('module'),f['map_symbol'])for L in [m['pascal']]+m['pascal_layers'] for f in L.get('functions',[])if f['va']==va]
 assert len(rows)==1,hex(va);return rows[0][1]

def run():
 n,index,m,pins=p.inputs();cfg=settings(m);labels=declaration()
 out=Path(tempfile.mkdtemp(prefix='c3-tntdlg-'))
 shutil.copytree(D/'recovered'/UNIT,out/UNIT,ignore=shutil.ignore_patterns('build','*.dcu','*.drc','__pycache__'))
 shutil.copytree(D/'recovered'/LIB,out/LIB,ignore=shutil.ignore_patterns('build','*.dcu','*.drc','__pycache__'))
 c=carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build'/IMAGE.replace('.dll','.map')).read_text()
 entries=map_entries(text,c);names={}
 for q in entries:names.setdefault(q['symbol'],set()).add(q['address'])
 one=lambda s:(lambda v:(assert_one(v,s),next(iter(v)))[1])(names.get(s,set()))
 cfin,cini=one('TntDialogs.Finalization'),one('TntDialogs.TntDialogs')
 _,ce=select_table(c,(cini,));assert (cini,cfin) in ce
 _,ne=select_table(n,(0x8DFDA0,));assert (0x8DFDA0,0x8DFCFC) in ne
 cw=witness(c,cini,cfin,labels);nw=witness(n,0x8DFDA0,0x8DFCFC,labels)
 assert cw['array']==one('TntDialogs.ButtonNames')
 assert [l for _,l in cw['literals']]==[l for _,l in nw['literals']]
 call=lambda pe,at:at+5+struct.unpack('<i',image_bytes(pe,at+1,4))[0]
 cfa,nfa=call(c,cfin+41),call(n,0x8DFCFC+41);cinit,ninit=call(c,cini+14),call(n,0x8DFDA0+14)
 assert cfa==one('System.@FinalizeArray') and cinit==one('System.@InitWideStrings')
 assert accepted_symbol(m,nfa).endswith('FinalizeArray') and accepted_symbol(m,ninit).endswith('InitWideStrings')
 bindings={cw[k]:nw[k] for k in ('guard','array','cell','table')}
 bindings.update({cfa:nfa,cinit:ninit,one('System.@HandleFinally'):FINALLY})
 rows=[]
 for sym,va,size,revises in TARGETS:
  at=one(sym);code=image_bytes(c,at,size);raw=image_bytes(n,va,size)
  q=dict(symbol=sym,va=va,compiled_va=at,size=size,code=code.hex(),native=raw.hex(),revises=revises)
  try:q['patches']=prove_body(code,at,c,raw,va,n,bindings,finally_handlers=(FINALLY,));q['status']='MATCH'
  except ValueError as e:q['status']=str(e)
  print(sym,size,q['status'],flush=True);rows.append(q)
 wit=lambda w:{k:(v if k!='literals' else [[a,l.hex()] for a,l in v]) for k,v in w.items()}
 report={'functions':rows,'compiled_finally_handlers':[one('System.@HandleFinally')],'lifecycle':{'compiled':wit(cw),'native':wit(nw),'compiled_pair':[cini,cfin],'native_pair':[0x8DFDA0,0x8DFCFC],
         'finalize_array':[cfa,nfa],'init_wide_strings':[cinit,ninit]},'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'}}
 return report,c,n,index,names,bindings,out,cfg

def assert_one(v,s):
 assert len(v)==1,s
if __name__=='__main__':run()
