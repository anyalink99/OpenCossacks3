import json,re,sys,struct
import pefile
pe=pefile.PE('C:/cossacks-deep/decomp/game/cossacks.exe',fast_load=True);img=pe.get_memory_mapped_image();B=pe.OPTIONAL_HEADER.ImageBase
def lit(va):
    rc,ln=struct.unpack_from('<iI',img,va-8-B)
    assert rc==-1 and 0<ln<4096 and img[va-B+ln]==0
    return img[va-B:va-B+ln]
def pas(bs):
    out=[];run=''
    for ch in bs:
        if 32<=ch<127:
            run+=chr(ch)*(2 if ch==39 else 1)
        else:
            if run: out.append("'"+run+"'");run=''
            out.append('#%d'%ch)
    if run: out.append("'"+run+"'")
    return '+'.join(out) if len(out)>1 and any(o.startswith('#') for o in out) else ''.join(out)
