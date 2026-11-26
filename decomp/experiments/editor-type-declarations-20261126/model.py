"""Generate Delphi RTTI headers from class ancestry and typed names; no PE input is needed."""
import re
import struct


def short(value):
    raw=value.encode("ascii")
    if not raw or len(raw)>255 or not re.fullmatch(rb"[A-Za-z_][A-Za-z_0-9]*",raw):
        raise ValueError("Bad Delphi identifier")
    return bytes([len(raw)])+raw,f'db {len(raw)}, "{value}"'


def fields(types, place, kinds, selection):
    def total(key, visiting):
        if key in visiting:
            raise ValueError("Cyclic Delphi type inheritance")
        t=types[key]
        parent=t.get("ancestor")
        return len(t["published"])+(total(parent,visiting|{key}) if parent else 0)
    out=[]
    for off,key,role in selection:
        t=types[key]
        if role in ("name","unit"):
            data,asm=short(t[role])
        elif role=="kind":
            value=kinds.index(t["kind"])
            data,asm=bytes([value]),f"db {value} ; {t['kind']}"
        elif role in ("own_count","total_count"):
            value=len(t["published"]) if role=="own_count" else total(key,set())
            data,asm=struct.pack("<H",value),f"dw {value} ; published property count"
        elif role in ("self","vmt","parent"):
            if role=="self":
                value=place[key]["cell"]+4
                expr=f"{place[key]['cell']:#x}+4"
            elif role=="vmt":
                value=place[key]["vmt"];expr=f"{value:#x}"
            else:
                parent=t["ancestor"]
                value=place[parent]["cell"] if parent else 0
                expr=f"{value:#x}"
            data,asm=struct.pack("<I",value),"dd "+expr
        else:
            raise ValueError(role)
        out.append((off,key+"."+role,role,data,asm))
    return out
