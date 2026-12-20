"""Per-unit work bundles for the FPC port, from the Act 1 inventory (tools/port/inventory.py).

For every game unit: its functions (VA, size, IDR name, carrier name and file, extracted carrier body) and, for each
native stub `dep_<VA>` the body calls, the routine at that address (IDR name, unit, and whether it is recovered).
Writes .local/port/bundles/<unit>.json and .local/port/bundles/index.json."""
import json
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
REC = ROOT / 'decomp/recovered'
OUT = ROOT / '.local/port/bundles'
GAME = re.compile(r'^(x|osw|ds|frm|winmain|dbg|debug|steam|glsl|cossacks)', re.I)
HEAD = re.compile(r'^(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([A-Za-z_][\w.]*)', re.I | re.M)
TOP_END = re.compile(r'^(?:(?:class\s+)?(?:procedure|function|constructor|destructor)\s|initialization\b|finalization\b|end\.)', re.I | re.M)


def bodies(text):
    """name(lower) -> source text of each implementation routine (from the implementation section)."""
    m = re.search(r'^\s*implementation\b', text, re.I | re.M)
    start = m.end() if m else 0
    out = {}
    heads = [h for h in HEAD.finditer(text, start)]
    for i, h in enumerate(heads):
        nxt = TOP_END.search(text, h.end())
        end = nxt.start() if nxt else len(text)
        body = text[h.start():end].rstrip()
        if re.search(r'\b(begin|asm)\b', body, re.I):
            out.setdefault(h.group(1).lower(), body)
    return out


def main():
    inv = json.loads((ROOT / '.local/port/inventory.json').read_text(encoding='utf-8'))
    funcs = {int(k, 16): v for k, v in inv['functions'].items()}
    names_file = ROOT / '.local/port/unit_names.json'
    rename = {}
    if names_file.exists():
        for k, v in json.loads(names_file.read_text(encoding='utf-8')).items():
            if v.get('kind') == 'game' and v.get('name'):
                rename[k.lower()] = v['name']
    for f in funcs.values():
        u = f.get('unit') or ''
        if u.lower() in rename:
            f['unit'] = rename[u.lower()]
            if f.get('idr'):
                f['idr'] = rename[u.lower()] + f['idr'][len(u):]
    cache = {}

    def file_bodies(path):
        if path not in cache:
            p = REC / path
            cache[path] = bodies(p.read_text(encoding='utf-8', errors='replace')) if p.exists() else {}
        return cache[path]

    by_unit = defaultdict(list)
    for va, f in sorted(funcs.items()):
        u = f['unit'] or ''
        if GAME.match(u) or u in rename.values():
            by_unit[u].append(f)
    OUT.mkdir(parents=True, exist_ok=True)
    index = {}
    found_total = 0
    for unit, fs in sorted(by_unit.items()):
        items = []
        for f in fs:
            cname = (f.get('map_symbol') or f.get('name') or '').split('.', 1)[-1] if f.get('map_symbol') else (f.get('name') or '')
            names = {n.lower() for n in (f.get('name') or '', cname, (f.get('name') or '').split('.')[-1]) if n}
            body, where = None, None
            for src in f['sources']:
                b = file_bodies(src)
                for n in names:
                    if n in b:
                        body, where = b[n], src
                        break
                if body:
                    break
            deps = sorted({int(x, 16) for x in re.findall(r'\bdep_([0-9A-Fa-f]{8})\b', body or '')})
            items.append({'va': hex(f['va']), 'size': f['size'], 'idr': f['idr'], 'carrier_name': f.get('name'),
                          'carrier_file': where or (f['sources'][0] if f['sources'] else None),
                          'claim': f['claim'], 'body': body,
                          'calls': [{'stub': 'dep_%08X' % d, 'idr': (funcs.get(d) or {}).get('idr'),
                                     'recovered': d in funcs} for d in deps]})
            found_total += body is not None
        (OUT / f'{unit}.json').write_text(json.dumps({'unit': unit, 'functions': items}, indent=1), encoding='utf-8')
        index[unit] = {'functions': len(items), 'bytes': sum(f['size'] for f in fs),
                       'bodies_found': sum(1 for i in items if i['body'])}
    (OUT / 'index.json').write_text(json.dumps(index, indent=1), encoding='utf-8')
    print('units', len(index), 'functions', sum(v['functions'] for v in index.values()),
          'bodies found', found_total)


if __name__ == '__main__':
    main()
