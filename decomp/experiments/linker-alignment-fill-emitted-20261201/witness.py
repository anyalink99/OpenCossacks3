"""Fresh DCC32 witness of the code fill between two routines (pinned compiler, no game bytes).

The fixture declares routines without literal pools whose bodies end 1, 2 and 3 bytes before a four-byte
boundary. The detailed MAP gives every routine start. For every pair of consecutive fixture routines the bytes
between the final RET and the next routine must be the Delphi code fill 90 / 8B C0 / 8D 40 00, and all three
lengths must occur.
"""
from pathlib import Path
import re
import struct
import subprocess
import tempfile

PROGRAM = '''program CodeFill;
var I, J: Integer;
procedure R1; begin I := 1; end;
procedure R2; begin I := I + 1; end;
procedure R3; begin I := I + J; end;
procedure R4; begin I := I * 3; end;
procedure R5; begin J := I; I := 0; end;
procedure R6; begin Inc(I); end;
procedure R7; begin I := J - 7; end;
procedure R8; begin I := I xor J; J := 2; end;
procedure R9; begin end;
procedure Last; begin end;
begin R1; R2; R3; R4; R5; R6; R7; R8; R9; Last; Write(I, J); end.
'''
CODE_FILL = {1: b'\x90', 2: b'\x8b\xc0', 3: b'\x8d\x40\x00'}
NAMES = ('R1', 'R2', 'R3', 'R4', 'R5', 'R6', 'R7', 'R8', 'R9', 'Last')


def require(test, message):
    if not test:
        raise ValueError(message)


def compile_fixture(compiler):
    with tempfile.TemporaryDirectory(prefix='codefill-') as temp:
        work = Path(temp)
        (work / 'CodeFill.dpr').write_text(PROGRAM, encoding='ascii', newline='\n')
        subprocess.run([str(compiler / 'bin/DCC32.EXE'), '-B', '-Q', '-GD', '-U' + str(compiler / 'lib'),
                        'CodeFill.dpr'], cwd=work, check=True, capture_output=True)
        return (work / 'CodeFill.exe').read_bytes(), (work / 'CodeFill.map').read_text('latin-1')


def check(compiler):
    image, mapping = compile_fixture(compiler)
    pe = struct.unpack_from('<I', image, 0x3c)[0]
    opt = struct.unpack_from('<H', image, pe + 20)[0]
    _, _, rva, _, raw = struct.unpack_from('<8sIIII', image, pe + 24 + opt)
    at = {}
    for m in re.finditer(r'^ 0001:([0-9A-F]{8})\s+(\w+)\s*$', mapping, re.M):
        if m.group(2) in NAMES:
            at[m.group(2)] = int(m.group(1), 16)
    require(set(at) == set(NAMES), 'Fixture routines missing from the MAP')
    order = sorted(NAMES, key=at.get)
    seen = set()
    for name, following in zip(order, order[1:]):
        body = image[raw + at[name]:raw + at[following]]
        k = body.rfind(b'\xc3')
        require(k >= 0, 'No RET in ' + name)
        tail = body[k + 1:]
        require(len(tail) <= 3 and (at[name] + k + 1 + len(tail)) % 4 == 0, 'Routine %s is not followed by an alignment gap' % name)
        if tail:
            require(tail == CODE_FILL[len(tail)], 'Gap after %s is not the code fill' % name)
            seen.add(len(tail))
    require(seen == {1, 2, 3}, 'Fixture lacks 1-, 2- and 3-byte code fills: %r' % sorted(seen))
    return dict(code_fills=sorted(seen), routines=len(NAMES))


if __name__ == '__main__':
    import json
    import sys
    print(json.dumps(check(Path(sys.argv[1]))))
