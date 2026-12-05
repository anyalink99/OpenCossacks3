"""Fresh DCC32 witness: Delphi 7 aligns type-information records with the code fill.

The fixture references the TypeInfo of enumerations and a set whose records end 0-3 bytes before a
four-byte boundary. Every record is found by its PPTypeInfo self cell (a dword holding the VA of the
following kind byte); enumeration and set records are parsed to their end from TypInfo.pas layout,
and the bytes up to the next self cell must be 90 / 8B C0 / 8D 40 00. No game bytes are used.
"""
from pathlib import Path
import struct
import subprocess
import tempfile

PROGRAM = '''program TypeFill;
type
  TE1 = (aa, bb, ccc);
  TE2 = (xx, yyyy);
  TE3 = (q1, q2, q3, q4, q5);
  TS = set of TE3;
  TR = record S: AnsiString; I: Integer; end;
  TM = procedure(Sender: TObject; X: Integer) of object;
  TE4 = (z1, z22);
  TE5 = (w1);
begin
  Write(Integer(TypeInfo(TE1)), Integer(TypeInfo(TE2)), Integer(TypeInfo(TE3)), Integer(TypeInfo(TS)),
        Integer(TypeInfo(TR)), Integer(TypeInfo(TM)), Integer(TypeInfo(TE4)), Integer(TypeInfo(TE5)));
end.
'''
CODE_FILL = {0: b'', 1: b'\x90', 2: b'\x8b\xc0', 3: b'\x8d\x40\x00'}


def require(test, message):
    if not test:
        raise ValueError(message)


def short(image, at):
    return at + 1 + image[at]


def record_end(image, at):
    """End of an enumeration (3) or set (6) record starting at its kind byte."""
    kind = image[at]
    p = short(image, at + 1)  # name
    if kind == 3:
        p += 1 + 4 + 4 + 4  # OrdType, MinValue, MaxValue, BaseType
        lo, hi = struct.unpack_from('<ii', image, p - 12)
        for _ in range(hi - lo + 1):
            p = short(image, p)
        return short(image, p)  # unit name
    if kind == 6:
        return p + 1 + 4  # OrdType, CompType
    return None


def check(compiler):
    with tempfile.TemporaryDirectory(prefix='typefill-') as temp:
        work = Path(temp)
        (work / 'TypeFill.dpr').write_text(PROGRAM, encoding='ascii', newline='\n')
        subprocess.run([str(compiler / 'bin/DCC32.EXE'), '-B', '-Q', '-U' + str(compiler / 'lib'), 'TypeFill.dpr'],
                       cwd=work, check=True, capture_output=True)
        image = (work / 'TypeFill.exe').read_bytes()
    pe = struct.unpack_from('<I', image, 0x3c)[0]
    base = struct.unpack_from('<I', image, pe + 52)[0]
    opt = struct.unpack_from('<H', image, pe + 20)[0]
    _, _, rva, size, raw = struct.unpack_from('<8sIIII', image, pe + 24 + opt)
    cells = []
    for name in (b'TE1', b'TE2', b'TE3', b'TS', b'TR', b'TM', b'TE4', b'TE5'):
        hits = [k for k in range(raw, raw + size - 4) if image[k + 1:k + 2 + len(name)] == bytes([len(name)]) + name
                and struct.unpack_from('<I', image, k - 4)[0] == base + rva + k - raw]
        require(len(hits) == 1, 'Fixture type information of %s' % name.decode())
        cells.append(hits[0] - 4)
    cells.sort()
    seen = set()
    for cell, following in zip(cells, cells[1:]):
        end = record_end(image, cell + 4)
        if end is None:
            continue
        gap = following - end
        require(0 <= gap <= 3 and following % 4 == 0 and image[end:following] == CODE_FILL[gap],
                'Fill before type information differs from the code fill')
        seen.add(gap)
    require({1, 2, 3} <= seen, 'Fixture lacks 1-, 2- and 3-byte fills: %r' % sorted(seen))
    return dict(fills=sorted(seen), records=len(cells))


if __name__ == '__main__':
    import json
    import sys
    print(json.dumps(check(Path(sys.argv[1]))))
