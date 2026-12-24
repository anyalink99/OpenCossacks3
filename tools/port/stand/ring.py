"""The cells in which an original walks for ever round an obstacle (0x7DF3FC, WalkSegment of port/game/XTopology.pas), read from
outside while it stands; avlog.py calls capture() for every freeze. The port can replay the place from the file.

  ring.py PID FILE [SECONDS]     looks at a running copy until it is found inside of the routine: a test of the reading
  ring.py FILE                   walks through a written file as the original does: does it come to an end?

The file (json): start, end, at: cells; direction, label: the arguments; last step, steps: how far the walk is; places: the four
numbers of the caller; cells: 40 x 40 around the place where the walk is, zone and path [x][y]; ring: every cell with the label."""
import ctypes
import json
import struct
import sys
import time

RETURNS = 0x7E01F7, 0x7E0218                               # behind the two calls of the routine in 0x7DFE14
SIDE = 40


def frame(stack, esp, u):
    """(ebp of the routine, ebp of its caller) from the bytes of a stack, None: the routine does not run"""
    for i in range(0, len(stack) - 7, 4):
        back, link = struct.unpack_from('<II', stack, i)
        if back in RETURNS and esp < link < esp + 0x100000 and u(esp + i - 4) == link:
            return esp + i - 4, link                       # the caller's ebp is saved and handed over as the static link too
    return None


def read(rd, walk, up):
    """what the routine works with; RD(address, bytes) reads the memory of the copy"""
    i = lambda a: struct.unpack('<i', rd(a, 4))[0]         # noqa: E731
    u = lambda a: struct.unpack('<I', rd(a, 4))[0]         # noqa: E731
    top = u(up - 0xC)
    w, h, cells = i(top + 4), i(top + 8), u(top + 0x50)
    out = {'start': [i(up - 0x28), i(up - 0x2C)], 'end': [i(up - 0x1C), i(up - 0x20)], 'at': [i(up - 0x34), i(up - 0x38)],
           'direction': i(walk - 4), 'label': i(walk - 8), 'steps': i(walk - 0xC), 'last step': [i(walk - 0x18), i(walk - 0x1C)],
           'places': list(struct.unpack('<4f', rd(up + 8, 16)))[::-1], 'size': [w, h]}
    if not (0 < w <= 4096 and 0 < h <= 4096 and all(0 <= p[0] < w and 0 <= p[1] < h for p in (out['start'], out['end'], out['at']))):
        return None
    columns = struct.unpack('<%dI' % w, rd(cells, 4 * w))
    x0, y0 = (max(0, min(c - SIDE // 2, n - SIDE)) for c, n in zip(out['at'], (w, h)))
    out['cells'], out['ring'] = {'x0': x0, 'y0': y0, 'zone': [], 'path': []}, []
    for x, p in enumerate(columns):
        c = struct.unpack('<%di' % (2 * h), rd(p, 8 * h))
        out['ring'] += [[x, y, c[2 * y + 1]] for y in range(h) if c[2 * y] == out['label']]
        if x0 <= x < x0 + SIDE:
            out['cells']['zone'].append(c[2 * y0:2 * (y0 + SIDE):2])
            out['cells']['path'].append(c[2 * y0 + 1:2 * (y0 + SIDE) + 1:2])
    return out


def walk(got):
    """('ends', steps), ('no way', steps) or ('for ever', the cells of the ring), as the original does with these cells"""
    path = {(x, y): p for x, y, p in got['ring']}
    (sx, sy), (ex, ey), step = got['start'], got['end'], got['direction']
    x, y, dx, dy, n, seen, way = sx, sy, 0, 0, 0, {}, []
    dist = path.get((sx, sy), -1)
    while (x, y) != (ex, ey):
        near = [(x + i, y + j) for i in (-1, 0, 1) for j in (-1, 0, 1) if (x + i, y + j) in path]
        to = None
        if dist + step >= 0:
            if path.get((x + dx, y + dy)) == dist + step:
                to = x + dx, y + dy
            else:
                for c in near:                             # the last one counts
                    to = c if path[c] == dist + step else to
        if to is None:
            for c in near:
                if c != (x, y) and (dist + step <= 0 and path[c] >= path.get((sx, sy), -1) or step > 0 and dist + step > 0 and path[c] == 0):
                    to = c
        if to is None or to == (sx, sy):
            return 'no way', n
        dx, dy = to[0] - x, to[1] - y
        (x, y), dist, n = to, path[to], n + 1
        if (x, y, dx, dy) in seen:
            return 'for ever', way[seen[x, y, dx, dy]:]
        seen[x, y, dx, dy] = len(way)
        way.append((x, y))
    return 'ends', n


def capture(rd, stacks):
    """STACKS [(esp, bytes)] of the threads that stand still now"""
    u = lambda a: struct.unpack('<I', (rd(a, 4) + b'\0\0\0\0')[:4])[0]    # noqa: E731
    for esp, d in stacks:
        f = frame(d, esp, u)
        if f:
            try:
                got = read(rd, *f)
            except struct.error:
                got = None
            if got:
                return got
    return None


def look(pid, seconds):
    """stops the threads of PID for a moment, again and again, until one of them is inside of the routine"""
    import psutil
    from ctypes import wintypes as wt
    k = ctypes.WinDLL('kernel32', use_last_error=True)

    class Ctx(ctypes.Structure):                           # WOW64_CONTEXT: only esp is read
        _fields_ = [('f', wt.DWORD), ('a', ctypes.c_byte * 176), ('b', wt.DWORD * 4), ('esp', wt.DWORD), ('ss', wt.DWORD), ('c', ctypes.c_byte * 512)]
    k.OpenThread.restype = k.OpenProcess.restype = ctypes.c_void_p
    for f in (k.Wow64GetThreadContext, k.SuspendThread, k.ResumeThread, k.CloseHandle):
        f.argtypes = [ctypes.c_void_p] + [ctypes.c_void_p] * (f is k.Wow64GetThreadContext)
    k.ReadProcessMemory.argtypes = [ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t, ctypes.POINTER(ctypes.c_size_t)]
    h = k.OpenProcess(0x410, 0, pid)

    def rd(a, n):
        b, g = ctypes.create_string_buffer(n), ctypes.c_size_t()
        k.ReadProcessMemory(h, a, b, n, ctypes.byref(g))
        return b.raw[:g.value]
    ts = [k.OpenThread(0x1FFFFF, 0, t.id) for t in psutil.Process(pid).threads()]
    end, n = time.time() + seconds, 0
    while time.time() < end:
        for t in ts:
            c = Ctx()
            c.f = 0x10001
            k.SuspendThread(t)
            try:
                got = capture(rd, [(c.esp, rd(c.esp, 0x4000))]) if k.Wow64GetThreadContext(t, ctypes.byref(c)) else None
            finally:
                k.ResumeThread(t)
            n += 1
            if got:
                return got, n
    return None, n


def main(a):
    if len(a) == 1:
        got = json.loads(open(a[0]).read())
        print({x: y for x, y in got.items() if x not in ('cells', 'ring')}, 'cells with the label:', len(got['ring']), walk(got))
        return
    got, n = look(int(a[0]), float(a[2]) if len(a) > 2 else 30)
    print(n, 'looks,', 'found' if got else 'not found')
    if got:
        open(a[1], 'w').write(json.dumps(got))
        print(walk(got))


if __name__ == '__main__':
    main(sys.argv[1:])
