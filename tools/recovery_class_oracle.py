"""Class-layout oracle from the native EXE's Delphi metadata (discovery only, no source credit).

For every class VMT in CODE: name, unit (class RTTI), instance size, parent, and a field map
from the managed-field init table (strings, interfaces, dynamic arrays, variants) and from
published property RTTI (field-backed getters/setters with property name and type), plus the
addresses of method getters/setters by property name.

    python tools/recovery_class_oracle.py OUTPUT.json
"""
import struct,json,sys
import pefile
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
pe=pefile.PE(str(ROOT/'decomp/game/cossacks.exe'),fast_load=True);base=pe.OPTIONAL_HEADER.ImageBase
img=pe.get_memory_mapped_image()
def d(va):
    o=va-base
    return struct.unpack_from('<I',img,o)[0] if 0<=o<=len(img)-4 else None
def b(va): return img[va-base]
def w(va): return struct.unpack_from('<H',img,va-base)[0]
def ss(va): n=b(va); return img[va-base+1:va-base+1+n].decode('latin1')
KIND={1:'Integer',2:'Char',3:'Enum',4:'Float',5:'ShortString',6:'Set',7:'Class',8:'Method',9:'WChar',10:'AnsiString',11:'WideString',12:'Variant',13:'array',14:'record',15:'interface',16:'Int64',17:'dynarray'}
code=[s for s in pe.sections if s.Name.startswith(b'CODE')][0]
lo=base+code.VirtualAddress;hi=lo+code.Misc_VirtualSize
classes={}
for x in range(lo,hi-80,4):
    v=x+76
    if d(x)!=v: continue
    try: name=ss(d(v-44)); size=d(v-40)
    except Exception: continue
    if not name or not name.isidentifier(): continue
    c=dict(name=name,size=size,parent=None,unit=None,managed=[],props=[])
    p=d(v-36)
    if p: c['parent']=d(p)
    it=d(v-64)
    if it:
        try:
            nl=b(it+1);td=it+2+nl;cnt=d(td+4)
            for i in range(cnt):
                pp,off=d(td+8+8*i),d(td+12+8*i);t=d(pp)
                c['managed'].append((off,KIND.get(b(t),str(b(t))),ss(t+1)))
        except Exception: pass
    ti=d(v-60)
    if ti:
        try:
            nl=b(ti+1);td=ti+2+nl
            # tkClass: ClassType, ParentInfo, PropCount(word), UnitName, then PropData
            c['unit']=ss(td+10)
            pd=td+10+1+b(td+10);n=w(pd);q=pd+2
            for i in range(n):
                ptype,getp,setp=d(q),d(q+4),d(q+8)
                nm=ss(q+26);t=d(ptype) if ptype else None
                tk=KIND.get(b(t),'?') if t else '?'
                tn=ss(t+1) if t else '?'
                fld=lambda a: (a & 0xFFFFFF) if a and (a>>24)==0xFF else None
                c['props'].append(dict(name=nm,type=tn,kind=tk,get_field=fld(getp),set_field=fld(setp),getter=None if fld(getp) is not None else getp,setter=None if fld(setp) is not None else setp))
                q=q+26+1+b(q+26)
        except Exception: pass
    classes[v]=c
def chain(v):
    out=[];seen=set()
    while v in classes and v not in seen: seen.add(v);out.append(v);v=classes[v]['parent']
    return out
res={}
for v,c in classes.items():
    fields={}
    for a in reversed(chain(v)):
        for off,k,tn in classes[a]['managed']: fields[off]=dict(type=tn,kind=k,src='init')
        for p in classes[a]['props']:
            for f in (p['get_field'],p['set_field']):
                if f is not None: fields.setdefault(f,{}).update(type=p['type'],kind=p['kind'],prop=p['name'])
    res[hex(v)]=dict(name=c['name'],unit=c['unit'],size=c['size'],parent=hex(c['parent']) if c['parent'] else None,fields={hex(k):v for k,v in sorted(fields.items())},
                     methods={p['name']:dict(getter=hex(p['getter']) if p['getter'] else None,setter=hex(p['setter']) if p['setter'] else None) for p in c['props'] if p['getter'] or p['setter']})
json.dump(res,open(sys.argv[1],'w'),indent=0)
print(len(res),sum(len(r['fields']) for r in res.values()),sum(1 for r in res.values() if r['unit']))
