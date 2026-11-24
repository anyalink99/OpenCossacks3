"""Compile the recovered enumeration declarations with the pinned Delphi 7 compiler.

For every unit in units/, a probe program references TypeInfo of each declared type. The
compiled image must contain, for each type, a PPTypeInfo cell followed by exactly the bytes
the installer's encoder produces for that declaration at the compiled address. This ties the
encoder to the compiler; physical.py ties the declarations to the native image.
Run from the repository root in the recovery environment.
"""
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

import pefile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
import physical  # noqa: E402


def main():
    read = lambda path: (ROOT / path).read_bytes()
    encode = physical.encoder(read)['enum_typeinfo']
    parse = physical.encoder(read)['parse_enum']
    delphi = ROOT / 'decomp/recovered/tools/Delphi7'
    checked = 0
    for unit_file in sorted((HERE / 'units').glob('*.pas')):
        unit = unit_file.stem
        decls = [line.strip().rstrip(';') for line in unit_file.read_text().splitlines() if ' = (' in line]
        names = [parse(d)[0] for d in decls]
        with tempfile.TemporaryDirectory() as temp:
            work = Path(temp)
            shutil.copyfile(unit_file, work / unit_file.name)
            refs = ''.join(f'  Use(TypeInfo({n}));\n' for n in names)
            (work / 'EnumProbe.dpr').write_text(
                f'program EnumProbe;\n{{$APPTYPE CONSOLE}}\nuses {unit};\nvar Sink: Pointer;\n'
                f'procedure Use(P: Pointer); begin Sink := P; end;\nbegin\n{refs}end.\n')
            run = subprocess.run([str(delphi / 'bin/DCC32.EXE'), '-B', '-Q', '-U' + str(delphi / 'lib'), 'EnumProbe.dpr'],
                                 cwd=work, capture_output=True)
            if run.returncode:
                raise SystemExit((run.stdout + run.stderr).decode('cp1252', errors='replace'))
            blob = (work / 'EnumProbe.exe').read_bytes()
        pe = pefile.PE(data=blob, fast_load=True)
        base = pe.OPTIONAL_HEADER.ImageBase
        for decl, name in zip(decls, names):
            key = b'\x03' + bytes([len(name)]) + name.encode() + b'\x01'
            hits = []
            start = 0
            while (at := blob.find(key, start)) >= 0:
                start = at + 1
                va = base + pe.get_rva_from_offset(at - 4)
                row = dict(decl=decl, unit=unit, va=va, size=0)
                expected = encode(dict(row, size=len(encode_unsized(encode, row))))
                if blob[at - 4:at - 4 + len(expected)] == expected:
                    hits.append(va)
            if len(hits) != 1:
                raise SystemExit(f'{unit}.{name}: compiled type information differs from the encoder')
            checked += 1
    print(json.dumps(dict(units=len(list((HERE / 'units').glob('*.pas'))), types=checked, compiler='Delphi 7 DCC32')))


def encode_unsized(encode, row):
    """Encode once to learn the size (the encoder checks the declared size)."""
    try:
        return encode(row)
    except ValueError as error:
        if 'different size' not in str(error):
            raise
    name, values = physical.encoder(lambda p: (ROOT / p).read_bytes())['parse_enum'](row['decl'])
    return b'\0' * (4 + 1 + 1 + len(name) + 1 + 12 + sum(1 + len(v) for v in values) + 1 + len(row['unit']))


if __name__ == '__main__':
    main()
