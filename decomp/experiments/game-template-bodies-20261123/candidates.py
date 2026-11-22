import json,re,sys,collections
from pathlib import Path
ROOT=Path('C:/cossacks-deep');sys.path.insert(0,str(ROOT/'tools'));sys.path.insert(0,str(ROOT/'decomp/toolchain/c3'))
from recovery_compile_group import base
from address_link import image_bytes,relocation_types
import capstone
native=base.engine.load_image();rel=relocation_types(native)
idx=json.loads((ROOT/'decomp/reference/native_ranges.json').read_bytes())
acc=json.loads((ROOT/'recovery/accepted.json').read_bytes())
proj=json.loads((ROOT/'decomp/recovered/project.json').read_bytes())
sync=json.loads((ROOT/'.local/s30-sync.json').read_bytes())
taken=sorted([tuple(r) for f in acc['functions'] for r in f['ranges']]+[(f['va'],f['va']+f['size']) for l in [proj['pascal']]+proj['pascal_layers'] for f in l['functions']])
for c in sync['claims']:
    if c.get('status')=='active':
        for t in c.get('targets',[]):
            if isinstance(t,dict):taken.append((t.get('start',t.get('va')),t.get('end',t.get('va',0)+1)))
            elif isinstance(t,(list,tuple)):taken.append(tuple(t[:2]))
            elif isinstance(t,int):taken.append((t,t+1))
import bisect
taken.sort();ts=[a for a,_ in taken]
def busy(lo,hi):
    i=bisect.bisect_right(ts,hi)
    return any(a<hi and lo<b for a,b in taken[max(0,i-50):i])
idr={}
for off,label,addr in re.findall(r'^\s*0001:([0-9a-f]+)\s+(\S+)_([0-9a-f]{8})\s*$',(ROOT/'derived/cossacks_idr.map').read_text(encoding='latin1'),re.I|re.M):
    idr.setdefault(int(addr,16),label)
LIB=re.compile(r'^(system|sysutils|classes|controls|forms|graphics|windows|messages|variants|typinfo|math|strutils|dialogs|stdctrls|extctrls|comctrls|menus|buttons|imglist|actnlist|registry|inifiles|jpeg|syn|tnt|id|gl|osw|opengl|vector|geometry|spline|xcollection|persistentclasses|meshutils|applicationfileio|zlib|contnrs|commctrl|activex|comobj|shellapi|_unit\d+)',re.I)
md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True
out=[];units=collections.Counter()
for k,r in idx['ranges'].items():
    va=int(k);ch=r['chunks']
    if len(ch)!=1 or ch[0]['start']!=va:continue
    end=ch[0]['end'];n=end-va
    if not 8<=n<=96 or busy(va,end):continue
    name=idr.get(va,'')
    unit=name.split('.')[0] if '.' in name else ''
    if not unit or LIB.match(unit):continue
    if any(va<=a<end for a in range(va,end) if a in rel):continue
    code=image_bytes(native,va,n);ins=list(md.disasm(code,va))
    if sum(i.size for i in ins)!=n or ins[-1].mnemonic not in('ret','jmp'):continue
    if any(i.mnemonic.startswith('j') and i.op_str.startswith(('d','e','[')) for i in ins) or any(i.mnemonic=='call' and not i.op_str.startswith('0x') for i in ins):continue
    if any(i.mnemonic.startswith('f') for i in ins):continue
    units[unit]+=1
    out.append(dict(va=va,size=n,name=name,asm=[f'{i.mnemonic} {i.op_str}' for i in ins]))
print(len(out),sum(o['size'] for o in out));print(units.most_common(40))
json.dump(sorted(out,key=lambda o:o['size']),open(Path(__file__).with_name('cands.json'),'w'),indent=0)
