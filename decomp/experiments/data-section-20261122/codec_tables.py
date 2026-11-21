"""Semantic initializers for the DEFLATE and IJG codec tables in initialized DATA."""
import json
from itertools import accumulate
from objects import ROOT, REC, SRC, Object, blob, require

HERE='decomp/experiments/data-section-20261122/codec_tables.py'
JPEG='decomp/recovered/source-initialized-data/jpeg-tables.json'
OBJ=REC/'pascal-fast-script-98aa'

def objects(pe,refs,authoring=False):
    result=[]
    def table(va,name,fmt,values,unit=None,source=HERE):
        r=Object(va,name,'JPEG' if unit else 'zlib',source)
        r.nums(fmt,values,name)
        if unit:
            if not authoring:require(bytes(r.data) in (OBJ/(unit+'.obj')).read_bytes(),'Independent IJG initializer differs: '+name)
        else:
            require(va in refs,'Missing DEFLATE table reference: '+name)
        r.witnesses=refs.get(va,[])[:4]
        result.append(r)

    length_bits=[0]*8+[n for n in range(1,6) for _ in range(4)]
    distance_bits=[0]*4+[n for n in range(1,14) for _ in range(2)]
    def bases(first,bits):
        return list(accumulate([1<<n for n in bits],initial=first))[:-1]
    order=[16,17,18,0,8]+[n for d in range(1,8) for n in (8-d,8+d)]
    table(0x8f40ec,'cplens','I',bases(3,length_bits)+[258,0,0])
    table(0x8f4168,'cplext','I',length_bits+[0,192,192])
    table(0x8f41e4,'cpdist','I',bases(1,distance_bits))
    table(0x8f425c,'cpdext','I',distance_bits)
    table(0x8f4368,'extra_lbits','I',length_bits+[0])
    table(0x8f43dc,'extra_dbits','I',distance_bits)
    table(0x8f4454,'extra_blbits','I',[0]*16+[2,3,7])
    table(0x8f44a0,'bl_order','B',order)
    table(0x8f44f4,'border','I',order)
    table(0x8f45e4,'inflate_mask','I',[(1<<i)-1 for i in range(17)])
    for va,unit in [(0x8f4ec0,'jdhuff'),(0x8f4f40,'jdphuff')]:
        table(va,'extend_test','i',[0]+[1<<i for i in range(15)],unit)
        table(va+64,'extend_offset','i',[1-(1<<i) for i in range(16)],unit)
    def dither(x,y):
        threshold=0
        for bit in range(4):
            threshold=4*threshold+((0,3),(2,1))[(y>>bit)&1][(x>>bit)&1]
        return threshold
    table(0x8f4fc0,'ordered_dither_16x16','B',[dither(x,y) for y in range(16) for x in range(16)],'jquant1')
    factors=[1.0,1.387039845,1.306562965,1.175875602,1.0,0.785694958,0.541196100,0.275899379]
    for va,unit in [(0x8f50cc,'jddctmgr'),(0x8f566c,'jcdctmgr')]:
        table(va,'aanscales','H',[round(16384*y*x) for y in factors for x in factors],unit)
        table(va+128,'aanscalefactor','d',factors,unit)
    zigzag=[]
    for diagonal in range(15):
        row=[8*y+diagonal-y for y in range(max(0,diagonal-7),min(diagonal,7)+1)]
        zigzag.extend(reversed(row) if diagonal%2==0 else row)
    table(0x8f518c,'jpeg_natural_order','I',zigzag+[63]*16,'jutils')
    description=json.loads((ROOT/JPEG).read_bytes())
    for i,key in enumerate(('luminance','chrominance')):
        matrix=description['quantizers'][key]
        require(len(matrix)==8 and all(len(row)==8 for row in matrix),'Invalid DCT matrix')
        table(0x8f52cc+256*i,'quantizer '+key,'I',[v for row in matrix for v in row],'jcparam',JPEG)
    va=0x8f54cc
    for name in ('DC luminance','DC chrominance','AC luminance','AC chrominance'):
        groups=description['huffman_symbols_by_bit_length'][name]
        counts=[len(groups.get(str(i),[])) for i in range(17)]
        values=[int(symbol,16) for i in range(1,17) for symbol in groups.get(str(i),[])]
        require(len(set(values))==len(values)==(12 if name.startswith('DC') else 162)
                and sum(n<<(16-i) for i,n in enumerate(counts))<65536,'Invalid JPEG codebook')
        table(va,name+' code length counts','B',counts,'jcparam',JPEG)
        table(va+17,name+' symbols','B',values,'jcparam',JPEG)
        va+=17+len(values)
    return result
