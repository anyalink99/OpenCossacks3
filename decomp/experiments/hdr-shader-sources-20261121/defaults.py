"""Regenerate Delphi constants from the editable ASCII GLSL files."""
from pathlib import Path
import json

HERE = Path(__file__).resolve().parent
SHADERS = HERE.parents[1] / 'recovered/pascal-hdr-shader-sources'

def native_text(path):
    text = path.read_bytes().decode('ascii').replace('\r\n', '\n')
    if '\r' in text:
        raise ValueError('Bare carriage return in GLSL')
    return text.replace('\n', '\r\n').encode('ascii')

def constants(directory, cases):
    lines = ['unit HDRShaderDefaults;', '', 'interface', '', 'const']
    done = set()
    for case in cases:
        name = case['constant']
        if name in done:
            continue
        done.add(name)
        raw = native_text(directory / case['file']).decode('ascii')
        tokens = []
        for index, part in enumerate(raw.split('\r\n')):
            if index:
                tokens.append('#13#10')
            for i in range(0, len(part), 100):
                tokens.append("'" + part[i:i+100].replace("'", "''").replace('\t', "'#9'") + "'")
        lines.append('  ' + name + ' =')
        lines += ['    ' + token + (' +' if i+1 < len(tokens) else ';') for i, token in enumerate(tokens)]
    return ('\n'.join(lines + ['', 'implementation', '', 'end.', ''])).encode('ascii')

if __name__ == '__main__':
    cases = json.loads((HERE / 'cases.json').read_bytes())
    (SHADERS / 'HDRShaderDefaults.pas').write_bytes(constants(SHADERS, cases))
