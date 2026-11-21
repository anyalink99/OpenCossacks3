"""Typed source fields and their fixed-address NASM representation."""
from pathlib import Path
import hashlib
import struct

ROOT=Path(__file__).resolve().parents[3]
REC=ROOT/'decomp/recovered'
SRC=REC/'source-initialized-data'
def sha(data):return hashlib.sha256(data).hexdigest()
def require(test,reason):
    if not test:raise ValueError(reason)

class Object:
    def __init__(self,va,name,family,source):
        self.va=va;self.name=name;self.family=family;self.source=source
        self.data=bytearray()
        self.lines=['bits 32',f'; {name} derived from {source}']
        self.witnesses=[]

    def nums(self,fmt,values,label):
        values=list(values)
        width=struct.calcsize('<'+fmt)
        self.data.extend(struct.pack('<'+fmt*len(values),*values))
        op={1:'db',2:'dw',4:'dd',8:'dq'}[width]
        for i in range(0,len(values),12):
            group=values[i:i+12]
            fields=[f'__float{width*8}__({float(v)!r})' if fmt in 'fd' else str(v) for v in group]
            self.lines.append('    '+op+' '+', '.join(fields)+' ; '+label)

    def zero(self,n,label):
        if n:
            self.data.extend(bytes(n));self.lines.append(f'    times {n} db 0 ; {label}')

    def string(self,raw):
        self.data.extend(raw)
        self.lines.append("    db '"+raw.decode('ascii')+"'")

    def asm(self):return ('\n'.join(self.lines)+'\n').encode('ascii')

def blob(pe,va,size):
    return pe.get_data(va-pe.OPTIONAL_HEADER.ImageBase,size)
