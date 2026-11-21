"""Translate DIB geometry, palettes, logical pixel coordinates and transparency planes."""
import struct
from emitter import Stream
import raster

def stride(width,bits):return ((width*bits+31)//32)*4

def decode(raw, path, masked):
    header_size,w,total,planes,bits,compression,size,xppm,yppm,used,important=struct.unpack_from('<IiiHHIIiiII',raw)
    if header_size!=40 or planes!=1 or compression or w<=0 or total<=0 or bits not in (1,4,32):
        raise ValueError('Unsupported DIB geometry')
    h=total//2 if masked else total
    palette_size=(used or 1<<bits) if bits<32 else 0
    colors=raw[40:40+4*palette_size];p=40+len(colors)
    if any(colors[3::4]):raise ValueError('Nonzero reserved palette fields')
    palette=b''.join(colors[i:i+3][::-1] for i in range(0,len(colors),4)) if colors else None
    pixel_size=h*stride(w,bits)
    extents={'zero':0,'color':pixel_size,'combined':pixel_size+(h*stride(w,1) if masked else 0)}
    size_mode=next((k for k,v in extents.items() if v==size),None)
    # Some stock cursors declare both unpadded pixel planes at a different nominal size.
    spec=dict(image=path.name,bits=bits,declared_colors=used,important_colors=important,
              pixels_per_meter=[xppm,yppm],image_size=size_mode or 'explicit')
    if size_mode is None:spec['declared_image_bytes']=size
    def rows(at,bpp):
        row_size=stride(w,bpp);result=[]
        for y in reversed(range(h)):
            line=raw[at+y*row_size:at+(y+1)*row_size]
            if bpp==32:
                result.append(b''.join(bytes((r,g,b,a)) for b,g,r,a in struct.iter_unpack('BBBB',line)))
            else:
                result.append(bytes((line[x*bpp//8]>>(8-bpp-x*bpp%8))&((1<<bpp)-1) for x in range(w)))
        return result
    colors=rows(p,bits)
    if bits==32 and all(not any(row[3::4]) for row in colors):
        spec['reserved_alpha']=0
        visible=[]
        for row in colors:
            row=bytearray(row);row[3::4]=bytes([255])*w;visible.append(row)
        colors=visible
    raster.save(path,w,colors,4 if bits==32 else 1,palette)
    p+=pixel_size
    if masked:
        mask=path.with_name(path.stem+'-mask.png')
        raster.save(mask,w,[bytes(i*255 for i in row) for row in rows(p,1)],1)
        spec['mask']=mask.name;p+=h*stride(w,1)
    if p!=len(raw):raise ValueError('Unconsumed DIB bytes')
    return spec

def encode(source,spec,bmp=False):
    w,h,mode,rows,palette=raster.load(source/spec['image'])
    bits=spec['bits'];masked='mask' in spec
    if (bits==32 and mode!=6) or (bits<32 and mode!=3):raise ValueError('Changed PNG color model')
    psize=0 if bits==32 else spec['declared_colors'] or 1<<bits
    if psize and (not palette or len(palette)<psize*3):raise ValueError('Missing indexed palette')
    size=h*stride(w,bits);mask_size=h*stride(w,1) if masked else 0
    stated={'zero':0,'color':size,'combined':size+mask_size,'explicit':spec.get('declared_image_bytes')}[spec['image_size']]
    out=Stream()
    if bmp:
        pixel_offset=14+40+4*psize
        out.string('BM','Windows bitmap signature')
        out.dword(pixel_offset,'ImageList writer stores header length in bfSize')
        out.dword(0,'reserved');out.dword(pixel_offset,'offset to pixels')
    out.nums(4,[40,w,h*(2 if masked else 1)],'DIB header length, width, stored height',10)
    out.nums(2,[1,bits],'planes and bit depth',10)
    out.nums(4,[0,stated,*spec['pixels_per_meter'],spec['declared_colors'],spec['important_colors']],
             'BI_RGB, declared image size, resolution and palette counts')
    if palette:
        out.nums(4,[int.from_bytes(palette[i:i+3],'big') for i in range(0,psize*3,3)],'RGBQUAD palette')
    def pixels(lines,bpp,plane):
        for y in reversed(range(h)):
            line=lines[y];label=f'{plane} row {y}'
            if bpp==32:
                if 'reserved_alpha' in spec and any(a!=255 for a in line[3::4]):
                    raise ValueError('This DIB uses a separate transparency mask')
                out.nums(4,[(spec.get('reserved_alpha',a)<<24)|(r<<16)|(g<<8)|b
                            for r,g,b,a in struct.iter_unpack('BBBB',line)],label)
            else:
                packed=bytearray((w*bpp+7)//8)
                for x,v in enumerate(line):
                    if v>=(1<<bpp):raise ValueError('Index outside DIB palette')
                    packed[x*bpp//8]|=v<<(8-bpp-x*bpp%8)
                out.nums(1,packed,label,2)
                out.zeros(stride(w,bpp)-len(packed),'DIB scanline alignment')
    pixels(rows,bits,spec['image'])
    if masked:
        mw,mh,mm,lines,_=raster.load(source/spec['mask'])
        if (mw,mh,mm)!=(w,h,0) or any(v not in (0,255) for row in lines for v in row):
            raise ValueError('Mask must be monochrome with the same geometry')
        pixels([bytes(v//255 for v in row) for row in lines],1,spec['mask'])
    return out
