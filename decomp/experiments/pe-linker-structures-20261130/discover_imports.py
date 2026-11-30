"""One-time discovery: append the import list (library -> routine names) of the native directory to cossacks_pe.toml.

Reads the descriptors of decomp/game-g/cossacks.exe once; afterwards the TOML is the maintained source.
"""
import struct
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
TREE = HERE.parents[2]
ROOT = next(p for p in HERE.parents if (p / '.git').exists())
data = (ROOT / 'decomp/game-g/cossacks.exe').read_bytes()
SECTION_RVA, RAW = 0x507000, 0x4FC200


def at(rva):
    return RAW + rva - SECTION_RVA


def cstr(rva):
    o = at(rva)
    return data[o:data.index(b'\0', o)].decode('ascii')


lines = []
k = 0
while True:
    ilt, stamp, chain, name, iat = struct.unpack_from('<5I', data, RAW + 20 * k)
    if not (ilt or stamp or chain or name or iat):
        break
    assert ilt == stamp == chain == 0
    routines = []
    t = at(iat)
    while True:
        v = struct.unpack_from('<I', data, t)[0]
        if not v:
            break
        assert not v & 0x80000000
        assert data[at(v):at(v) + 2] == b'\0\0'
        routines.append(cstr(v + 2))
        t += 4
    lines.append('\n[[imports.library]]')
    lines.append('dll = "%s"' % cstr(name))
    lines.append('functions = [')
    for i in range(0, len(routines), 4):
        lines.append('  ' + ', '.join('"%s"' % r for r in routines[i:i + 4]) + ',')
    lines.append(']')
    k += 1
out = TREE / 'decomp/recovered/pe-linker/cossacks_pe.toml'
text = out.read_text(encoding='utf-8')
assert '[[imports.library]]' not in text
out.write_text(text + '\n'.join(lines) + '\n', encoding='utf-8', newline='\n')
print(k, 'libraries')
