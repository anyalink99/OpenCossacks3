"""Fresh DCC32 witness of the alignment fill around literal pools and class structures (pinned compiler, no game bytes).

Two fixtures, compiled with decomp/recovered/tools/Delphi7:
* `Pool`: procedures whose literal pools hold 1-byte and 3-byte set constants (`S := S + [x]`, `S := S - [x]`),
  Extended constants (1.7, 1.3, 0.1) and the Single constant 2.0, with 0-3 leading `B := n` statements (7 bytes each)
  so that the RET ends on every alignment. For every procedure (MAP public P<k>) the bytes up to the next procedure
  must be exactly: RET, zero bytes up to the four-byte aligned first literal, each literal followed by zero bytes up to
  the next four-byte boundary. Required: code->first-literal zero fills of 0, 1, 2 and 3 bytes and literal->literal
  zero fills of 1, 2 and 3 bytes.
* `Vmt`: units declaring `TArr<k> = array of ...` (names of growing length) and a class with one method. Required in
  every unit: the dynamic-array TypeInfo (ending with the unit name) is followed by the code fill 90 / 8B C0 / 8D 40 00
  up to the class VMT (first dword = its own address + 0x4C, vmtSelfPtr); the class name that ends the class data is
  followed by the code fill up to the method (MAP public <class>.M). Required: fills of 1, 2 and 3 bytes in both places.
"""
from pathlib import Path
import re
import struct
import subprocess
import tempfile

CODE_FILL = {0: b'', 1: b'\x90', 2: b'\x8b\xc0', 3: b'\x8d\x40\x00'}
EXT17 = bytes.fromhex('9a999999999999d9ff3f')
EXT13 = bytes.fromhex('66666666666666a6ff3f')
EXT01 = bytes.fromhex('cdccccccccccccccfb3f')
SINGLE2 = bytes.fromhex('00000040')
# (statements, literal pool in order of first use)
POOL = (
    ('  S1 := S1 + [1];\n  G := G * 1.7 + 2.0;\n', (b'\x02', EXT17, SINGLE2)),
    ('  S1 := S1 - [2];\n  G := G * 1.7 + 2.0;\n', (b'\x04', EXT17, SINGLE2)),
    ('  S3 := S3 + [17];\n  G := G * 1.7 + 2.0;\n', (b'\x00\x00\x02', EXT17, SINGLE2)),
    ('  S3 := S3 - [18];\n  G := G * 1.7 + 2.0;\n', (b'\x00\x00\x04', EXT17, SINGLE2)),
    ('  G := G * 1.7;\n  S1 := S1 + [3];\n  G := G + 2.0;\n', (EXT17, b'\x08', SINGLE2)),
    ('  G := G * 1.3 + 0.1;\n', (EXT13, EXT01)),
)
VMT_UNITS = 8


def require(test, message):
    if not test:
        raise ValueError(message)


def build(compiler, work, name, files):
    for file, text in files.items():
        (work / file).write_text(text, encoding='ascii', newline='\n')
    subprocess.run([str(compiler / 'bin/DCC32.EXE'), '-B', '-Q', '-GD', '-U' + str(compiler / 'lib'), name + '.dpr'],
                   cwd=work, check=True, capture_output=True, creationflags=0x08000000)
    image = (work / (name + '.exe')).read_bytes()
    pe = struct.unpack_from('<I', image, 0x3c)[0]
    opt = struct.unpack_from('<H', image, pe + 20)[0]
    base = struct.unpack_from('<I', image, pe + 52)[0]
    _, _, rva, _, raw = struct.unpack_from('<8sIIII', image, pe + 24 + opt)
    mapping = (work / (name + '.map')).read_text('latin-1')
    publics = {m.group(2): int(m.group(1), 16) for m in re.finditer(r'^ 0001:([0-9A-F]{8})\s+(\S+)$', mapping, re.M)}
    return image, mapping, publics, raw, base + rva


def pool_procedures():
    procs, calls = [], []
    for k in range(4 * len(POOL)):
        statements, _ = POOL[k % len(POOL)]
        lead = ''.join('  B := %d;\n' % (j + 1) for j in range(k // len(POOL)))
        procs.append('procedure P%d;\nbegin\n%s%send;\n' % (k, lead, statements))
        calls.append('  P%d;\n' % k)
    return ('program Pool;\ntype T1 = set of 0..7; T3 = set of 0..23;\nvar G: Extended; B: Byte; S1: T1; S3: T3;\n'
            '%s\nbegin\n%s  Write(G, B, Byte(S1), 17 in S3);\nend.\n' % ('\n'.join(procs), ''.join(calls)))


def check_pool(compiler, work):
    image, _, publics, raw, _ = build(compiler, work, 'Pool', {'Pool.dpr': pool_procedures()})
    count = 4 * len(POOL)
    lead_fills, inner_fills = set(), set()
    for k in range(count):
        start, end = publics['P%d' % k], publics['P%d' % (k + 1)] if k + 1 < count else None
        literals = POOL[k % len(POOL)][1]
        found = []
        stop = end if end is not None else start + 0x100
        for ret in range(start, stop):
            if image[raw + ret] != 0xC3:
                continue
            at, pads = ret + 1, []
            for literal in literals:
                pad = (-at) % 4
                if image[raw + at:raw + at + pad] != bytes(pad) or image[raw + at + pad:raw + at + pad + len(literal)] != literal:
                    break
                pads.append(pad)
                at += pad + len(literal)
            else:
                if end is None or (image[raw + at:raw + end] == bytes(end - at) and end - at < 4):
                    found.append(pads)
        require(len(found) == 1, 'P%d: the pool is not RET, zero fills and the literals' % k)
        lead_fills.add(found[0][0])
        inner_fills.update(found[0][1:])
    require({0, 1, 2, 3} <= lead_fills, 'Pool fixture lacks code->literal zero fills: %r' % sorted(lead_fills))
    require({1, 2, 3} <= inner_fills, 'Pool fixture lacks literal->literal zero fills: %r' % sorted(inner_fills))
    return dict(code_to_literal=sorted(lead_fills), literal_to_literal=sorted(inner_fills), procedures=count)


def vmt_units():
    files, uses, refs = {}, [], []
    for k in range(VMT_UNITS):
        cname, aname = 'T' + 'K' * (k + 1), 'T' + 'A' * (k + 1)
        files['V%d.pas' % k] = ('unit V%d;\ninterface\ntype\n  %s = array of Integer;\n  %s = class(TObject)\n  public\n'
                                '    F: %s;\n    procedure M;\n  end;\nimplementation\nprocedure %s.M;\nbegin\n'
                                '  SetLength(F, 1);\nend;\nend.\n') % (k, aname, cname, aname, cname)
        uses.append('V%d' % k)
        refs.append('  %s.Create.M;\n  P := TypeInfo(%s);\n' % (cname, aname))
    files['Vmt.dpr'] = ('program Vmt;\nuses %s;\nvar P: Pointer;\nbegin\n%s  Write(Integer(P));\nend.\n'
                        % (', '.join(uses), ''.join(refs)))
    return files


def check_vmt(compiler, work):
    image, mapping, publics, raw, va0 = build(compiler, work, 'Vmt', vmt_units())
    segments = {m.group(3): (int(m.group(1), 16), int(m.group(2), 16)) for m in re.finditer(
        r'^ 0001:([0-9A-F]{8}) ([0-9A-F]{8}) C=CODE\s+S=\.text\s+G=\(none\)\s+M=(V\d+)', mapping, re.M)}
    before_vmt, before_method = set(), set()
    for k in range(VMT_UNITS):
        cname = 'T' + 'K' * (k + 1)
        start, size = segments['V%d' % k]
        vmt = [x for x in range(start, start + size, 4)
               if struct.unpack_from('<I', image, raw + x)[0] == va0 + x + 0x4C]
        require(len(vmt) == 1, 'V%d: no unique VMT' % k)
        unit = bytes([len('V%d' % k)]) + b'V%d' % k
        gaps = [g for g in range(4) if image[raw + vmt[0] - g - len(unit):raw + vmt[0] - g] == unit
                and image[raw + vmt[0] - g:raw + vmt[0]] == CODE_FILL[g]]
        require(len(gaps) == 1, 'V%d: the dynamic-array TypeInfo is not followed by the code fill and the VMT' % k)
        before_vmt.add(gaps[0])
        method = publics['%s.M' % cname]
        name = bytes([len(cname)]) + cname.encode()
        gaps = [g for g in range(4) if image[raw + method - g - len(name):raw + method - g] == name
                and image[raw + method - g:raw + method] == CODE_FILL[g]]
        require(len(gaps) == 1, 'V%d: the class name is not followed by the code fill and the method' % k)
        before_method.add(gaps[0])
    require({1, 2, 3} <= before_vmt, 'Vmt fixture lacks code fills before a VMT: %r' % sorted(before_vmt))
    require({1, 2, 3} <= before_method, 'Vmt fixture lacks code fills before a method: %r' % sorted(before_method))
    return dict(typeinfo_to_vmt=sorted(before_vmt), class_name_to_method=sorted(before_method), units=VMT_UNITS)


def check(compiler):
    with tempfile.TemporaryDirectory(prefix='declared-fill-') as temp:
        work = Path(temp)
        return dict(pool=check_pool(compiler, work), vmt=check_vmt(compiler, work))


if __name__ == '__main__':
    import json
    import sys
    print(json.dumps(check(Path(sys.argv[1]))))
