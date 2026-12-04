"""Fresh DCC32 witness of the typed-constant literal block tail (pinned compiler, no game bytes; Q-EXECD-4).

The fixture is the one of typed-constant-literal-fill-20261204/witness.py (Q-EXECD-2), unchanged; this copy adds the
check of the block end.

The fixture has 16 units. Each declares one type and a typed constant `Lits<k>: array[0..1] of AnsiString`; the
program references the type (ClassName / TypeInfo) so that its type information or VMT is linked. Kinds:
* `prop`:    TPersistent descendant with one published property (class TypeInfo ending with the PropInfo name 'A');
* `noprops`: TPersistent descendant without own published properties (TypeInfo ending with unit name, count 0);
* `plain`:   TObject descendant (VMT ending with the class name);
* `enum`:    enumeration (tkEnumeration TypeInfo ending with the unit name).
Type names of growing length move the end of the preceding record through all four alignments; the second literal
has 1-4 characters, which moves the block end through all four alignments.
The check requires, in every unit: between the two literals of the block zero bytes only; after the block's last
literal zero bytes only up to the unit's next procedure Get<k> (MAP public), which starts on the next four-byte
boundary, with 1-, 2- and 3-byte zero tails present; and, where the block follows the record, the record end, then
exactly the code fill 90 / 8B C0 / 8D 40 00 up to the first literal (the Q-EXECD-2 result, kept as a cross-check).
"""
from pathlib import Path
import re
import struct
import subprocess
import tempfile

KINDS = ('prop', 'noprops', 'plain', 'enum')
COUNT = 16
CODE_FILL = {0: b'', 1: b'\x90', 2: b'\x8b\xc0', 3: b'\x8d\x40\x00'}


def require(test, message):
    if not test:
        raise ValueError(message)


def unit(k):
    kind, name = KINDS[k % 4], 'T' + 'Q' * (k + 1)
    uses = 'uses Classes;\n' if kind in ('prop', 'noprops') else ''
    if kind == 'prop':
        decl = '  %s = class(TPersistent)\n  private\n    FA: Integer;\n  published\n    property A: Integer read FA write FA;\n  end;' % name
    elif kind == 'noprops':
        decl = '  %s = class(TPersistent)\n  private\n    FA: Integer;\n  end;' % name
    elif kind == 'plain':
        decl = '  %s = class(TObject)\n    FX: Integer;\n  end;' % name
    else:
        decl = '  %s = (e%da, e%db);' % (name, k, k)
    first, second = 'x' * (k + 2), 'y' * (k % 4 + 1)
    text = ('unit W%d;\ninterface\n%stype\n%s\nconst\n  Lits%d: array[0..1] of AnsiString = (\'%s\', \'%s\');\n'
            'function Get%d(I: Integer): AnsiString;\nimplementation\nfunction Get%d(I: Integer): AnsiString;\n'
            'begin\n  Result := Lits%d[I];\nend;\nend.\n') % (k, uses, decl, k, first, second, k, k, k)
    return kind, name, text, first.encode(), second.encode()


def ending(k, kind, name):
    """Bytes that end the record emitted right before the block (fixture-specific)."""
    unit_name = ('W%d' % k).encode()
    if kind == 'prop':
        return b'\x01A'
    if kind == 'noprops':
        return bytes([len(unit_name)]) + unit_name + b'\x00\x00'
    if kind == 'plain':
        return bytes([len(name)]) + name.encode()
    return bytes([len(unit_name)]) + unit_name


def compile_fixture(compiler):
    with tempfile.TemporaryDirectory(prefix='typedconst-') as temp:
        work = Path(temp)
        refs = []
        for k in range(COUNT):
            kind, name, text, _, _ = unit(k)
            (work / ('W%d.pas' % k)).write_text(text, encoding='ascii', newline='\n')
            refs.append('  P := TypeInfo(%s);' % name if kind == 'enum' else '  Write(%s.ClassName);' % name)
        program = ('program TypedConst;\nuses %s;\nvar P: Pointer;\nbegin\n%s\n  Write(%s, Integer(P));\nend.\n'
                   % (', '.join('W%d' % k for k in range(COUNT)), '\n'.join(refs),
                      ' + '.join('Get%d(0)' % k for k in range(COUNT))))
        (work / 'TypedConst.dpr').write_text(program, encoding='ascii', newline='\n')
        subprocess.run([str(compiler / 'bin/DCC32.EXE'), '-B', '-Q', '-GD', '-U' + str(compiler / 'lib'),
                        'TypedConst.dpr'], cwd=work, check=True, capture_output=True, creationflags=0x08000000)
        return (work / 'TypedConst.exe').read_bytes(), (work / 'TypedConst.map').read_text('latin-1')


def check(compiler):
    image, mapping = compile_fixture(compiler)
    pe = struct.unpack_from('<I', image, 0x3c)[0]
    opt = struct.unpack_from('<H', image, pe + 20)[0]
    _, _, rva, _, raw = struct.unpack_from('<8sIIII', image, pe + 24 + opt)
    segments = {m.group(3): (int(m.group(1), 16), int(m.group(2), 16)) for m in re.finditer(
        r'^ 0001:([0-9A-F]{8}) ([0-9A-F]{8}) C=CODE\s+S=\.text\s+G=\(none\)\s+M=(W\d+)', mapping, re.M)}
    require(len(segments) == COUNT, 'Fixture units missing from the MAP')
    publics = {m.group(2): int(m.group(1), 16) for m in re.finditer(r'^ 0001:([0-9A-F]{8})\s+(Get\d+)$', mapping, re.M)}
    code_fills, zero_fills, tail_fills, units = set(), set(), set(), 0
    for k in range(COUNT):
        kind, name, _, first, second = unit(k)
        start, size = segments['W%d' % k]
        body = image[raw + start:raw + start + size]
        lit1 = b'\xff\xff\xff\xff' + struct.pack('<I', len(first)) + first + b'\x00'
        lit2 = b'\xff\xff\xff\xff' + struct.pack('<I', len(second)) + second + b'\x00'
        i, j = body.find(lit1), body.find(lit2)
        require(i >= 0 and j > i and body.count(lit1) == 1, 'Literal block of W%d' % k)
        require((start + i) % 4 == 0 and (start + j) % 4 == 0, 'Unaligned literal in W%d' % k)
        between = body[i + len(lit1):j]
        require(between == bytes(len(between)) and len(between) == (-(start + i + len(lit1))) % 4,
                'Literals of W%d are not zero-padded' % k)
        zero_fills.add(len(between))
        end = j + len(lit2)
        proc = publics.get('Get%d' % k, -1) - start
        require(proc == end + (-(start + end)) % 4, 'Get%d does not follow the block of W%d on the next boundary' % (k, k))
        require(body[end:proc] == bytes(proc - end), 'The tail of the block of W%d is not zero' % k)
        tail_fills.add(proc - end)
        if i == 0:
            continue  # the record was placed elsewhere: the block opens the unit segment
        tail = ending(k, kind, name)
        found = None
        for gap in range(4):
            if body[i - gap - len(tail):i - gap] == tail and body[i - gap:i] == CODE_FILL[gap]:
                found = gap
                break
        require(found is not None, 'W%d (%s): the block does not follow the record with the code fill' % (k, kind))
        code_fills.add(found)
        units += 1
    require({1, 2, 3} <= code_fills, 'Fixture lacks 1-, 2- and 3-byte code fills: %r' % sorted(code_fills))
    require({1, 2, 3} <= zero_fills, 'Fixture lacks zero padding inside a block: %r' % sorted(zero_fills))
    require({1, 2, 3} <= tail_fills, 'Fixture lacks 1-, 2- and 3-byte zero tails: %r' % sorted(tail_fills))
    return dict(tail_fills=sorted(tail_fills), code_fills=sorted(code_fills), zero_fills=sorted(zero_fills),
                units_after_record=units, units=COUNT)


if __name__ == '__main__':
    import json
    import sys
    print(json.dumps(check(Path(sys.argv[1]))))
