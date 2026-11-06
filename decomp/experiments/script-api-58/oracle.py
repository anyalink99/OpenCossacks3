"""Independent decoded native argument/CALL trace; no registration-source execution."""
import json,hashlib
from capstone.x86_const import X86_OP_REG,X86_OP_IMM,X86_OP_MEM,X86_REG_ECX,X86_REG_EDX
from address_link import image_bytes,decode,ansi_literal

def extract(native,registry,handlers):
 assert [x['ordinal']for x in handlers]==list(range(len(handlers)))
 assert [x['native_va']for x in handlers]==sorted({x['native_va']for x in handlers})
 by={x['native_va']:x for x in handlers};direct={};tails={}
 for row in registry:
  ins=decode(image_bytes(native,row['va'],row['size']),row['va']);ecx=None;edx=None;trace=[];chain=None
  for i in ins:
   if i.mnemonic=='mov'and len(i.operands)==2 and i.operands[0].type==X86_OP_REG and i.operands[1].type==X86_OP_IMM:
    if i.operands[0].reg==X86_REG_ECX:ecx=i.operands[1].imm
    if i.operands[0].reg==X86_REG_EDX:edx=i.operands[1].imm
   if i.mnemonic=='call':
    op=i.operands[0]
    if op.type==X86_OP_MEM:
     assert op.mem.disp==0x30 and ecx in by;value=ansi_literal(native,edx);assert value
     trace.append(dict(declaration_hex=value[8:-1].hex(),ordinal=by[ecx]['ordinal']));ecx=edx=None
    else:assert op.type==X86_OP_IMM and chain is None;chain=op.imm
  assert len(trace)==len(row['records']);direct[row['va']]=trace;tails[row['va']]=chain
 def flatten(va,seen=()):
  assert va not in seen and len(seen)<len(registry)
  return direct[va]+(flatten(tails[va],seen+(va,))if tails[va]else[])
 result=[];flat=[]
 for row in registry:
  trace=flatten(row['va']);h=2166136261;data=b''
  for item in trace:
   chunk=bytes.fromhex(item['declaration_hex'])+b'\0'+item['ordinal'].to_bytes(4,'little');data+=chunk
   for ch in chunk:h=((h^ch)*16777619)&0xffffffff
  result.append(dict(symbol=row['symbol'],va=row['va'],offset=len(flat),count=len(trace),FNV1a32=h,SHA256=hashlib.sha256(data).hexdigest(),tail=tails[row['va']],original_AL_status=1));flat+=trace
 return dict(method='Independent Capstone MOV-argument/CALL walk of pinned native bytes; recursive native chain; exact per-entry declaration bytes and callback ordinal',functions=result),flat

def literal(raw):
 parts=[];text=''
 for c in raw:
  if 32<=c<=126:text+=chr(c).replace("'","''")
  else:
   if text:parts.append("'"+text+"'");text=''
   parts.append('#'+str(c))
 if text:parts.append("'"+text+"'")
 return ''.join(parts)or"''"

def fixture_data(handlers,flat):
 text='unit C3ScriptFixtureData;\n{ Owned CPU oracle from independent decoded native registration traces.\n  This unit is not retained by the production library and earns no source credit. }\ninterface\nuses C3ScriptHandlers;\nconst\n HandlerCount='+str(len(handlers))+';\n ExpectedEntryCount='+str(len(flat))+';\n ExpectedDeclarations:array[0..ExpectedEntryCount-1]of PAnsiChar=(\n'+',\n'.join(literal(bytes.fromhex(x['declaration_hex']))for x in flat)+');\n ExpectedOrdinals:array[0..ExpectedEntryCount-1]of Integer=(\n'+',\n'.join(str(x['ordinal'])for x in flat)+');\nimplementation\nend.\n'
 return text.encode()
