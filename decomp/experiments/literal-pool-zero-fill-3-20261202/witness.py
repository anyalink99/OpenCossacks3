"""Fresh DCC32 witness of the literal-pool tail rule (pinned compiler, no game bytes).

The fixture declares routines that each read one AnsiString literal of length 4, 5, 6 and 7, so the
literal object (FFFFFFFF, length, text, 0) ends 3, 2, 1 and 0 bytes before the next four-byte boundary,
followed by routines without a pool. The detailed MAP gives every routine start. The check requires,
for every routine with a pool, the code, the literal object at the next four-byte boundary, then zero
bytes up to the next routine; and, for a routine without a pool, the code fill 90 / 8B C0 / 8D 40 00.
"""
from pathlib import Path
import re
import struct
import subprocess
import tempfile

PROGRAM = '''program PoolTail;
var S: AnsiString; I: Integer;
procedure P4; begin S := 'abcd'; end;
procedure P5; begin S := 'abcde'; end;
procedure P6; begin S := 'abcdef'; end;
procedure P7; begin S := 'abcdefg'; end;
procedure C1; begin I := I + 1; end;
procedure C2; begin I := I + 2; S := ''; end;
procedure C3; begin I := 3; end;
procedure C4; begin I := I * 5 + 7; end;
procedure Last; begin end;
begin P4; P5; P6; P7; C1; C2; C3; C4; Last; Write(S, I); end.
'''
CODE_FILL = {1: b'\x90', 2: b'\x8b\xc0', 3: b'\x8d\x40\x00'}


def require(test, message):
    if not test:
        raise ValueError(message)


def compile_fixture(compiler):
    with tempfile.TemporaryDirectory(prefix='pooltail-') as temp:
        work = Path(temp)
        (work / 'PoolTail.dpr').write_text(PROGRAM, encoding='ascii', newline='\n')
        subprocess.run([str(compiler / 'bin/DCC32.EXE'), '-B', '-Q', '-GD', '-U' + str(compiler / 'lib'),
                        'PoolTail.dpr'], cwd=work, check=True, capture_output=True)
        return (work / 'PoolTail.exe').read_bytes(), (work / 'PoolTail.map').read_text('latin-1')


def check(compiler):
    image, mapping = compile_fixture(compiler)
    pe = struct.unpack_from('<I', image, 0x3c)[0]
    opt = struct.unpack_from('<H', image, pe + 20)[0]
    _, _, rva, _, raw = struct.unpack_from('<8sIIII', image, pe + 24 + opt)
    names = ('P4', 'P5', 'P6', 'P7', 'C1', 'C2', 'C3', 'C4', 'Last')
    at = {}
    for m in re.finditer(r'^ 0001:([0-9A-F]{8})\s+(\w+)\s*$', mapping, re.M):
        if m.group(2) in names:
            at[m.group(2)] = int(m.group(1), 16)
    require(set(at) == set(names), 'Fixture routines missing from the MAP')
    order = sorted(names, key=at.get)
    seen = {'pool': set(), 'code': set()}
    for name, following in zip(order, order[1:]):
        lo, hi = raw + at[name], raw + at[following]
        body = image[lo:hi]
        if name.startswith('P'):
            text = ('abcdefg'[:int(name[1])]).encode()
            obj = b'\xff\xff\xff\xff' + struct.pack('<I', len(text)) + text + b'\0'
            k = body.find(obj)
            require(k > 0 and (at[name] + k) % 4 == 0 and body.count(obj) == 1, 'Pool object of ' + name)
            tail = body[k + len(obj):]
            require(len(tail) == (-(at[name] + k + len(obj))) % 4 and tail == bytes(len(tail)),
                    'Literal-pool tail of %s is not zero fill' % name)
            seen['pool'].add(len(tail))
        else:
            for size, fill in CODE_FILL.items():
                if body.endswith(b'\xc3' + fill) and (at[name] + len(body)) % 4 == 0:
                    seen['code'].add(size)
    require({1, 2, 3} <= seen['pool'], 'Fixture lacks 1-, 2- and 3-byte pool tails: %r' % sorted(seen['pool']))
    require(seen['code'], 'Fixture lacks a code-fill contrast')
    return dict(pool_tails=sorted(seen['pool']), code_fills=sorted(seen['code']), routines=len(names))


if __name__ == '__main__':
    import json
    import sys
    print(json.dumps(check(Path(sys.argv[1]))))
