"""Independent original instruction/literal trace and script declaration ABI."""
import json,re,hashlib
from pathlib import Path
from address_link import decode,image_bytes,ansi_literal,relocation_types
EXP=Path(__file__).resolve().parent
TYPES={'integer':'Integer','longint':'Integer','cardinal':'Cardinal','boolean':'Boolean','byte':'Byte','word':'Word','smallint':'SmallInt','string':'AnsiString','ansistring':'AnsiString','float':'Single','single':'Single'}

def declaration_abi(text):
 # Parse modifiers once per semicolon group; VAR applies to every grouped name.
 text=text.strip().rstrip(';');m=re.fullmatch(r'(function|procedure)\s+(\w+)\s*(?:\((.*)\))?\s*(?::\s*(\w+))?',text,re.I);assert m
 params=[]
 for group in (m[3]or'').split(';'):
  if not group.strip():continue
  words=group.strip().split();mode='value'
  if words[0].lower()in['const','var','out']:mode=words.pop(0).lower()
  names,kind=' '.join(words).split(':');kind=TYPES[kind.strip().lower()]
  for name in names.split(','):assert re.fullmatch(r'\w+',name.strip());params.append(dict(type=kind,byref=mode in['var','out']))
 result=TYPES[m[4].lower()]if m[4]else None
 assert (m[1].lower()=='function')==(result is not None)
 return params,result

def source_abi(handlers,directory):
 checked=0;references=0
 for h in handlers:
  expected,result=declaration_abi(h['decls'][0])
  metadata=[dict(type=q['type'],byref=bool(q.get('byref')))for q in h['params']]
  assert expected==metadata and result==h['result'],h['map_symbol']
  source=(directory/(h['unit']+'.pas')).read_text()
  pattern=r'\b(?:function|procedure)\s+'+re.escape(h['name'])+r'\s*\([^)]*\)\s*(?::\s*\w+)?;stdcall;'
  headers=re.findall(pattern,source,re.I)
  assert len(headers)==2,h['map_symbol']
  for header in headers:
   got,r=declaration_abi(header[:-len('stdcall;')]);assert got==expected and r==result,h['map_symbol']
  checked+=1;references+=sum(q['byref']for q in expected)
 return dict(handlers=checked,byref_parameters=references,independent_grouped_modifier_parser=True)

def trace(pe,reg):
 raw=image_bytes(pe,reg['va'],reg['full_size']);ins=list(decode(raw,reg['va']));rel=relocation_types(pe)
 first=next(i-4 for i,q in enumerate(ins)if q.mnemonic=='call'and q.op_str.endswith('+ 0x30]'))
 events=[];i=first
 def literal(ptr):
  value=ansi_literal(pe,ptr);assert value and value[:4]==bytes.fromhex('ffffffff');return value[8:-1].decode('latin1')
 def address(op,prefix):assert op.startswith(prefix);return int(op[len(prefix):],0)
 while i<len(ins):
  q=ins[i:];a=q[0];event=None
  if a.mnemonic=='mov'and a.op_str.startswith('ecx, 0x')and q[1].op_str.startswith('edx, 0x')and q[4].mnemonic=='call'and q[4].op_str.endswith('+ 0x30]'):
   target=address(a.op_str,'ecx, ');ptr=address(q[1].op_str,'edx, ');assert rel.get(a.address+1)==rel.get(q[1].address+1)==3
   sec=pe.get_section_by_rva(target-pe.OPTIONAL_HEADER.ImageBase);assert sec and sec.Characteristics&0x20000000;event=dict(kind='function',declaration=literal(ptr),target=target);i+=5
  elif a.mnemonic=='mov'and a.op_str.startswith('edx, 0x')and q[3].mnemonic=='call'and q[3].op_str.endswith('+ 0x34]'):
   ptr=address(a.op_str,'edx, ');assert rel.get(a.address+1)==3;event=dict(kind='declaration',declaration=literal(ptr));i+=4
  elif a.mnemonic=='push'and a.op_str.startswith('0x')and q[1].mnemonic=='call'and q[2].op_str=='ecx, eax'and q[6].mnemonic=='call'and q[6].op_str.endswith('+ 0x48]'):
   target=int(a.op_str,0);factory=int(q[1].op_str,0);ptr=address(q[3].op_str,'edx, ');assert rel.get(a.address+1)==rel.get(q[3].address+1)==3;event=dict(kind='variable',declaration=literal(ptr),target=target,factory=factory);i+=7
  elif a.mnemonic=='lea'and a.op_str.startswith('edx, [ebp - ')and q[2].op_str=='0x40c758'and q[6].op_str=='0x40570c'and q[10].mnemonic=='call'and q[10].op_str.endswith('+ 0x34]'):
   value=0 if q[1].mnemonic=='xor'else address(q[1].op_str,'eax, ');ptr=address(q[5].op_str,'edx, ');prefix=literal(ptr);event=dict(kind='declaration',declaration=prefix+str(value));i+=11
  else:
   status=1 if a.mnemonic=='mov'and a.op_str in['al, 1','bl, 1']else 0 if a.mnemonic=='xor'and a.op_str=='eax, eax'else None;assert status is not None;break
  events.append(event)
 assert len(events)==len(reg['operations'])
 for got,want in zip(events,reg['operations']):
  expected=dict(kind='declaration',declaration=want['prefix']+str(want['value']))if want['kind']=='constant'else{k:want[k]for k in ['kind','declaration','target','factory']if k in want}
  assert got==expected
 encoded=json.dumps(events,sort_keys=True,separators=(',',':')).encode()
 return dict(va=reg['va'],return_status=status,count=len(events),trace_sha256=hashlib.sha256(encoded).hexdigest(),events=events)

def extract(pe,regs):return[trace(pe,q)for q in regs]

def pas_literal(s):
 result='';part=''
 for ch in s:
  if 32<=ord(ch)<127:part+=ch.replace("'","''")
  else:
   if part:result+="'"+part+"'";part=''
   result+='#%d'%ord(ch)
 return result+("'"+part+"'"if part else'')or"''"

def fixture_data(traces):
 events=[e for t in traces for e in t['events']];text='unit RegistryGolden;\ninterface\ntype TExpected=record Kind:Byte;Declaration:PChar;Target,Factory:Cardinal end;\nconst Expected:array[0..%d]of TExpected=(\n'%(len(events)-1)
 rows=[]
 for e in events:rows.append('(Kind:%d;Declaration:%s;Target:$%08X;Factory:$%08X)'%({'function':0,'declaration':1,'variable':2}[e['kind']],pas_literal(e['declaration']),e.get('target',0),e.get('factory',0)))
 text+=',\n'.join(rows)+');\nimplementation\nend.\n';return text.encode()
