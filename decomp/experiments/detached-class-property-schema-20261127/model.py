"""Generate Delphi published-property field values from an editable semantic declaration."""
import struct

ROLES = {"type":(0,4),"read":(4,4),"write":(8,4),"stored":(12,4),
         "index":(16,4),"default":(20,4),"ordinal":(24,2),"name":(26,None)}


def emit(name, role, declaration, bindings):
    if role=="name":
        token=name.encode("ascii")
        return bytes([len(token)])+token,f'db {len(token)}, "{name}"'
    if role=="type":
        type_name=declaration[role]
        value=bindings[type_name]
        return struct.pack("<I",value),f"dd {value:#x} ; RTTI cell {type_name}"
    if role=="ordinal":
        value=declaration[role]
        return struct.pack("<H",value),f"dw {value}"
    tag,*args=declaration[role]
    if tag=="field":
        offset,=args
        value=0xff000000|offset
        text=f"dd (0xff << 24) | {offset}"
    elif tag=="virtual":
        slot,=args
        value=0xfe000000|((slot*4)&65535)
        text=f"dd (0xfe << 24) | (({slot} * 4) & 0xffff)"
    elif tag in ("no_default","no_index"):
        value=0x80000000
        text="dd 1 << 31"
    elif tag in ("absent","never","always"):
        value=int(tag=="always")
        text=f"dd {value}"
    elif tag in ("default_value","property_index"):
        number,=args
        value=number & 0xffffffff
        text=f"dd {number}"
    else:
        raise ValueError("Unsupported Delphi property declaration")
    return struct.pack("<I",value),text
