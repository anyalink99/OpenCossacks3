"""Build fixed-address assembly sources for the two chunks containing HDR GLSL."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT / 'decomp/recovered'
SELECTORS = HERE.parent / 'hdr-shader-sources-20261121'
sys.path.insert(0, str(SELECTORS))
from defaults import native_text

ORIGINALS = {
    'asm/00_005b1012.asm': '64ed2891017bc90dd6f04d45feb6af9493cebe5d7a35df5f31152a670369c304',
    'asm/00_005c1012.asm': '64cb936d95888e6c17af33ba085d80d76a1c3fe592f113294bf53d4397d7c984',
}
SHADERS = 'pascal-hdr-shader-sources'
OPAQUE = re.compile(r'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)$')
def sha(raw):
    return hashlib.sha256(raw).hexdigest()

def generated_path(original):
    return original[:-4] + '_hdr_glsl.asm'

def strings(directory, cases):
    result = []
    for case in sorted(cases, key=lambda r: r['ptr']):
        data = native_text(directory / case['file'])
        if len(data) != case['length']:
            raise ValueError('Fixed AnsiString slot changed size: ' + case['file'])
        first = case['ptr']-8
        end = case['ptr']+len(data)+1
        if result and first < result[-1][1]:
            raise ValueError('Overlapping GLSL strings')
        result.append((first, end, data, case['file']))
    return result

def emit_text(raw):
    """Each directive contains readable GLSL. NASM escapes delimiters and whitespace."""
    result = []
    for line in raw.splitlines(keepends=True):
        text = line.decode('ascii').replace('\\', '\\\\').replace('`','\\`')
        text = text.replace('\r','\\r').replace('\n','\\n').replace('\t','\\t')
        result.append('    db `' + text + '`')
    return result

def render(project, original, row, slots):
    template = (project / original).read_bytes()
    if sha(template) != ORIGINALS[original]:
        raise ValueError('Historical assembly template changed')
    output = []; emitted = []
    for line in template.decode('ascii').splitlines():
        match = OPAQUE.match(line)
        if match is None:
            output.append(line)
            continue
        chunk_offset, file_offset, size = [int(value, 16) for value in match.groups()]
        pos = row['va']+chunk_offset
        stop = pos+size
        if file_offset != row['file_offset']+chunk_offset:
            raise ValueError('Opaque offset disagrees with chunk')
        pieces = [(a,b,raw,path) for a,b,raw,path in slots if a < stop and pos < b]
        if not pieces:
            output.append(line)
            continue
        def remaining(a,b):
            if b > a:
                start = a-row['va']
                output.append(f"opaque {start:#x}, {row['file_offset']+start:#x}, {b-a:#x}")
        for start,end,data,path in pieces:
            a,b = max(start,pos),min(end,stop)
            remaining(pos,a)
            output.append(f'; Editable HDR GLSL: {path}, VA {a:08X}..{b:08X}')
            if a == start:
                if b < start+8:
                    raise ValueError('Unsupported split AnsiString header')
                output.append(f'    dd -1, {len(data)}')
            elif a < start+8:
                raise ValueError('Unsupported partial AnsiString header')
            lo,hi = max(start+8,a),min(end-1,b)
            if lo < hi:
                output.extend(emit_text(data[lo-start-8:hi-start-8]))
            if b == end:
                output.append('    db 0')
            emitted.append((a,b))
            pos = b
        remaining(pos,stop)
    return ('\n'.join(output)+'\n').encode('ascii'),emitted

def make(project=REC, write=False):
    cases=json.loads((SELECTORS/'cases.json').read_bytes())
    slots=strings(project/SHADERS,cases)
    manifest=json.loads((project/'project.json').read_bytes())
    all_emitted=[]
    for source in ORIGINALS:
        dest=generated_path(source)
        row,=[r for r in manifest['chunks'] if r['source'] in (source,dest)]
        generated,parts=render(project,source,row,slots)
        all_emitted.extend(parts)
        if write:
            (project/dest).write_bytes(generated)
            row.update(source=dest,source_sha256=sha(generated))
        elif row['source']!=dest or row['source_sha256']!=sha(generated) or (project/dest).read_bytes()!=generated:
            raise ValueError('Regenerate and pin shader assembly chunk: '+dest)
    # Every byte must have come from exactly one opaque range.
    for a,b,_,_ in slots:
        parts=sorted((l,h) for l,h in all_emitted if a<=l<h<=b)
        if not parts or parts[0][0]!=a or parts[-1][1]!=b or any(i[1]!=j[0] for i,j in zip(parts,parts[1:])):
            raise ValueError('Incomplete or overlapping assembly emissions')
    if write:
        from project_manifest import canonical
        (project/'project.json').write_bytes(canonical(manifest))
    return slots

if __name__=='__main__':
    sys.path.insert(0,str(ROOT/'tools'))
    ap=argparse.ArgumentParser();ap.add_argument('--write',action='store_true')
    make(write=ap.parse_args().write)
