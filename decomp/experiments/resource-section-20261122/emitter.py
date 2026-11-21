"""A fixed-layout NASM fragment and its independently serialized reference bytes."""
import struct

class Stream:
    def __init__(self):
        self.parts=[]
        self.size=0

    def add(self, raw, instruction, label):
        if raw:
            self.parts.append((self.size, bytes(raw), instruction+' ; '+ascii(label)))
            self.size+=len(raw)

    def nums(self,width,values,label,radix=16):
        values=list(values);limit=1<<(width*8)
        raw=b''.join((v%limit).to_bytes(width,'little') for v in values)
        fmt={2:bin,10:str,16:hex}[radix]
        self.add(raw,'    '+{1:'db',2:'dw',4:'dd'}[width]+' '+', '.join(fmt(v%limit) for v in values),label)

    def word(self,v,label):self.nums(2,[v],label)
    def dword(self,v,label):self.nums(4,[v],label)
    def string(self,text,label,wide=False):
        raw=text.encode('utf-16le' if wide else 'ascii')
        if not wide and all(32<=v<=126 and v!=39 for v in raw):
            self.add(raw,"    db '"+text+"'",label)
        elif wide:self.nums(2,struct.unpack('<'+'H'*(len(raw)//2),raw),label+' '+text)
        else:self.nums(1,raw,label)
    def zeros(self,n,label):
        if n<0:raise ValueError('Negative fill size')
        self.add(bytes(n),f'    times {n} db 0',label)
    def align(self,n,label):self.zeros(-self.size%n,label)
    def skip(self,n):
        if n<=0:raise ValueError('Invalid external storage')
        self.size+=n
    def extend(self,other):
        self.parts.extend((self.size+off,raw,line) for off,raw,line in other.parts)
        self.size+=other.size
