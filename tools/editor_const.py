"""Initialized constants of the editor: names of the Linux build, addresses of the Win32 build.

  python tools/editor_const.py      -> .local/ed2/names/const.json {unit: [[name, address, size, 's' | 'b']]}

The typed constants of a unit lie in the same order in editor.elf (symbols TC_$UNIT_$$_NAME) and in the DATA section of
editor.exe; the unused ones are missing in the latter. Per unit the longest run of equal contents is taken; string
tables ('s') compare by their texts. Runs without a string table are accepted only for the units in PLAIN.
"""
import collections
import json
import struct
from pathlib import Path

import pefile

L = Path(__file__).resolve().parents[1] / '.local/ed2'
PLAIN = {'OSWGEOMETRY'}
GAP = 40


def main():
    symbols = json.loads((L / 'linux_symbols.json').read_text(encoding='utf-8'))['symbols']
    elf = (L / 'editor.elf').read_bytes()
    off, n = struct.unpack_from('<I', elf, 28)[0], struct.unpack_from('<H', elf, 44)[0]
    segs = [(v, o, fs) for t, o, v, _, fs, *_ in
            (struct.unpack_from('<8I', elf, off + 32 * i) for i in range(n)) if t == 1]
    pe = pefile.PE(str(L / 'editor.exe'), fast_load=True)
    base, image = pe.OPTIONAL_HEADER.ImageBase, pe.get_memory_mapped_image()
    sec = next(s for s in pe.sections if s.Name.startswith(b'DATA'))
    lo = base + sec.VirtualAddress
    hi = lo + sec.SizeOfRawData

    def fo(a):
        return next((o + a - v for v, o, fs in segs if v <= a < v + fs), None)

    def text(read, a):
        """Contents of a constant long string (reference count -1), None for anything else."""
        if a == 0:
            return ''
        head = read(a - 8, 8)
        if head is None:
            return None
        ref, size = struct.unpack('<iI', head)
        return read(a, size) if ref == -1 and 0 < size < 200 else None

    def linux(a, size):
        o = fo(a)
        return elf[o:o + size] if o is not None else None

    def win(a, size):
        return image[a - base:a - base + size] if 0x401000 <= a < hi else None

    units = collections.defaultdict(list)
    for x in symbols:
        if x['kind'] == 'typed_const' and x['ref'].startswith(('X', 'OSW')) and 0 < x['size'] < 4000 and \
                fo(x['addr']) is not None:
            raw = linux(x['addr'], x['size'])
            ts = [text(linux, v) for v, in struct.iter_unpack('<I', raw)] if x['size'] % 4 == 0 else [None]
            unit, _, name = x['ref'].partition('_$$_')
            units[unit].append((x['addr'], name, x['size'], *(('s', ts) if all(ts) else ('b', raw))))

    def equal(c, a):
        if a + c[2] > hi:
            return False
        if c[3] == 'b':
            return win(a, c[2]) == c[4]
        return all(text(win, struct.unpack('<I', win(a + 4 * k, 4))[0]) == t for k, t in enumerate(c[4]))

    out = {}
    for unit, cs in sorted(units.items()):
        cs.sort()
        best = (0, {})
        for k, c in enumerate(cs):
            if c[3] == 'b' and (len(set(c[4])) < 3 or c[2] < 4):
                continue
            for a in range(lo, hi - c[2], 4):
                if not equal(c, a):
                    continue
                run, p = {k: a}, a + c[2]
                for j in range(k + 1, len(cs)):
                    al = min(4, cs[j][2]) if cs[j][2] != 3 else 1
                    q = next((q for q in range((p + al - 1) // al * al, p + GAP, al) if equal(cs[j], q)), None)
                    if q is not None:
                        run[j], p = q, q + cs[j][2]
                p = a
                for j in range(k - 1, -1, -1):
                    q = next((q for q in range(p - cs[j][2], p - cs[j][2] - GAP, -1)
                              if (q % 4 == 0 or cs[j][2] % 4) and equal(cs[j], q)), None)
                    if q is not None:
                        run[j] = p = q
                w = sum(1 if cs[j][3] == 's' else 0.5 for j in run)
                if w > best[0]:
                    best = w, run
        if unit in PLAIN or any(cs[j][3] == 's' for j in best[1]):
            out[unit] = [[cs[j][1], a, cs[j][2], cs[j][3]] for j, a in sorted(best[1].items())]
    (L / 'names/const.json').write_text(json.dumps(out), encoding='utf-8')
    print(len(out), 'units,', sum(map(len, out.values())), 'constants')


if __name__ == '__main__':
    main()
