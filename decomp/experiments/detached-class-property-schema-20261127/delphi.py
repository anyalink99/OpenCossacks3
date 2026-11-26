"""Read typed Delphi 7 RTTI, including its class identity, relocation sites and property accessors."""
from collections import defaultdict
from hashlib import sha256
import re
import struct
import pefile


def require(ok, why):
    if not ok:
        raise ValueError(why)


IDENT = re.compile(rb"[A-Za-z_][A-Za-z_0-9]*")


class DelphiImage:
    def __init__(self, data):
        self.data = data
        self.digest = sha256(data).hexdigest()
        pe = pefile.PE(data=data, fast_load=True)
        self.base = pe.OPTIONAL_HEADER.ImageBase
        self.sections = {s.Name.rstrip(b"\0").decode("ascii"):s for s in pe.sections}
        code = self.sections["CODE"]
        self.lo = self.base + code.VirtualAddress
        self.hi = self.lo + code.SizeOfRawData
        self.delta = self.lo - code.PointerToRawData
        reloc = self.sections[".reloc"]
        pos = reloc.PointerToRawData
        end = pos + pe.OPTIONAL_HEADER.DATA_DIRECTORY[5].Size
        self.reloc = {}
        while pos < end:
            page, size = struct.unpack_from("<II", data, pos)
            require(size >= 8 and size % 4 == 0 and pos + size <= end and page % 4096 == 0, "Bad relocation block")
            for at in range(pos+8,pos+size,2):
                word = struct.unpack_from("<H",data,at)[0]
                if word:
                    site = self.base + page + (word & 4095)
                    require(word>>12==3 and site not in self.reloc,"Bad PE HIGHLOW")
                    self.reloc[site] = at
            pos += size
        self.cells = defaultdict(list)
        self.types = {}
        for cell in self.reloc:
            if not self.lo <= cell <= self.hi-7 or self.u32(cell)!=cell+4:
                continue
            kind = data[cell-self.delta+4]
            name = self.ident(cell+5)
            if kind<=21 and name:
                key=(kind,name)
                self.cells[key].append(cell)
                self.types[cell]=key
        self.classes = {}
        for (kind,name), cells in self.cells.items():
            if kind != 7:
                continue
            for cell in cells:
                info=cell+4
                at=info+len(name)+2
                if at not in self.reloc:
                    continue
                vmt=self.u32(at)
                if not self.lo+76 <= vmt < self.hi:
                    continue
                backlink=self.u32(vmt-60)
                if backlink and (backlink!=info or vmt-60 not in self.reloc):
                    continue
                if not backlink and vmt-60 in self.reloc:
                    continue
                require(self.u32(vmt-76)==vmt and vmt-76 in self.reloc and vmt-44 in self.reloc,"VMT identity")
                require(self.ident(self.u32(vmt-44))==name,"VMT name")
                unit=self.ident(at+10)
                if not unit:
                    continue
                parent_cell=self.u32(vmt-36)
                parent=None
                if parent_cell:
                    require(vmt-36 in self.reloc and parent_cell in self.reloc,"VMT parent relocation")
                    pv=self.u32(parent_cell)
                    require(pv-76==parent_cell and pv-44 in self.reloc,"Parent identity")
                    parent=self.ident(self.u32(pv-44))
                if not backlink:
                    # An external type cell resolves its immediate ancestor twice:
                    # the reflected parent TypeInfo and the VMT parent cell.
                    parent_type=self.u32(at+4)
                    if not parent_cell or at+4 not in self.reloc or self.types.get(parent_type)!=(7,parent):
                        continue
                    class_field=parent_type+6+len(parent)
                    if class_field not in self.reloc or self.u32(class_field)!=pv:
                        continue
                pos=at+11+len(unit)
                own=self.u16(pos)
                total=self.u16(at+8)
                require(own<=total<=8192,"Property count")
                pos+=2
                props={}
                for _ in range(own):
                    prop=self.ident(pos+26)
                    require(prop and prop not in props and pos in self.reloc,"Invalid property declaration")
                    celltype=self.u32(pos)
                    # Some native type names contain namespace punctuation. Their field layout is skipped.
                    props[prop]=(pos,self.types.get(celltype))
                    pos+=27+len(prop)
                key=(unit,name)
                require(key not in self.classes,"Ambiguous qualified class name")
                self.classes[key]=dict(vmt=vmt,parent=parent,detached=not backlink,size=self.u32(vmt-40),total=total,own=own,props=props)

    def u32(self, va):
        require(self.lo<=va<=self.hi-4,"Pointer outside Delphi CODE section")
        return struct.unpack_from("<I", self.data, va-self.delta)[0]

    def u16(self, va):
        require(self.lo<=va<=self.hi-2,"WORD outside Delphi CODE section")
        return struct.unpack_from("<H", self.data, va-self.delta)[0]

    def ident(self, va):
        if not self.lo<=va<self.hi:
            return None
        at=va-self.delta
        raw=self.data[at+1:at+1+self.data[at]]
        return raw.decode("ascii") if IDENT.fullmatch(raw) else None
