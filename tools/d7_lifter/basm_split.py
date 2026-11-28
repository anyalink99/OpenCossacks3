"""Split the installed recovered-Pascal routines into Pascal and BASM bytes (PROGRESS.md: BASM is source since
2026-11-28 and is shown as its own line of the metric).

    python tools/d7_lifter/basm_split.py [--list]

For every function row of every recovered_pascal layer, the routine's implementation is located in its unit source
(`decomp/recovered/<source_directory>/<unit>.pas`, or any source file of the layer that declares the unit) and counted
as BASM when its own body contains an `asm` block (comments and string literals ignored). Each VA counts once.
"""
import glob
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[2]
LAYERS = ROOT / 'decomp/recovered/project-manifest/layers'
_STRIP = re.compile(r"'[^'\n]*'|\{[^}]*\}|\(\*.*?\*\)|//[^\n]*", re.S)
_HEAD = re.compile(r'^[ \t]*(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)', re.I | re.M)


def _bodies(text):
    """{lower qualified name: body text} of the implementation section."""
    text = _STRIP.sub(' ', text)
    low = text.lower()
    start = low.find('\nimplementation')
    if start < 0:
        return {}
    impl = text[start:]
    heads = list(_HEAD.finditer(impl))
    out = {}
    for k, m in enumerate(heads):
        end = heads[k + 1].start() if k + 1 < len(heads) else len(impl)
        body = impl[m.end():end]
        if impl[m.start()] in ' \t':
            # a nested routine (indented header) ends where its parent's declarations or body resume at column 0
            top = re.search(r'\n(?=\S)', body)
            body = body[:top.start()] if top else body
        out.setdefault(m.group(1).lower(), body)
    return out


def split():
    seen, pascal, basm, rows = set(), 0, 0, []
    cache = {}
    for p in sorted(LAYERS.glob('*.json')):
        data = json.loads(p.read_bytes())
        for layer in (data if isinstance(data, list) else [data]):
            if not isinstance(layer, dict) or layer.get('origin') != 'recovered_pascal':
                continue
            src_dir = layer.get('source_directory')
            for f in layer.get('functions') or []:
                try:
                    va, size = int(f['va']), int(f['size'])
                except (KeyError, TypeError, ValueError):
                    continue
                if va in seen:
                    continue
                seen.add(va)
                unit = f.get('unit') or ''
                path = ROOT / 'decomp/recovered' / (src_dir or '') / (unit + '.pas')
                if path not in cache:
                    cache[path] = _bodies(path.read_text(encoding='latin-1')) if path.is_file() else {}
                symbol = (f.get('map_symbol') or '').lower()
                name = symbol.split('.', 1)[1] if symbol.startswith(unit.lower() + '.') else symbol
                body = cache[path].get(name) or cache[path].get(name.split('.')[-1])
                if body is not None and re.search(r'\basm\b', body, re.I):
                    basm += size
                    rows.append((va, size, f.get('map_symbol'), p.name))
                else:
                    pascal += size
    return pascal, basm, rows


if __name__ == '__main__':
    pascal, basm, rows = split()
    print(json.dumps(dict(pascal_routine_bytes=pascal, basm_routine_bytes=basm, basm_routines=len(rows))))
    if '--list' in sys.argv:
        for va, size, sym, layer in sorted(rows):
            print('%08X %6d %s %s' % (va, size, sym, layer))
