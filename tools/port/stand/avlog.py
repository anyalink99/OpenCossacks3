"""a debugger that only writes down: every exception of a running 32-bit original, with registers and the return
addresses on its stack, named by the map.   avlog.py <pid> <out file> <stop file> [<address of the game time>]
With the address it also writes down what all threads do when the game time has not moved for 2 s, and again every 5 s."""
import bisect, ctypes, os, re, struct, sys, time
from ctypes import wintypes as wt
k = ctypes.WinDLL('kernel32', use_last_error=True)
MAP = os.path.join(os.path.dirname(os.path.abspath(__file__)), '../../../archive/pre-decomp-research/derived/cossacks_idr.map')
names = []
for l in open(MAP, encoding='latin-1'):
    m = re.match(r'\s*0001:([0-9A-F]{8})\s+(\S+)', l)
    if m: names.append((int(m[1], 16) + 0x401000, m[2]))
names.sort(); K = [n[0] for n in names]
def name(a):
    i = bisect.bisect_right(K, a) - 1
    return '%06X %s+%X' % (a, names[i][1], a - names[i][0]) if i >= 0 and a - names[i][0] < 0x8000 else '%08X' % a
class CTX(ctypes.Structure):                                   # WOW64_CONTEXT
    _fields_ = [('f', wt.DWORD), ('dr', wt.DWORD * 6), ('fs', ctypes.c_byte * 112), ('sGs', wt.DWORD), ('sFs', wt.DWORD), ('sEs', wt.DWORD), ('sDs', wt.DWORD),
                ('Edi', wt.DWORD), ('Esi', wt.DWORD), ('Ebx', wt.DWORD), ('Edx', wt.DWORD), ('Ecx', wt.DWORD), ('Eax', wt.DWORD), ('Ebp', wt.DWORD), ('Eip', wt.DWORD),
                ('sCs', wt.DWORD), ('fl', wt.DWORD), ('Esp', wt.DWORD), ('sSs', wt.DWORD), ('ext', ctypes.c_byte * 512)]
k.OpenThread.restype = ctypes.c_void_p; k.OpenProcess.restype = ctypes.c_void_p
k.Wow64GetThreadContext.argtypes = [ctypes.c_void_p, ctypes.c_void_p]
k.CloseHandle.argtypes = [ctypes.c_void_p]
k.SuspendThread.argtypes = k.ResumeThread.argtypes = [ctypes.c_void_p]
k.ReadProcessMemory.argtypes = [ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t, ctypes.POINTER(ctypes.c_size_t)]
pid, out, stop = int(sys.argv[1]), open(sys.argv[2], 'w', encoding='utf-8', errors='replace'), sys.argv[3]
h = k.OpenProcess(0x410, 0, pid)
def rd(a, n):
    b = ctypes.create_string_buffer(n); g = ctypes.c_size_t()
    k.ReadProcessMemory(h, a, b, n, ctypes.byref(g)); return b.raw[:g.value]
def text(a):                                                   # a Delphi string
    n = rd(a - 4, 4)
    n = struct.unpack('<i', n)[0] if len(n) == 4 else 0
    return rd(a, n).decode('latin-1') if 0 < n < 400 else ''
def u(a):
    d = rd(a, 4); return struct.unpack('<I', d)[0] if len(d) == 4 else 0
VMT = u(0x7C3160)                                              # the class TXGameObject
def isobj(a):                                                  # a game object, alive or freed (the class word stays)
    return a > 0x10000 and u(a) == VMT
def obj(a):
    b = rd(a, 0x1B0)
    if len(b) < 0x1B0: return '?'
    f = lambda x: struct.unpack_from('<I', b, x)[0]
    p = struct.unpack_from('<3f', rd(f(68) + 28, 12) if len(rd(f(68) + 28, 12)) == 12 else bytes(12))
    return 'object %08X uid %d player %08X data %08X parent %08X sto %08X tag %X active %d at %.1f %.1f name "%s"' % (
        a, f(0x174), f(0xA8), f(0xC8), f(0x58), f(0xB0), f(0x188), b[0xA0], p[0], p[2], text(f(8)))
def script():                                                  # the state machine that runs, its state, its owner
    g = u(0x905134); m = u(g + 0x50) if g else 0; st = u(m + 8) if m else 0; o = u(m + 16) if m else 0
    return 'machine %08X state "%s" file "%s" library "%s" owner %s' % (m, text(u(st + 8)), text(u(st + 0x14)), text(u(m + 32)), obj(o) if isobj(o) else '%08X' % o)
def calls(esp, most=40):                                       # the return addresses on a stack
    stack, got = rd(esp, 0x1400), []
    for i in range(0, len(stack) - 3, 4):
        a = struct.unpack_from('<I', stack, i)[0]
        if 0x401000 < a < 0x8F8000:
            b = rd(a - 6, 6)
            if len(b) == 6 and (b[1] == 0xE8 or b[0] == 0xFF or b[4] == 0xFF or b[3] == 0xFF):
                got.append((i, name(a)))
                if len(got) >= most: break
    return got
def threads(first):                                            # where every thread is; those that wait only the first time
    for t in psutil.Process(pid).threads():
        th = k.OpenThread(0x1FFFFF, 0, t.id)
        if not th: continue
        c = CTX(); c.f = 0x10007
        k.SuspendThread(th)
        good = k.Wow64GetThreadContext(th, ctypes.byref(c)); got = calls(c.Esp) if good else []
        k.ResumeThread(th); k.CloseHandle(th)
        busy = t.user_time + t.system_time - cpu.get(t.id, 0); cpu[t.id] = t.user_time + t.system_time
        if got and (first or busy > .01):
            out.write('   thread %d at %s, %.2f s of processor time since the last look\n' % (t.id, name(c.Eip), busy))
            for i, a in got: out.write('      +%03X %s\n' % (i, a))
def cells(n):                                                  # the endless walk round an obstacle: the cells it walks in (ring.py)
    import json, ring
    got = None
    for t in psutil.Process(pid).threads():
        th = k.OpenThread(0x1FFFFF, 0, t.id)
        if not th or got: continue
        c = CTX(); c.f = 0x10007
        k.SuspendThread(th)
        try:
            if k.Wow64GetThreadContext(th, ctypes.byref(c)): got = ring.capture(rd, [(c.Esp, rd(c.Esp, 0x4000))])
        finally: k.ResumeThread(th); k.CloseHandle(th)
    if got:
        f = sys.argv[2][:-4] + '-cells%d.json' % n
        open(f, 'w').write(json.dumps(got)); out.write('   walks round an obstacle: %s, %s\n' % ({x: y for x, y in got.items() if x not in ('cells', 'ring')}, ring.walk(got)[0]))
at, cpu, still = int(sys.argv[4]) if len(sys.argv) > 4 else 0, {}, [None, time.time(), 0, 0]  # game time, since when, looks at it, files of cells
if at: import psutil
def watch():
    d = rd(at, 8); g = struct.unpack('<d', d)[0] / 10 if len(d) == 8 else None; t = time.time()
    if g != still[0]:
        if still[2]: out.write('%.3f FREEZE over: the game time %.2f stood for %.1f s\n' % (t, still[0], t - still[1])); out.flush()
        still[:3] = [g, t, 0]
    elif g and t - still[1] > 2 + 5 * still[2] and still[2] < 8:
        out.write('%.3f FREEZE: the game time %.2f stands for %.1f s\n   script: %s\n' % (t, g, t - still[1], script()))
        for j in range(3): threads(j == 0 and still[2] == 0); time.sleep(.1)
        if still[2] < 3 and still[3] < 12:
            try: cells(still[3]); still[3] += 1
            except Exception as e: out.write('   no cells: %r\n' % e)
        still[2] += 1; out.flush()
if not k.DebugActiveProcess(pid): out.write('no debugger %d\n' % ctypes.get_last_error()); sys.exit(1)
k.DebugSetProcessKillOnExit(False)
ev = ctypes.create_string_buffer(256); count = {}
out.write('attached %.3f\n' % time.time()); out.flush()
while not os.path.exists(stop):
    if at: watch()
    if not k.WaitForDebugEvent(ev, 200): continue
    code, p, t = struct.unpack_from('<III', ev, 0)
    how = 0x10002
    if code == 1:                                              # EXCEPTION_DEBUG_INFO; EXCEPTION_RECORD at +16 (64 bit)
        ex, fl = struct.unpack_from('<II', ev, 16); addr = struct.unpack_from('<Q', ev, 32)[0]
        if ex not in (0x80000003, 0x4000001F): how = 0x80010001
        if ex not in (0x80000003, 0x4000001F, 0x406D1388):
            th = k.OpenThread(0x1FFFFF, 0, t); c = CTX(); c.f = 0x10007; k.Wow64GetThreadContext(th, ctypes.byref(c)); k.CloseHandle(th)
            info = struct.unpack_from('<8Q', ev, 16 + 32)
            key = (ex, c.Eip, info[0] if ex == 0x0EEDFADE else 0); count[key] = count.get(key, 0) + 1
            if count[key] <= 25:
                stack = rd(c.Esp, 0x1400); msg = ''
                if ex == 0x0EEDFADE:                           # Delphi: [0] the address, [1] the object with its message
                    o = info[1]; d = rd(o + 4, 4); msg = text(struct.unpack('<I', d)[0]) if len(d) == 4 else ''
                out.write('%.3f thread %d code %08X at %s info %s first %d %s\n   eax %08X ebx %08X ecx %08X edx %08X esi %08X edi %08X ebp %08X esp %08X\n' % (
                    time.time(), t, ex, name(c.Eip), ['%X' % x for x in info[:3]], struct.unpack_from('<I', ev, 16 + 152)[0], msg,
                    c.Eax, c.Ebx, c.Ecx, c.Edx, c.Esi, c.Edi, c.Ebp, c.Esp))
                out.write('   script: %s\n' % script())
                for r in ('Eax', 'Ebx', 'Esi', 'Edi', 'Edx', 'Ecx'):
                    if isobj(getattr(c, r)): out.write('   %s = %s\n' % (r, obj(getattr(c, r))))
                n = codes = 0; seen = set()
                for i in range(0, len(stack) - 3, 4):
                    a = struct.unpack_from('<I', stack, i)[0]
                    if 0x401000 < a < 0x8F8000:
                        b = rd(a - 6, 6)                       # a call before it?
                        if len(b) == 6 and (b[1] == 0xE8 or b[0] == 0xFF or b[4] == 0xFF or b[3] == 0xFF):
                            out.write('      +%03X %s\n' % (i, name(a))); n += 1
                            if n > 60: break
                    elif a > 0x10000:
                        if isobj(a) and a not in seen:
                            seen.add(a); out.write('      +%03X %s\n' % (i, obj(a)))
                        b = rd(a - 6, 6)                       # compiled script: the code before the return address
                        if codes < 6 and count[key] <= 2 and len(b) == 6 and (b[1] == 0xE8 or b[0] == 0xFF or b[4] == 0xFF) and not 0x70000000 < a:
                            codes += 1; out.write('      +%03X code %08X %s\n' % (i, a, rd(a - 320, 360).hex()))
                        s = text(a)
                        if 2 < len(s) < 200 and s.isprintable(): out.write('      +%03X "%s"\n' % (i, s))
                out.flush()
    k.ContinueDebugEvent(p, t, how)
    if code == 5: break
k.DebugActiveProcessStop(pid)
out.write('counts %s\n' % {('%08X' % a, name(b), c): n for (a, b, c), n in count.items()}); out.close()
