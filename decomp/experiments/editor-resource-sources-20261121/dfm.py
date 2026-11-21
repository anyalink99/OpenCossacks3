"""Emit a symbolic NASM representation of a Delphi 7 component stream."""
import io
import struct
from decimal import Decimal,localcontext

TAGS = 'Null List Int8 Int16 Int32 Extended String Ident False True Binary Set LString Nil Collection Single Currency Date WString Int64 UTF8String'.split()
def quoted(text):
    return '`'+text.replace('\\','\\\\').replace('`','\\`').replace('\r','\\r').replace('\n','\\n').replace('\t','\\t').replace('\0','\\0')+'`'

def byte_string(data):
    result=[]
    for b in data:
        if b in (9,10,13):result.append({9:'\\t',10:'\\n',13:'\\r'}[b])
        elif 32<=b<=126:result.append(('\\' if b in (92,96) else '')+chr(b))
        else:result.append('\\x%02x'%b)
    return '`'+''.join(result)+'`'

class Form:
    def __init__(self,data):
        self.stream=io.BytesIO(data)
        self.lines=['bits 32']+['%define va'+v+' '+str(i) for i,v in enumerate(TAGS)]
    def take(self,n):
        raw=self.stream.read(n)
        if len(raw)!=n:raise ValueError('Truncated form stream')
        return raw
    def byte(self):return self.take(1)[0]
    def peek(self):
        v=self.byte();self.stream.seek(-1,1);return v
    def string(self,label):
        n=self.byte();s=self.take(n)
        self.lines.append('    db '+str(n)+(', '+byte_string(s) if n else '')+' ; '+label)
        return s
    def prop_list(self):
        while self.peek():
            self.string('property');self.value()
        self.byte();self.lines.append('    db vaNull ; end properties')
    def value(self):
        tag=self.byte()
        if tag>=len(TAGS) or tag==10:raise ValueError('Unsupported or embedded binary DFM property')
        self.lines.append('    db va'+TAGS[tag])
        if tag in (0,8,9,13):return
        if tag in (2,3,4,16,19):
            size,op={2:(1,'db'),3:(2,'dw'),4:(4,'dd'),16:(8,'dq'),19:(8,'dq')}[tag]
            self.lines.append('    '+op+' '+str(int.from_bytes(self.take(size),'little',signed=True)))
        elif tag in (6,7):self.string(TAGS[tag])
        elif tag==11:
            while self.peek():self.string('set member')
            self.byte();self.lines.append('    db 0 ; end set')
        elif tag==1:
            while self.peek():self.value()
            self.value()
        elif tag==14:
            while self.peek():
                if self.peek()!=1:self.value()
                if self.byte()!=1:raise ValueError('Expected collection item')
                self.lines.append('    db vaList ; collection item');self.prop_list()
            self.byte();self.lines.append('    db vaNull ; end collection')
        elif tag in (12,18,20):
            size=int.from_bytes(self.take(4),'little');raw=self.take(size*(2 if tag==18 else 1))
            self.lines.append('    dd '+str(size))
            if size:
                self.lines.append('    db '+('__utf16le__('+quoted(raw.decode('utf-16le'))+')' if tag==18 else byte_string(raw)))
        elif tag in (5,15,17):
            if tag==5:
                mant,es=struct.unpack('<QH',self.take(10))
                with localcontext() as ctx:
                    ctx.prec=35
                    number=Decimal(mant)*(Decimal(2)**((es&32767)-16383-63))
                    if es&32768:number=-number
                    self.lines.append('    dt '+format(number,'.28e'))
            else:
                fmt,op=('<f','dd') if tag==15 else ('<d','dq')
                value=struct.unpack(fmt,self.take(struct.calcsize(fmt)))[0]
                self.lines.append('    '+op+' '+format(value,'.17e'))
        else:raise ValueError(TAGS[tag])
    def component(self):
        if self.peek()&0xf0==0xf0:
            flags=self.byte();self.lines.append(f'    db {flags} ; component flags')
            if flags&2:self.value()
        self.string('component class');self.string('component name')
        self.prop_list()
        while self.peek():self.component()
        self.byte();self.lines.append('    db 0 ; end children')
    def render(self):
        if self.take(4)!=b'TPF0':raise ValueError('Missing Delphi stream signature')
        self.lines.append("    db 'TPF0'");self.component()
        if self.stream.read(1):raise ValueError('Extra bytes after root component')
        return ('\n'.join(self.lines)+'\n').encode('utf-8')
