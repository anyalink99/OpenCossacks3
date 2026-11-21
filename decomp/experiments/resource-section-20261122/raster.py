"""Read and write editable non-interlaced PNGs using only the recovery Python runtime."""
import binascii
import struct
import zlib

SIGNATURE = b'\x89PNG\r\n\x1a\n'
def chunk(kind, data):
    return struct.pack('>I', len(data)) + kind + data + struct.pack('>I', binascii.crc32(kind + data))

def save(path, width, rows, channels, palette=None):
    mode = 3 if palette is not None else {1:0, 4:6}[channels]
    header = struct.pack('>IIBBBBB', width,len(rows),8,mode,0,0,0)
    data = bytearray(SIGNATURE + chunk(b'IHDR',header))
    if palette is not None:
        data.extend(chunk(b'PLTE',palette))
    data.extend(chunk(b'IDAT',zlib.compress(b''.join(b'\0'+bytes(row) for row in rows),9)))
    path.write_bytes(data + chunk(b'IEND',b''))

def load(path):
    data=path.read_bytes()
    if not data.startswith(SIGNATURE):raise ValueError('Invalid PNG: '+str(path))
    pos=8; compressed=bytearray();palette=None
    while pos<len(data):
        n,=struct.unpack_from('>I',data,pos);kind=data[pos+4:pos+8];raw=data[pos+8:pos+8+n]
        if chunk(kind,raw)!=data[pos:pos+n+12]:raise ValueError('PNG CRC or size changed')
        pos+=n+12
        if kind==b'IHDR':
            w,h,depth,mode,comp,filt,interlace=struct.unpack('>IIBBBBB',raw)
            if not (0<w<=4096 and 0<h<=4096 and depth in (1,2,4,8) and mode in (0,3,6)
                    and (mode!=6 or depth==8) and (comp,filt,interlace)==(0,0,0)):
                raise ValueError('Expected indexed, grayscale or RGBA non-interlaced PNG')
        elif kind==b'PLTE':palette=raw
        elif kind==b'IDAT':compressed.extend(raw)
        elif kind==b'IEND':break
    channels=4 if mode==6 else 1
    stride=(w*channels*depth+7)//8;step=channels;stream=zlib.decompress(compressed)
    if len(stream)!=h*(stride+1):raise ValueError('PNG row extent mismatch')
    prior=bytes(stride);rows=[]
    for y in range(h):
        start=y*(stride+1);method=stream[start];row=bytearray(stream[start+1:start+1+stride])
        if method>4:raise ValueError('Bad PNG row filter')
        for x,value in enumerate(row):
            a=row[x-step] if x>=step else 0;b=prior[x];c=prior[x-step] if x>=step else 0
            p=a+b-c
            predictor=(0,a,b,(a+b)//2,min((a,b,c),key=lambda v:abs(p-v)))[method]
            row[x]=(value+predictor)&255
        prior=row
        if depth<8:
            mask=(1<<depth)-1
            row=bytes((row[i*depth//8]>>(8-depth-(i*depth%8)))&mask for i in range(w))
            if mode==0:row=bytes(v*255//mask for v in row)
        rows.append(bytes(row))
    return w,h,mode,rows,palette
