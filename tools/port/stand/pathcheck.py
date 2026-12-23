"""Counts the units whose path index points past the end of their path, from outside of a running copy.

The engine keeps two indexes into the list of path points of a unit: the current point (track point + 0x44) and the first
point that counts after smoothing (+ 0xE8). Clearing a path (0x7D5AC0) empties the list and leaves both as they are. The
direction of a unit (0x7CC1B8) reads the points [E8] and [E8]-1, or [44] and [44]-1, without a look at the length of the
list. It is asked for the corner units of a group when a player drags a line or gives a move order: point -1 is what
lies before the list in memory. In the original that is always a pointer that can be read: the direction is senseless and
the order goes on. In the port it is a heap header: for a part of the units the read fails and the whole order is lost.

  pathcheck.py <pid> <exe> <seconds> [<out.json>]     reads only; every 2 s one look at all objects"""
import collections
import ctypes
import ctypes.wintypes as wt
import json
import re
import struct
import subprocess
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import layout

ORIGINAL = dict(track=0xCC, points=0xC, current=0x44, mode=0x48, start=0xE8)
FIELDS = dict(track=('TXGAMEOBJECT', 'FFIELD0495'), points=('TXTRACKPOINT', 'FC'), current=('TXTRACKPOINT', 'F44'),
              mode=('TXTRACKPOINT', 'FMOVEMODE'), start=('TXTRACKPOINT', 'FE8'))


def fields(exe):
    if layout.is_original(exe):
        return ORIGINAL
    a = [str(layout.GDB), '-batch', '-nx', '-ex', 'set language c']
    for c, f in FIELDS.values():
        a += ['-ex', 'print/x (int)&((%s)0)->%s' % (c, f)]
    got = re.findall(r'^\$\d+ = .*?(0x[0-9a-f]+)\s*$', subprocess.run(a + [str(exe)], capture_output=True, text=True).stdout, re.M)
    if len(got) != len(FIELDS):
        raise SystemExit('the fields were not found in ' + str(exe))
    return dict(zip(FIELDS, (int(x, 16) for x in got)))


def fault(count, current, start):
    """what 0x7CC1B8 would read outside of a list of COUNT points; '' when all is well"""
    if count < 2:
        return ''
    k = start if start >= current else current
    return 'past the end' if k >= count else 'before the start' if k < 1 else ''


def main(a):
    k32 = ctypes.WinDLL('kernel32')
    k32.OpenProcess.restype = wt.HANDLE
    k32.ReadProcessMemory.argtypes = [wt.HANDLE, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t, ctypes.c_void_p]
    h = k32.OpenProcess(0x410, False, int(a[0]))
    if not h:
        raise SystemExit('no such process')

    def rd(at, n):
        b = ctypes.create_string_buffer(n)
        return b.raw if at > 0xFFFF and k32.ReadProcessMemory(h, at, b, n, None) else None

    def u(at):
        d = rd(at, 4)
        return struct.unpack('<I', d)[0] if d else 0
    L, F = layout.layout(a[1]), fields(a[1])
    end, looks = time.time() + float(a[2]), []
    seen = collections.Counter()
    while time.time() < end:
        t = time.time()
        prj = u(u(L['dms']) + L['prj']) if u(L['dms']) else 0
        lst = u(u(u(u(prj + L['render']) + L['tree']) + L['part']) + L['objs'])
        n = u(lst + L['lcnt'])
        raw = rd(u(lst + L['lptr']), 4 * n) if 0 < n < 4000000 else None
        c = collections.Counter()
        for obj in (struct.unpack('<%dI' % n, raw) if raw else ()):
            tr = u(obj + F['track']) if obj else 0
            d = rd(tr, F['start'] + 4) if tr else None
            if not d:
                continue
            cur, start = (struct.unpack_from('<i', d, F[x])[0] for x in ('current', 'start'))
            cnt = u(struct.unpack_from('<I', d, F['points'])[0] + L['lcnt'])
            if cnt < 1 or cnt > 100000:
                continue
            c['with a path'] += 1
            c['two points or more'] += cnt > 1
            x = fault(cnt, cur, start)
            if x:
                c[x + (', moving' if d[F['mode']] else ', standing')] += 1
                seen[(x, cnt, cur, start, d[F['mode']])] += 1
        c['objects'] = n
        looks.append((round(t, 1), dict(c)))
        if a[0:1] and k32.WaitForSingleObject(h, 0) == 0:
            break
        time.sleep(max(0, 2 - (time.time() - t)))
    r = {'looks': looks, 'what (kind, points, current, start, mode): times': [[list(k), v] for k, v in seen.most_common(30)]}
    if len(a) > 3:
        Path(a[3]).write_text(json.dumps(r, indent=1) + '\n', newline='\n')
    return r


if __name__ == '__main__':
    r = main(sys.argv[1:])
    print(r['looks'][-1:], r['what (kind, points, current, start, mode): times'][:12])
