"""Find complete named PE resource leaves inside tracked Windows .res containers."""
from collections import defaultdict
import struct
def key(entry):
    return str(entry.name) if entry.name is not None else entry.id

def leaves(data):
    pos=0
    while pos+8<=len(data):
        size,header=struct.unpack_from('<II',data,pos)
        end=pos+header
        if header<24 or end+size>len(data):return
        def ident(off):
            n=struct.unpack_from('<H',data,off)[0]
            if n==65535:return struct.unpack_from('<H',data,off+2)[0],off+4
            start=off
            while off+2<=end:
                if data[off:off+2]==b'\0\0':return data[start:off].decode('utf-16-le'),off+2
                off+=2
            raise ValueError('Malformed .res identifier')
        typ,p=ident(pos+8);name,p=ident(p)
        fixed=(p+3)&~3
        if fixed+16>end:return
        lang=struct.unpack_from('<H',data,fixed+6)[0]
        if size:yield (typ,name,lang),data[end:end+size]
        pos=(end+size+3)&~3

def matches(root,pe,mask,assets):
    by_id=defaultdict(list)
    for group in assets.values():
        for path,_,data in group:
            if not path.lower().endswith('.res'):continue
            try:
                for identity,payload in leaves(data):by_id[identity].append((path,payload))
            except (UnicodeError,ValueError,struct.error):continue
    for typ in pe.DIRECTORY_ENTRY_RESOURCE.entries:
        for name in typ.directory.entries:
            for lang in name.directory.entries:
                leaf=lang.data.struct
                a=pe.get_offset_from_rva(leaf.OffsetToData);size=leaf.Size
                if mask.count(1,a,a+size)!=size or not size:continue
                identity=key(typ),key(name),key(lang)
                candidates=[p for p,b in by_id.get(identity,[]) if b==pe.__data__[a:a+size]]
                if candidates:yield a,size,candidates
