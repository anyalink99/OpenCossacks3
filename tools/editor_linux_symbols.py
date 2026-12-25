"""Demangle the exported FPC symbols of the Linux editor build (Steam depot 333429).

The Linux editor is the same engine source compiled by FPC 3.0.0. Its .dynsym exports
~48,700 routines with mangled names that carry unit, class, method, parameter and result
types: names and ABI facts for the Delphi editor.exe, not bytes.

Output (local, derived from a retail binary): .local/ed2/linux_symbols.json

    python tools/editor_linux_symbols.py --elf <depot_333429-linux/editor>
"""
import argparse
import collections
import json
import re
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def dynsym(path):
    b = Path(path).read_bytes()
    if b[:4] != b'\x7fELF' or b[4] != 1:
        raise SystemExit('need a 32-bit ELF')
    shoff = struct.unpack_from('<I', b, 0x20)[0]
    es, n, si = struct.unpack_from('<HHH', b, 0x2E)
    sh = [struct.unpack_from('<IIIIIIIIII', b, shoff + i * es) for i in range(n)]
    st = sh[si]
    name = lambda o: b[st[4] + o:b.index(b'\0', st[4] + o)].decode()
    secs = {name(s[0]): s for s in sh}
    ds, dstr = secs['.dynsym'], secs['.dynstr']
    for i in range(ds[5] // 16):
        a, val, size, info, _, shn = struct.unpack_from('<IIIBBH', b, ds[4] + i * 16)
        if a and shn:
            yield b[dstr[4] + a:b.index(b'\0', dstr[4] + a)].decode('latin1'), val, size, info & 0xf


METHOD = re.compile(r'^(?P<unit>[A-Z0-9_]+)\$_\$(?P<cls>[A-Z0-9_]+(?:\$_\$[A-Z0-9_]+)*)_\$__\$\$_(?P<rest>.+)$')
ROUTINE = re.compile(r'^(?P<unit>[A-Z0-9_]+)_\$\$_(?P<rest>.+)$')


def split_sig(rest):
    """NAME$T1$T2$$RESULT -> (name, [T1, T2], RESULT)."""
    body, _, result = rest.partition('$$')
    parts = body.split('$')
    return parts[0], [p for p in parts[1:] if p], result or None


def parse(name):
    m = METHOD.match(name)
    if m:
        meth, params, result = split_sig(m['rest'])
        return dict(kind='method', unit=m['unit'], cls=m['cls'].replace('$_$', '.'), name=meth,
                    params=params, result=result)
    m = ROUTINE.match(name)
    if m:
        r, params, result = split_sig(m['rest'])
        return dict(kind='routine', unit=m['unit'], name=r, params=params, result=result)
    for prefix, kind in (('VMT_$', 'vmt'), ('RTTI_$', 'rtti'), ('INIT_$', 'init'), ('TC_$', 'typed_const'),
                         ('U_$', 'global')):
        if name.startswith(prefix):
            return dict(kind=kind, ref=name[len(prefix):])
    return dict(kind='other')


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--elf', default=str(ROOT / '.local/ed2/editor.elf'))
    ap.add_argument('--output', default=str(ROOT / '.local/ed2/linux_symbols.json'))
    a = ap.parse_args()
    rows = []
    for nm, val, size, typ in dynsym(a.elf):
        d = parse(nm)
        d.update(mangled=nm, addr=val, size=size, type='func' if typ == 2 else 'object' if typ == 1 else typ)
        rows.append(d)
    kinds = collections.Counter(r['kind'] for r in rows if r['type'] == 'func')
    units = collections.Counter(r['unit'] for r in rows if r.get('unit'))
    out = Path(a.output)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(dict(schema=1, source='linux editor (FPC 3.0.0) .dynsym', count=len(rows),
                                   function_kinds=kinds, units=len(units), symbols=rows)), encoding='utf-8')
    print(json.dumps(dict(symbols=len(rows), function_kinds=kinds, units=len(units)), indent=1))


if __name__ == '__main__':
    main()
