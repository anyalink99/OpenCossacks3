"""Native image helpers shared by the lifters: operand kinds and AnsiString literals."""
import struct
from pathlib import Path
import pefile

ROOT = Path(__file__).resolve().parents[2]
pe = pefile.PE(str(ROOT / 'decomp/game/cossacks.exe'), fast_load=True)
IMG = pe.get_memory_mapped_image()
B = pe.OPTIONAL_HEADER.ImageBase
_code = [s for s in pe.sections if s.Name.startswith(b'CODE')][0]
CLO = B + _code.VirtualAddress
CHI = CLO + _code.Misc_VirtualSize


def kind(v):
    """LIT (AnsiString literal), CLS (class VMT), CODE, or G (global data)."""
    try:
        if struct.unpack_from('<i', IMG, v - 8 - B)[0] == -1:
            return 'LIT'
        if CLO <= v < CHI and struct.unpack_from('<I', IMG, v - B)[0] == v + 76:
            return 'CLS'
        return 'CODE' if CLO <= v < CHI else 'G'
    except Exception:
        return 'G'


def lit(va):
    rc, ln = struct.unpack_from('<iI', IMG, va - 8 - B)
    assert rc == -1 and 0 < ln < 4096 and IMG[va - B + ln] == 0
    return IMG[va - B:va - B + ln]


def pas(bs):
    """Pascal literal text for the bytes of an AnsiString literal."""
    out = []; run = ''
    for ch in bs:
        if 32 <= ch < 127:
            run += chr(ch) * (2 if ch == 39 else 1)
        else:
            if run:
                out.append("'" + run + "'"); run = ''
            out.append('#%d' % ch)
    if run:
        out.append("'" + run + "'")
    return '+'.join(out) if len(out) > 1 and any(o.startswith('#') for o in out) else ''.join(out)
