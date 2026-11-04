"""Independent binary32/math reference LUTs for the CPU fixture."""
import struct,math
f32=lambda x:struct.unpack('<f',struct.pack('<f',x))[0]
def include():
 gammas=[.05,.1,.5,1.,2.,3.,10.];factors=[0.,.5,1.,1.5,2.,100.]
 g=[[round(f32(255*f32(math.pow(f32(i/255),f32(10 if f32(t)<.1 else 1/f32(t))))))&255 for i in range(256)]for t in gammas]
 b=[[min(round(f32(f32(t)*i)),255)for i in range(256)]for t in factors];sqrt=[math.trunc(f32(255*math.sqrt(i*f32(1/255))))for i in range(256)]
 arr=lambda x:'('+','.join(str(v)for v in x)+')'
 s='{ Independent Python binary32/math reference values; not extracted from carrier code. }\nconst GammaValues:array[0..6]of Single=(0.05,0.1,0.5,1,2,3,10);\n BrightnessValues:array[0..5]of Single=(0,0.5,1,1.5,2,100);\n GoldenSqrt:array[0..255]of Byte='+arr(sqrt)+';\n GoldenGamma:array[0..6,0..255]of Byte=('+','.join(arr(x)for x in g)+');\n GoldenBrightness:array[0..5,0..255]of Byte=('+','.join(arr(x)for x in b)+');\n'
 return s.replace('),(','),\n(').replace(',255,',',255,\n').encode('ascii')
