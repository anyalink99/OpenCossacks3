"""Inventory of the recovered Act 1 Pascal functions for the FPC port.

For every installed Pascal function: VA, size, name, original unit (from the IDR map of the game image), its
source file, the native call stubs (`dep_<VA>`) it uses and whether its body is inline assembler.
Writes .local/port/inventory.json and prints a summary."""
import json
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
REC = ROOT / 'decomp/recovered'
IDR = ROOT / 'archive/pre-decomp-research/derived/cossacks_idr.map'
OUT = ROOT / '.local/port'

GAME_PREFIXES = ('x', 'osw', 'ds', 'frm', 'winmain', 'dbg', 'debug', 'cossacks', 'steam', 'oc', 'glsl', 'x64_')
LIBRARY_UNITS = {'system', 'sysinit', 'sysutils', 'classes', 'windows', 'messages', 'graphics', 'controls',
                 'forms', 'dialogs', 'stdctrls', 'extctrls', 'comctrls', 'menus', 'variants', 'typinfo', 'math',
                 'contnrs', 'inifiles', 'registry', 'activex', 'comobj', 'jpeg', 'zlib', 'opengl1x'}


def idr_names():
    names = {}
    rx = re.compile(r'^\s*0001:([0-9A-F]{8})\s+(\S+)')
    for line in IDR.read_text(encoding='latin-1').splitlines():
        m = rx.match(line)
        if m:
            names[0x401000 + int(m.group(1), 16)] = m.group(2)
    return names


def unit_of(idr_name):
    return idr_name.split('.')[0] if idr_name and '.' in idr_name else None


def main():
    manifest = json.loads((REC / 'project.json').read_text(encoding='utf-8'))
    idr = idr_names()
    idr_sorted = sorted(idr)
    import bisect

    def owner(va):
        i = bisect.bisect_right(idr_sorted, va) - 1
        return idr[idr_sorted[i]] if i >= 0 else None

    funcs = {}
    for layer in manifest['pascal_layers']:
        srcs = [s['path'] for s in layer.get('sources', []) if s['path'].lower().endswith(('.pas', '.dpr'))]
        for row in layer['functions']:
            va = row['va']
            nm = idr.get(va) or owner(va)
            funcs[va] = {'va': va, 'size': row['size'], 'name': row.get('name'), 'map_symbol': row.get('map_symbol'),
                         'idr': nm, 'unit': unit_of(nm), 'module': layer.get('module'),
                         'claim': (layer.get('claim') or '')[:60], 'sources': srcs}
    # read sources: stubs and inline assembler per file
    file_info = {}
    dep_rx = re.compile(r'\bdep_([0-9A-Fa-f]{8})\b')
    for f in {s for fn in funcs.values() for s in fn['sources']}:
        p = REC / f
        if not p.exists():
            continue
        t = p.read_text(encoding='utf-8', errors='replace')
        file_info[f] = {'deps': sorted({int(x, 16) for x in dep_rx.findall(t)}),
                        'asm_blocks': len(re.findall(r'(?im)^\s*asm\b', t)),
                        'lines': t.count('\n')}
    units = defaultdict(lambda: {'functions': 0, 'bytes': 0})
    for fn in funcs.values():
        u = (fn['unit'] or '?').lower()
        units[u]['functions'] += 1
        units[u]['bytes'] += fn['size']
    deps = Counter(d for fi in file_info.values() for d in fi['deps'])
    resolved = sum(1 for d in deps if d in funcs)
    game = {u: v for u, v in units.items() if u.startswith(GAME_PREFIXES) and u not in LIBRARY_UNITS}
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / 'inventory.json').write_text(json.dumps(
        {'functions': {hex(k): v for k, v in sorted(funcs.items())}, 'files': file_info,
         'units': dict(units)}, indent=0), encoding='utf-8')
    print(f'functions {len(funcs)}, bytes {sum(f["size"] for f in funcs.values())}, source files {len(file_info)}')
    print(f'units {len(units)}; game-like units {len(game)} with {sum(v["functions"] for v in game.values())} '
          f'functions / {sum(v["bytes"] for v in game.values())} B')
    print(f'distinct dep_ stubs {len(deps)}, of them recovered functions {resolved}, '
          f'IDR-named {sum(1 for d in deps if d in idr)}')
    print(f'files with inline asm {sum(1 for f in file_info.values() if f["asm_blocks"])}, '
          f'asm blocks {sum(f["asm_blocks"] for f in file_info.values())}')
    for u, v in sorted(units.items(), key=lambda x: -x[1]['bytes'])[:40]:
        print(f'  {v["bytes"]:8} B {v["functions"]:5} fn  {u}')


if __name__ == '__main__':
    main()
