"""Fresh DCC32 witness of the Delphi 7 tkMethod tail (pinned compiler, no game bytes).

After the parameter list (Flags, ParamName, TypeName per parameter) and, for a function, the ResultType
ShortString, Delphi 7 writes ResultTypeRef (PPTypeInfo, functions only), the TCallConv byte (0 = register,
the default of a declaration without a directive) and one PPTypeInfo per parameter. The fixture declares
a procedure and a function `of object` without a directive; each reference must be the self cell of the
TypeInfo record of the declared type.
"""
from pathlib import Path
import struct
import subprocess
import tempfile

PROGRAM = '''library MethodTail;
type
  TProbeNotify = procedure(Sender: TObject) of object;
  TProbeCompare = function(List: TObject; Index: Integer; const S: AnsiString; X: Double; C: Cardinal): Integer of object;
function Probe(Kind: Integer): Pointer;
begin
  if Kind = 0 then Result := TypeInfo(TProbeNotify) else Result := TypeInfo(TProbeCompare);
end;
exports Probe;
begin
end.
'''
EXPECTED = {b'TProbeNotify': (None, [b'TObject']),
            b'TProbeCompare': (b'Integer', [b'TObject', b'Integer', b'String', b'Double', b'Cardinal'])}


def require(test, message):
    if not test:
        raise ValueError(message)


def tail(image, rec):
    """(ResultTypeRef offset or None, CC offset, [ParamTypeRef offsets]) of the tkMethod record at `rec`."""
    p = rec + 1
    p += 1 + image[p]
    kind, count = image[p], image[p + 1]
    p += 2
    for _ in range(count):
        p += 1
        p += 1 + image[p]
        p += 1 + image[p]
    result = None
    if kind == 1:
        p += 1 + image[p]
        result = p
        p += 4
    return result, p, [p + 1 + 4 * i for i in range(count)]


def check(compiler):
    with tempfile.TemporaryDirectory(prefix='methodtail-') as temp:
        work = Path(temp)
        (work / 'MethodTail.dpr').write_text(PROGRAM, encoding='ascii', newline='\n')
        subprocess.run([str(compiler / 'bin/DCC32.EXE'), '-B', '-Q', '-U' + str(compiler / 'lib'), 'MethodTail.dpr'],
                       cwd=work, check=True, capture_output=True)
        image = (work / 'MethodTail.dll').read_bytes()
    pe = struct.unpack_from('<I', image, 0x3c)[0]
    base = struct.unpack_from('<I', image, pe + 52)[0]
    opt = struct.unpack_from('<H', image, pe + 20)[0]
    _, _, rva, size, raw = struct.unpack_from('<8sIIII', image, pe + 24 + opt)
    delta = base + rva - raw

    def name_of_cell(cell):
        rec = struct.unpack_from('<I', image, cell - delta)[0] - delta
        return image[rec + 2:rec + 2 + image[rec + 1]]
    for name, (result, params) in EXPECTED.items():
        hits = [k for k in range(raw + 4, raw + size - 64) if image[k] == 8 and image[k + 1:k + 2 + len(name)] == bytes([len(name)]) + name
                and struct.unpack_from('<I', image, k - 4)[0] == k + delta]
        require(len(hits) == 1, 'Fixture method record ' + name.decode())
        r, cc, refs = tail(image, hits[0])
        require(image[cc] == 0, 'Calling convention of a declaration without a directive is not register')
        if result:
            require(name_of_cell(struct.unpack_from('<I', image, r)[0]) == result, 'ResultTypeRef')
        got = [name_of_cell(struct.unpack_from('<I', image, x)[0]) for x in refs]
        require(got == params, 'ParamTypeRefs %r' % got)
    return dict(methods=len(EXPECTED), parameters=sum(len(p) for _, p in EXPECTED.values()))


if __name__ == '__main__':
    import json
    import sys
    print(json.dumps(check(Path(sys.argv[1]))))
