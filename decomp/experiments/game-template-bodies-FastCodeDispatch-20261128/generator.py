from pathlib import Path
from string import hexdigits
import json,re,sys,pefile
sys.path.insert(0,str(Path('decomp/toolchain/c3').resolve()))
import d7_case_link

out=Path('.local')
pe=pefile.PE('decomp/game/cossacks.exe')
base=pe.OPTIONAL_HEADER.ImageBase
start=0x417930
end=0x418171
_,graph,ins,_=d7_case_link.bounded(pe,start,end,())
rows={i.address:i for i in ins}
assert len(graph['tables'])==1
case=graph['tables'][0]
join=int(rows[start+case['guard']].op_str,16)
settings={}
destinations=[]

def memory(text,reg=None):
    match=re.fullmatch(r'dword ptr \[(0x[0-9a-f]+)\]'+(f', {reg}' if reg else ''),text)
    assert match,text
    return int(match[1],16)

def constant(text):
    return pe.get_dword_at_rva(text-base)

def read_code(address):
    info=rows[address]
    return info,address+info.size

def group(offset):
    cursor=start+offset
    pairs=[]
    for _ in range(14):
        load,cursor=read_code(cursor)
        read,cursor=read_code(cursor)
        save,cursor=read_code(cursor)
        assert load.mnemonic==read.mnemonic==save.mnemonic=='mov'
        assert load.op_str.startswith('eax, ') and read.op_str=='eax, dword ptr [eax]'
        pairs.append((memory(save.op_str,'eax'),constant(memory(load.op_str[5:]))))
    assert cursor == join or rows[cursor].op_str==f'0x{join:x}'
    return pairs

for slot,offset in enumerate(case['targets']):
    if start+offset==join:continue
    settings[slot]=group(offset)
    if not destinations:
        destinations=[destination for destination,_ in settings[slot]]
    else:
        assert destinations==[destination for destination,_ in settings[slot]]

functions=[]
cursor=join
for destination in destinations:
    addr,cursor=read_code(cursor)
    first,cursor=read_code(cursor)
    arg,cursor=read_code(cursor)
    second,cursor=read_code(cursor)
    assert addr.mnemonic==arg.mnemonic=='mov' and addr.op_str.startswith('eax, 0x')
    assert first.mnemonic==second.mnemonic=='call' and (first.op_str,second.op_str)==('0x4149dc','0x4149f0')
    assert memory(arg.op_str.removeprefix('edx, '))==destination
    functions.append((int(addr.op_str[5:],16),destination))
assert cursor==end-1

selector=constant(memory(rows[0x41793D].op_str.removeprefix('eax, ')))
imports={src for bindings in settings.values() for _,src in bindings}
units=[]
u='FastCodeDispatchInit'
g='GCFastCodeDispatchInit'
dep=lambda x:f'dep_{x:08X}'
lines=[f'unit {u};','interface','procedure KeepUnit;']
lines += [f'var {dep(va)}: Pointer;' for va in destinations]
lines += ['implementation',f'uses {g};','','procedure KeepUnit; begin end;',
          'function dep_004149DC(Entry: Pointer): Pointer; begin Result := nil; end;',
          'procedure dep_004149F0(Entry, Replacement: Pointer); begin end;']
lines += [f'procedure {dep(entry)}; begin end;' for entry,_ in functions]
lines += ['','initialization',f'  case {dep(selector)} of']
for slot,bindings in settings.items():
    lines.append(f'    {slot}: begin')
    lines.extend(f'      {dep(dest)} := {dep(src)};' for dest,src in bindings)
    lines.append('    end;')
lines += ['  end;']
lines += [f'  dep_004149F0(dep_004149DC(@{dep(entry)}), {dep(destination)});' for entry,destination in functions]
lines += ['end.','']
extra=[f'unit {g};','interface',f'var {dep(selector)}: Byte;']
extra += [f'var {dep(va)}: Pointer;' for va in sorted(imports)]
extra += ['implementation','end.','']
units.append(dict(va=start,key=f'{start:08X}',size=end-start,name='_Unit29.Initialization',unit=u,text='\n'.join(lines),symbol=f'{u}.{u}',keep='@KeepUnit',extra={g:'\n'.join(extra)},profile='d7-guarded-dense-case-v1'))

(out/'native28-fastcode-items.json').write_text(json.dumps(units))
print('CPU choices',list(settings),'selected dispatch slots',len(destinations),'candidate bytes',end-start)
