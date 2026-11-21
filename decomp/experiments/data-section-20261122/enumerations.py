"""Match complete compiler RTTI enumerations against relocated source-name arrays."""
import re
import struct
from objects import blob

def discover(pe,relocs,refs):
    base=pe.OPTIONAL_HEADER.ImageBase
    def string(va):
        size=blob(pe,va,1)
        if not size:return '',va
        s=blob(pe,va+1,size[0])
        if not re.fullmatch(rb'[A-Za-z_]\w{0,180}',s):return '',va
        return s.decode('ascii'),va+1+len(s)
    enums={}
    for ptr in sorted(relocs):
        va=ptr+4
        if ptr not in refs.get(va,()) or blob(pe,va,1)!=b'\x03':continue
        name,q=string(va+1)
        if not name:continue
        typ,low,high,back=struct.unpack('<BiiI',blob(pe,q,13))
        if typ>5 or low or not 1<=high<512 or back!=ptr:continue
        items=[];q+=13
        for _ in range(high+1):
            item,q=string(q)
            if not item:break
            items.append(item)
        unit,q=string(q)
        if len(items)==high+1 and unit:enums.setdefault(items[0],[]).append((name,unit,items,ptr))
    found=[]
    for cell in sorted(a for a in relocs if 0x8f2000<=a<0x8fb9ec):
        pool=int.from_bytes(blob(pe,cell,4),'little')
        if not 0x401000<pool<0x8f2000:continue
        h,n=struct.unpack('<iI',blob(pe,pool-8,8))
        if h!=-1 or not 1<=n<=180:continue
        name=blob(pe,pool,n).decode('ascii',errors='replace')
        for typ,unit,items,ptr in enums.get(name,()):
            pos=pool
            for i,item in enumerate(items):
                char=item.encode('ascii')
                if (cell+4*i not in relocs or blob(pe,cell+4*i,4)!=struct.pack('<I',pos) or
                    blob(pe,pos-8,len(char)+9)!=struct.pack('<iI',-1,len(char))+char+b'\0'):break
                pos=((pos+len(char)+4)&~3)+8
            else:found.append(dict(va=cell,type=typ,unit=unit,members=items,pool=pool,rtti=ptr))
    return found
