"""Compile static strings from the selected accepted Pascal source expressions."""
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import tempfile

import physical as p


def quote(text):
    return ''.join((chr(c) if 32 <= c < 127 and c != 39 else "''" if c == 39 else "'#" + str(c) + "'") for c in text)


def main():
    cases = json.loads((p.HERE / 'cases.json').read_bytes())
    records = {}
    sources = {}
    for case in cases:
        source = case['source']
        if source not in sources:
            data = (p.ROOT / 'decomp/recovered' / source).read_bytes()
            p.require(sha256(data).hexdigest() == case['source_sha256'], 'Changed Pascal source')
            sources[source] = {sha256(p.legacy.record(t)).hexdigest():t for t in p.legacy.expressions(data)}
        text = sources[source][case['record_sha256']]
        records[text] = p.legacy.record(text)
    declarations = ",\n".join("'" + quote(t) + "'" for t in records)
    source = ("program LiteralWitness;\nconst Values: array[0.." + str(len(records)-1)
              + "] of AnsiString = (\n" + declarations + ");\nvar I: Integer;\n"
              + "begin for I := Low(Values) to High(Values) do Write(Length(Values[I])) end.\n")
    compiler = p.ROOT / 'decomp/recovered/tools/Delphi7'
    with tempfile.TemporaryDirectory(prefix='literal-proof-') as temp:
        directory = Path(temp)
        (directory / 'LiteralWitness.dpr').write_bytes(source.encode('ascii'))
        result = subprocess.run([str(compiler/'bin/DCC32.EXE'), '-B', '-Q', '-U'+str(compiler/'lib'),
                                 'LiteralWitness.dpr'], cwd=directory, capture_output=True)
        p.require(result.returncode == 0, result.stdout.decode('latin1'))
        image = (directory / 'LiteralWitness.exe').read_bytes()
    for record in records.values():
        p.require(record in image, 'Fresh Delphi compilation omitted a selected static object')
    print(f'{len(cases)} selected objects, {len(records)} distinct compiled expressions')


if __name__ == '__main__':
    main()
