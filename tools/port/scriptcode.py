"""The code of the script compiler: the original against the port, every script the game compiles.

The game compiles its scripts (the global code of dmscript.source, the states of the state machines, the files run by
EvaluateFile) to x86 code in memory. This tool runs a copy of the game as its debugger, with breakpoints in the
script compiler, and keeps the code of every compilation with the names of everything the code refers to.

  scriptcode.py dump original|port|FILE.exe OUT [--steps menu,all,editor,game] [--seconds S] [--trace]
  scriptcode.py compare A B [--show N]           two dumps: scripts, routines, code, registered declarations
  scriptcode.py show DUMP TEXT                   the code of the scripts whose source contains TEXT
  scriptcode.py abi DUMP                         `ret n` of every registered routine against its declaration
  scriptcode.py run [--steps ...] [--trace]      both dumps, the comparison, abi of both (steps menu,all)
  scriptcode.py selftest                         the comparison on made-up code, no game

The copy is light (net.py: its own exe, ini and save folder, the data are links) and runs on the hidden desktop.
How the code is compared: tools/port/SCRIPTCODE.md."""
import collections
import ctypes
import ctypes.wintypes as wt
import gzip
import hashlib
import os
import pickle
import re
import struct
import sys
import threading
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import run    # noqa: E402
import net    # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
FOLDER = ROOT / '.local' / 'port' / 'run'
SAVE = net.DOCS / 'oc3byte'
PORT_EXE = ROOT / '.local' / 'port' / 'bin-win32' / 'OpenCossacks3.exe'
EXES = {'original': net.GAME / 'cossacks_gog.exe', 'port': PORT_EXE}
k32 = ctypes.WinDLL('kernel32', use_last_error=True)

# breakpoints: the routine of the original; the port's symbol names carry the same address
COMPILE, INSTALL, FIXUPS, LINK, ERROR = 0x534F30, 0x51F8A8, 0x52DE34, 0x52E7BC, 0x534ED0
SCRIPT_HOST = 0x905134                             # the variable with the TXDMScript
BREAKS = {COMPILE: 'DSMANAGER$_$TDSMANAGER_$__$$_SUB_00534F30$ANSISTRING$TDSFLAGS$ANSISTRING$$TDSPROGRAM',
          INSTALL: 'DSBASE$_$TDSTYPECOMPILEBASE_$__$$_SUB_0051F8A8$POINTER$LONGINT',
          FIXUPS: 'X64_INSTRSTREAM$_$TX64_INSTRSTREAM_$__$$_SUB_0052DE34$$BOOLEAN',
          LINK: 'X64_LINKER$_$TX64_LINKER_$__$$_SUB_0052E7BC$$BOOLEAN',
          ERROR: 'DSMANAGER$_$TDSMANAGER_$__$$_SUB_00534ED0$ANSISTRING$array_of_const'}
HOST_SYMBOL = 'TC_$XDMSCRIPT_$$_GDMSCRIPT'


# ---------------------------------------------------------------------------------------------- the exe

class Image:
    """an exe file: its sections and, of the port, its symbols"""

    def __init__(self, path):
        self.d = d = Path(path).read_bytes()
        pe = struct.unpack_from('<I', d, 0x3c)[0]
        n, _, ptr, nsym, so = struct.unpack_from('<HIIIH', d, pe + 6)
        self.base = struct.unpack_from('<I', d, pe + 52)[0]
        self.size = struct.unpack_from('<I', d, pe + 80)[0]
        self.secs = [struct.unpack_from('<8sIIII', d, pe + 24 + so + i * 40) for i in range(n)]
        self.symbols, self.names = {}, {}
        i, strings = 0, ptr + nsym * 18
        while ptr and i < nsym:
            nm, v, s, _, c, aux = struct.unpack_from('<8sIhHBB', d, ptr + i * 18)
            if s > 0 and c in (2, 3):
                if nm[:4] == b'\0\0\0\0':
                    o = strings + struct.unpack('<I', nm[4:])[0]
                    nm = d[o:d.index(b'\0', o)]
                nm = nm.rstrip(b'\0').decode('latin-1')
                a = self.base + self.secs[s - 1][2] + v
                self.symbols[nm] = a
                self.names.setdefault(a, nm)
            i += 1 + aux
        self.port = bool(self.symbols)

    def read(self, va, n):
        rva = va - self.base
        for _, vs, a, rs, ro in self.secs:
            if a <= rva < a + max(vs, rs):
                return self.d[ro + rva - a:ro + rva - a + n]
        return b''

    def address(self, va):
        """the address of the original's routine VA in this exe"""
        return self.symbols[BREAKS[va]] if self.port else va

    def host(self):
        return self.symbols[HOST_SYMBOL] if self.port else SCRIPT_HOST

    def native(self, va):
        """the name of a code address: the address of the original's routine, which the port's names carry"""
        if not self.port:
            return '%08X' % va
        nm = self.names.get(va)
        m = re.search(r'SUB_([0-9A-F]{8})', nm or '') or re.search(r'(PORTTRACE[A-Z]+)', nm or '')
        return m.group(1) if m else nm


# ---------------------------------------------------------------------------------------------- the debugger

class Context(ctypes.Structure):                  # WOW64_CONTEXT
    _fields_ = [('ContextFlags', wt.DWORD), ('Dr', wt.DWORD * 6), ('ControlWord', wt.DWORD),
                ('Float', ctypes.c_ubyte * 108), ('Segs', wt.DWORD * 4)] + \
        [(n, wt.DWORD) for n in 'Edi Esi Ebx Edx Ecx Eax Ebp Eip Cs EFlags Esp Ss'.split()] + \
        [('Extended', ctypes.c_ubyte * 512)]


class DebugEvent(ctypes.Structure):
    _fields_ = [('code', wt.DWORD), ('pid', wt.DWORD), ('tid', wt.DWORD), ('pad', wt.DWORD),
                ('u', ctypes.c_uint64 * 20)]


REGS = ('Eax', 'Ecx', 'Edx', 'Ebx', 'Esp', 'Ebp', 'Esi', 'Edi')
k32.ReadProcessMemory.argtypes = [wt.HANDLE, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t, ctypes.c_void_p]
k32.WriteProcessMemory.argtypes = [wt.HANDLE, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t, ctypes.c_void_p]
k32.Wow64GetThreadContext.argtypes = k32.Wow64SetThreadContext.argtypes = [wt.HANDLE, ctypes.c_void_p]
k32.SuspendThread.restype = wt.DWORD
k32.TerminateProcess.argtypes = [wt.HANDLE, wt.UINT]


class Debugger:
    """runs an exe on the hidden desktop and calls handler(va, tid, context) at the first instruction of each
    routine in breaks; that instruction must be a `push register`, which is carried out here"""

    def __init__(self, exe, args, cwd, breaks, handler):
        self.breaks, self.handler, self.pid, self.h = breaks, handler, None, None
        self.code, self.threads, self.stop = None, {}, False
        self.exe, self.args, self.cwd = exe, args, cwd

    def read(self, a, n):
        b = ctypes.create_string_buffer(n)
        return b.raw if a and k32.ReadProcessMemory(self.h, a, b, n, None) else None

    def write(self, a, data):
        if not k32.WriteProcessMemory(self.h, a, data, len(data), None):
            raise OSError(ctypes.get_last_error(), 'WriteProcessMemory %08X' % a)

    def poll(self):
        return self.code

    def loop(self):
        import subprocess
        run.DESKTOP = run.open_hidden_desktop()
        os.environ['_NO_DEBUG_HEAP'] = '1'
        si, pi = run.STARTUPINFOW(), run.PROCESS_INFORMATION()
        si.cb = ctypes.sizeof(si)
        si.lpDesktop = 'WinSta0\\' + run.HIDDEN_DESKTOP
        cmd = ctypes.create_unicode_buffer(subprocess.list2cmdline([str(self.exe)] + self.args))
        if not k32.CreateProcessW(None, cmd, None, None, False, 0x08000002, None, str(self.cwd), ctypes.byref(si),
                                  ctypes.byref(pi)):       # CREATE_NO_WINDOW, DEBUG_ONLY_THIS_PROCESS
            raise OSError(ctypes.get_last_error(), 'CreateProcessW')
        self.h, self.pid = pi.hProcess, pi.dwProcessId
        push, e = {}, DebugEvent()
        try:
            while self.code is None:
                if self.stop:
                    k32.TerminateProcess(self.h, 143)
                    self.stop = False
                if not k32.WaitForDebugEvent(ctypes.byref(e), 200):
                    continue
                status = 0x00010002                        # DBG_CONTINUE
                if e.code == 3:                            # the process: hFile, hProcess, hThread
                    self.threads[e.tid] = e.u[2]
                    k32.CloseHandle(ctypes.c_void_p(e.u[0]))
                    for a, va in self.breaks.items():
                        push[a] = self.read(a, 1)[0]
                        if not 0x50 <= push[a] <= 0x57:
                            raise RuntimeError('%08X does not begin with a push' % a)
                        self.write(a, b'\xcc')
                elif e.code == 2:
                    self.threads[e.tid] = e.u[0]
                elif e.code == 4:
                    self.threads.pop(e.tid, None)
                elif e.code == 5:
                    self.code = e.u[0] & 0xFFFFFFFF
                elif e.code == 6 and e.u[0]:
                    k32.CloseHandle(ctypes.c_void_p(e.u[0]))
                elif e.code == 1:
                    code, addr = e.u[0] & 0xFFFFFFFF, e.u[2]
                    if code in (0x4000001F, 0x80000003):
                        if addr in self.breaks:
                            c = Context(ContextFlags=0x1000F)
                            th = self.threads[e.tid]
                            k32.Wow64GetThreadContext(th, ctypes.byref(c))
                            self.handler(self.breaks[addr], e.tid, c)
                            v = getattr(c, REGS[push[addr] - 0x50])
                            c.Esp -= 4
                            self.write(c.Esp, struct.pack('<I', v))
                            c.Eip = addr + 1
                            c.ContextFlags = 0x10003
                            k32.Wow64SetThreadContext(th, ctypes.byref(c))
                    else:
                        status = 0x80010001                # the game's own exceptions
                k32.ContinueDebugEvent(e.pid, e.tid, status)
        except BaseException:
            k32.TerminateProcess(self.h, 143)
            self.code = 143
            raise


# ---------------------------------------------------------------------------------------------- the script objects

class Objects:
    """the objects of the script compiler in the memory of the game (dsBase; the same layout in both programs)"""

    def __init__(self, dbg, image):
        self.r, self.image, self.classes, self.cache = dbg.read, image, {}, {}

    def fresh(self):
        self.cache = {}

    def d(self, a):
        b = self.r(a, 4)
        return struct.unpack('<I', b)[0] if b else 0

    def string(self, p, limit=1 << 24):
        if not p:
            return ''
        b = self.r(p - 4, 4)
        n = struct.unpack('<i', b)[0] if b else -1
        return (self.r(p, n) or b'').decode('latin-1') if 0 < n < limit else ''

    def cls(self, p):
        """the class name of an object, None when p is none"""
        v = self.d(p)
        if v in self.classes:
            return self.classes[v]
        if not self.image.base <= v < self.image.base + self.image.size:
            return None
        # a class table: in Delphi it holds its own address, in Free Pascal the instance size and its negative
        if self.image.port and ((self.d(v) + self.d(v + 4)) & 0xFFFFFFFF or not self.d(v)) or \
                not self.image.port and self.d(v - 0x4C) != v:
            return None
        q = self.d(v + 12 if self.image.port else v - 0x2C)
        b = self.r(q, 1) if self.image.base <= q < self.image.base + self.image.size else None
        s = self.r(q + 1, b[0]) if b and b[0] else b''
        s = s.decode('latin-1') if s and re.fullmatch(rb'\w+', s) else None
        self.classes[v] = s
        return s

    def items(self, p):
        if not p:
            return []
        p += 8 * self.image.port              # the list begins 8 bytes later in Free Pascal (TPersistent, interface)
        n = self.d(p + 0x0C)
        b = self.r(self.d(p + 8), n * 4) if 0 < n < 1 << 20 else None
        return list(struct.unpack('<%dI' % n, b)) if b else []

    def name(self, p):
        """names made of an address (dsBase 0x51FA14, dsCompiler 0x530D0C) without it"""
        s = self.string(self.d(p + 4))
        if s == 'unnamed%d' % struct.unpack('<i', struct.pack('<I', p))[0]:
            return ''
        if s.startswith('@tmp'):
            b = '@tmp%d' % struct.unpack('<i', self.r(p + 8, 4))[0]
            return '@tmp#' + s[len(b):] if s.startswith(b) else s
        return s

    def owner(self, p):
        out, q = [], self.d(p + 8)
        while q and len(out) < 20:
            s = self.name(q)
            if s:
                out.append(s)
            q = self.d(q + 8)
        return '.'.join(reversed(out))

    def type(self, p):
        if not p:
            return '-'
        if p not in self.cache:
            c = self.cls(p)
            kind, signed = self.r(p + 0x2C, 2)
            s = '%s:%s%d%s' % (self.name(p), c, kind, 's' if signed else 'u')
            if c == 'TDSTypeArray':
                lo, hi, el = struct.unpack('<iiI', self.r(p + 0x34, 12))
                s += '[%d..%d of %s]' % (lo, hi, self.type(el))
            else:
                s += '/%d' % struct.unpack('<i', self.r(p + 0x30, 4))[0]
            self.cache[p] = s
        return self.cache[p]

    def constant(self, p):
        i, b, f = self.r(p + 0x20, 4).hex(), self.r(p + 0x24, 1).hex(), self.r(p + 0x28, 4).hex()
        return 'text %r int %s bool %s float %s' % (self.string(self.d(p + 0x1C)), i, b, f)

    def params(self, p):
        """[(name, type, flags, default or None)] of a routine"""
        out = []
        for q in self.items(self.d(p + 0x38)):
            out.append((self.name(q), self.type(self.d(q + 0x18)), self.d(q + 0x10) & ~6))
        return out

    def routine(self, p):
        return '%s(%s):%s kind %d' % (self.name(p), '; '.join('%s:%s/%X' % x for x in self.params(p)),
                                      self.type(self.d(p + 0x3C)), self.r(p + 0x40, 1)[0])

    def describe(self, p):
        """what an object of the script compiler is, without addresses"""
        if ('o', p) in self.cache:
            return self.cache['o', p]
        c = self.cls(p)
        if c is None:
            s = None
        elif c == 'TDSLabel':
            s = 'label'
        elif c in ('TDSFunction', 'TDSProgram'):
            s = 'routine %s.%s' % (self.owner(p), self.routine(p))
        elif c == 'TDSConstant':
            s = 'constant %s.%s:%s %s' % (self.owner(p), self.name(p), self.type(self.d(p + 0x18)), self.constant(p))
        elif c == 'TDSVariable':
            s = 'variable %s.%s:%s ^%d' % (self.owner(p), self.name(p), self.type(self.d(p + 0x18)), self.d(p + 0x0C))
        elif c.startswith('TDSType'):
            s = 'type %s.%s' % (self.owner(p), self.type(p))
        else:
            s = c
        self.cache['o', p] = s
        return s

    def pointer(self, v):
        """the thing a 32-bit value points to: a value of a constant, an object, a string; None for a number"""
        if v < 0x10000 or v >= 0xFFFF0000:
            return None
        if ('p', v) in self.cache:
            return self.cache['p', v]
        s = None
        for off, what in ((0x20, 'int'), (0x24, 'bool'), (0x28, 'float'), (0x1C, 'text')):
            if self.cls(v - off) == 'TDSConstant':
                t = self.type(self.d(v - off + 0x18))
                s = 'value of a constant (%s) %s %s' % (t, what, self.r(v, 4).hex())
                break
        else:
            if self.cls(v):
                s = self.describe(v)
            else:
                h = self.r(v - 8, 8)
                if h:
                    ref, n = struct.unpack('<ii', h)
                    if (ref == -1 or 0 < ref < 1 << 20) and 0 < n < 1 << 20:
                        b = self.r(v, n + 1)
                        if b and b[-1] == 0:
                            s = 'string %r' % b[:-1].decode('latin-1')
        self.cache['p', v] = s
        return s


# ---------------------------------------------------------------------------------------------- the dump

class Recorder:
    """the compilations of a game, in their order"""

    def __init__(self, image):
        self.image, self.open, self.link, self.table = image, {}, {}, {}
        self.sequence, self.codes, self.sources, self.cw = [], {}, {}, collections.Counter()
        self.want_table = threading.Event()
        self.stage, self.native_table = 'start', None
        self.registered = {}

    def attach(self, dbg):
        self.o = Objects(dbg, self.image)
        self.r = dbg.read

    def __call__(self, va, tid, c):
        o = self.o
        if va == COMPILE:
            if self.want_table.is_set():
                self.declarations()
                self.want_table.clear()
            src = o.string(c.Edx)
            key = hashlib.md5(src.encode('latin-1')).hexdigest()
            self.sources.setdefault(key, src)
            entry = {'source': key, 'options': c.Ecx, 'stage': self.stage, 'errors': [], 'code': None}
            self.open[tid] = entry
            self.sequence.append(entry)
        elif tid not in self.open:
            return
        elif va == ERROR:
            self.open[tid]['errors'].append(o.string(c.Edx))
        elif va == LINK:
            self.link[tid] = {'linker': c.Eax}
        elif va == FIXUPS:
            s = c.Eax
            n, m, k = o.d(s + 0x20), o.d(s + 0x28), o.d(s + 8)
            fx = o.r(o.d(s + 0x1C), n * 16) if n else b''
            sy = o.r(o.d(s + 0x24), m * 12) if m else b''
            self.link[tid].update(fixups=[struct.unpack_from('<iBBxxIi', fx, i * 16) for i in range(n)],
                                  symbols=[struct.unpack_from('<iBxxxI', sy, i * 12) for i in range(m)],
                                  used=o.d(s + 0x18), instructions=o.r(o.d(s + 4), k * 57) if k else b'')
        elif va == INSTALL and tid in self.link:
            e, l = self.open.pop(tid), self.link.pop(tid)
            code = o.r(c.Edx, c.Ecx) or b''
            key = (e['source'], e['options'])
            n = 0
            while (key + (n,)) in self.codes and self.codes[key + (n,)]['size'] != len(code):
                n += 1                                     # the same source with other code: kept as well
            e['code'] = key + (n,)
            if e['code'] not in self.codes:
                self.codes[e['code']] = self.program(c.Eax, c.Edx, code, l)

    def program(self, prog, at, code, l):
        import capstone
        o = self.o
        o.fresh()
        fix, refs = {}, []
        for off, kind, width, sym, target in l['fixups']:
            fix[off] = width
            size = {1: 1, 2: 2, 3: 4}[width]
            v = int.from_bytes(code[off:off + size], 'little', signed=True)
            if kind == 1:
                refs.append((off, size, 'native ' + (self.image.native(target & 0xFFFFFFFF) or '?'), 'f'))
            else:
                flags = o.d(sym + 0x10)
                a = o.d(sym + 0x14)
                inside = at <= a < at + len(code)
                what = o.describe(sym)
                if kind == 2 and not inside or kind == 3 and flags & 0x100 and not inside:
                    refs.append((off, size, 'address of ' + what, 'f'))
                else:
                    refs.append((off, size, '%d %s' % (v, what), 'f'))
        md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
        md.detail = True
        pos, bad = 0, None
        used = l['used']
        # the instruction records of the encoder (X64_Command, $39 bytes): per operand its kind (2 memory,
        # 3 immediate) and the object whose address, offset or size it holds
        records = [x[:6] for x in struct.iter_unpack('<B19xIBB19xIB2xIB', l['instructions'])
                   if x[6] and x[7] not in (4, 5)]
        count = 0
        for i in md.disasm(code[:used], 0):
            en = i.encoding
            k1, s1, f1, k2, s2, f2 = records[count] if count < len(records) else (0,) * 6
            count += 1
            field = {2: (en.disp_offset, en.disp_size), 3: (en.imm_offset, en.imm_size)}
            named = set()
            for kind, sym, fx in ((k1, s1, f1), (k2, s2, f2)):
                off, size = field.get(kind, (0, 0))
                if not sym or not off or pos + off in fix:
                    continue
                named.add(off)
                v = int.from_bytes(code[pos + off:pos + off + size], 'little', signed=True)
                what = o.describe(sym)
                if o.d(sym + 0x10) & 0x100 and what.startswith('variable'):
                    d = (v - o.d(sym + 0x14)) & 0xFFFFFFFF
                    refs.append((pos + off, size, 'address of %s +%d' % (what, d), 'f'))
                else:
                    refs.append((pos + off, size, '%d %s' % (v, what), 'f'))
            for off, size in ((en.disp_offset, en.disp_size), (en.imm_offset, en.imm_size)):
                if off and size == 4 and off not in named and pos + off not in fix:
                    v = int.from_bytes(code[pos + off:pos + off + 4], 'little')
                    p = o.pointer(v)
                    if p:
                        refs.append((pos + off, 4, p, 'p'))
            pos += i.size
        if pos < used or count != len(records):
            bad = 'decoded %d of %d bytes, %d of %d instructions' % (pos, used, count, len(records))
        routines = []
        for lp in o.items(o.d(l['linker'] + 4)):
            p = o.d(lp + 0x10)
            isprog = o.cls(p) == 'TDSProgram'
            routines.append((o.routine(p), o.d(p + 0x70) if isprog else 0, o.d(p + 0x78) if isprog else 0,
                             o.d(p + 0x7C) if isprog else 0, o.d(p + 0x14) - at if isprog else -1))
        return {'size': len(code), 'used': used, 'code': code[:used], 'refs': sorted(refs), 'bad': bad,
                'labels': [(off, o.describe(s)) for off, _, s in l['symbols']], 'routines': routines,
                'members': self.members(prog)}

    def members(self, p):
        """constants, types with their fields, global variables of a program"""
        o, out = self.o, []
        out += [o.describe(q) for q in o.items(o.d(p + 0x20))]
        for q in o.items(o.d(p + 0x24)):
            out.append(o.describe(q))
            if o.cls(q) == 'TDSTypeClass':
                out += ['   +%d %s' % (o.d(f + 0x14), o.describe(f)) for f in o.items(o.d(q + 0x50))]
        out += [o.describe(q) for q in o.items(o.d(p + 0x50))]
        return out

    def declarations(self):
        """everything registered with the script host (TXDMScript): the engine's functions, constants, types"""
        o = self.o
        o.fresh()
        host = o.d(self.image.host())
        t = {}
        t['functions'] = [(o.routine(q), o.d(q + 0x14), o.d(q + 0x10) & ~6, o.params(q), o.type(o.d(q + 0x3C)))
                          for q in o.items(o.d(host + 0x18))]
        t['constants'] = [o.describe(q) for q in o.items(o.d(host + 0x20))]
        t['types'] = []
        for q in o.items(o.d(host + 0x24)):
            t['types'].append(o.describe(q))
            if o.cls(q) == 'TDSTypeClass':
                t['types'] += ['   +%d %s' % (o.d(f + 0x14), o.describe(f)) for f in o.items(o.d(q + 0x50))]
                t['types'] += ['   ' + o.routine(f) for f in o.items(o.d(q + 0x18))]
        t['variables'] = [o.describe(q) for q in o.items(o.d(host + 0x34))]
        self.table = t

    def save(self, path, exe):
        with gzip.open(path, 'wb', 3) as f:
            pickle.dump({'exe': str(exe), 'port': self.image.port, 'sequence': self.sequence, 'codes': self.codes,
                         'sources': self.sources, 'table': self.table, 'cw': dict(self.cw)}, f)


class Game(net.Copy):
    """the copy of this tool (net.py's, in a folder of its own)"""

    def __init__(self, exe, trace=False):
        super().__init__(0, exe)
        self.game, self.name, self.save, self.trace = FOLDER, 'OC3Byte', SAVE, trace

    def prepare(self):
        if all(net.is_link(self.game / s) for s in ('data', 'dlcs')):
            net._ready['base'] = True                      # the links are there: the full folder is not touched
        super().prepare()
        ini = self.game / (self.name + '.ini')
        t = re.sub(r'(?m)^\s*Diagnostics\.\w+\s*=.*\n?', '', ini.read_text(encoding='latin-1'))
        t = re.sub(r'(?m)^(\s*)(GameSaveDirectoryPath\s*=.*)$', r'\1\2\n\1Diagnostics.ScriptTrace = %s\n'
                   r'\1Diagnostics.ErrorDialog = false\n\1Diagnostics.MaxDumps = 1' % str(self.trace).lower(),
                   t, count=1)
        ini.write_text(t, encoding='latin-1')
        for f in list(FOLDER.glob('log/*')) + list(FOLDER.glob('logs/*')) + list(FOLDER.glob('OC3Byte*.exe')):
            try:
                f.unlink()
            except OSError:
                pass

    def launch(self, recorder):
        """the game under the debugger, in a thread of its own"""
        self.prepare()
        data, n = net.share_reading(Path(self.exe).read_bytes())
        if not n:
            raise SystemExit('%s: no table of share modes' % self.exe)
        target = self.game / (self.name + '.exe')
        target.write_bytes(data)
        im = recorder.image
        self.p = Debugger(target, ['-restart'], self.game, {im.address(v): v for v in BREAKS}, recorder)
        recorder.attach(self.p)
        self.thread = threading.Thread(target=self.p.loop, daemon=True)
        self.thread.start()
        while self.p.pid is None and self.thread.is_alive():
            time.sleep(0.05)
        self.pid = self.p.pid
        run.start_quiet_guard(self.pid, lambda: self.p.code is None)
        threading.Thread(target=self.control_words, args=(recorder,), daemon=True).start()
        net.say(self.name, 'started', Path(self.exe).name, 'pid', self.pid)

    def control_words(self, recorder):
        """the x87 control word of the main thread, sampled 20 times a second at any place of the program"""
        main = None
        while self.p.code is None:
            time.sleep(0.05)
            main = main or next(iter(self.p.threads.values()), None)
            if main is None or k32.SuspendThread(ctypes.c_void_p(main)) == 0xFFFFFFFF:
                continue
            c = Context(ContextFlags=0x1000F)
            if k32.Wow64GetThreadContext(main, ctypes.byref(c)):
                recorder.cw[(recorder.stage, '%04X' % (c.ControlWord & 0xFFFF))] += 1
            k32.ResumeThread(ctypes.c_void_p(main))

    def end(self):
        if self.p and self.p.code is None:
            self.p.stop = True
            self.thread.join(20)
            net.say('stopped pid', self.pid)


# a single player game as bench.py's, with four different nations
NATIONS = 'case i of 0: gMap.players[i].cid := 6; 1: gMap.players[i].cid := 1; 2: gMap.players[i].cid := 4; ' \
          'else gMap.players[i].cid := 9; end;'


def dump(exe, out, steps, seconds, trace=False):
    import bench
    im = Image(exe)
    rec = Recorder(im)
    g = Game(exe, trace)
    g.launch(rec)
    try:
        a = g.wait_for(lambda a: a.get('mode') == '0', timeout=300)
        net.say('main menu,', len(rec.sequence), 'compilations,', len(rec.codes), 'codes; state', a.get('state'))
        rec.want_table.set()
        while rec.want_table.is_set():
            g.command('')
        rec.stage = 'menu'
        if 'all' in steps:                                # every state of every state machine file of the data
            rec.stage = 'all'
            files = sorted('.\\' + str(f.relative_to(g.game)) for d in ('data', 'dlcs')
                           for f in (g.game / d).rglob('*.aix'))
            for i in range(0, len(files), 8):
                g.command('\n'.join("StateMachineLibraryGetOrAddExt('%s', True, '');" % f for f in files[i:i + 8]))
            g.command('StateMachineLibraryCompile;', timeout=300)
            net.say(len(files), 'files,', len(rec.sequence), 'compilations,', len(rec.codes), 'codes')
        if 'editor' in steps:
            rec.stage = 'editor'
            g.command("_gui_SendTagToState('EventMainMenu', 107);")
            g.wait_for(lambda a: a.get('mode') == '2', timeout=300)
            time.sleep(3)
            g.command("_gui_SendTagToState('EventMenu', 106);")
            g.wait_for(lambda a: a.get('mode') == '0', timeout=300)
            net.say('editor left,', len(rec.sequence), 'compilations,', len(rec.codes), 'codes')
        if 'game' in steps:
            rec.stage = 'game'
            g.command("_gui_SendTagToState('EventMainMenu', 102);")
            time.sleep(2)
            g.command(bench.SKIRMISH.replace('gMap.players[i].cid := 6;', NATIONS))
            time.sleep(1)
            g.command("_gui_SendTagToState('EventCustomGame', 103);")
            g.wait_for(lambda a: a.get('mode') == '1' and a.get('stage') == '2', timeout=600, poll=2)
            net.say('in the game,', len(rec.sequence), 'compilations,', len(rec.codes), 'codes')
            time.sleep(seconds)
            g.command('')
    finally:
        g.end()
        rec.save(out, exe)
        net.say('%d compilations, %d codes, %d declarations -> %s' % (
            len(rec.sequence), len(rec.codes), len(rec.table.get('functions', ())), out))


# ---------------------------------------------------------------------------------------------- the comparison

def load(path):
    with gzip.open(path, 'rb') as f:
        return pickle.load(f)


def ours(src):
    """a script of the test stand itself"""
    return 'benchAck' in src or 'bench\\cmd' in src or src.strip() == '// no command'


def differences(a, b):
    """the differences of two codes of the same source, a list of (offset, text)"""
    out = []
    ra, rb = {r[0]: r for r in a['refs']}, {r[0]: r for r in b['refs']}
    ca, cb = bytearray(a['code']), bytearray(b['code'])
    for off in sorted(set(ra) | set(rb)):
        x, y = ra.get(off), rb.get(off)
        n = (x or y)[1]
        if ca[off:off + n] == cb[off:off + n] and 'f' not in (x or y)[3] + (y or x)[3]:
            continue                                         # the same number on both sides
        if x and y and x[1:] == y[1:]:
            ca[off:off + n] = cb[off:off + n] = bytes(n)     # the same thing at two addresses
        else:
            out.append((off, 'refers to %s | %s' % (x and x[2], y and y[2])))
    if len(ca) != len(cb):
        out.append((min(len(ca), len(cb)), 'size %d | %d' % (len(ca), len(cb))))
    if ca != cb:
        i = next((i for i in range(min(len(ca), len(cb))) if ca[i] != cb[i]), None)
        if i is not None:
            out.append((i, 'bytes %s | %s' % (ca[i:i + 12].hex(), cb[i:i + 12].hex())))
    for k in ('labels', 'routines', 'members', 'size', 'bad'):
        if a[k] != b[k]:
            if isinstance(a[k], list):
                d = next(((x, y) for x, y in zip(a[k], b[k]) if x != y), (len(a[k]), len(b[k])))
                out.append((-1, '%s: %s | %s' % ((k,) + d)))
            else:
                out.append((-1, '%s: %s | %s' % (k, a[k], b[k])))
    return sorted(out)


HOOKS = {'native 0051D010': 5, 'native 0051D0C4': 3, 'native 0051D174': 3}   # with the pushes of their arguments
# the port's hooks of a script that is not debugged (DSManager.cPortTraceOnly) and the debugger's at the same place
TRACE_HOOKS = {'native PORTTRACEPOINT': 'native 0051D010', 'native PORTTRACEENTER': 'native 0051D0C4',
               'native PORTTRACELEAVE': 'native 0051D174'}
HOOK_OPTIONS = 0x80000040                          # option bits that only choose the hooks


def plain_hooks(d):
    """names the trace hooks as the debugger's hooks at the same place; returns how many calls of both kinds there are"""
    n = collections.Counter()
    for c in d['codes'].values():
        for r in c['refs']:
            n['trace'] += r[2] in TRACE_HOOKS
            n['debugger'] += r[2] in HOOKS
        c['refs'] = [r[:2] + (TRACE_HOOKS.get(r[2], r[2]),) + tuple(r[3:]) for r in c['refs']]
    return n


def without_hooks(c):
    """the code without the calls of the debugger hooks (compile option $40, the script trace of the port): a list of
    instructions, each its bytes and what it refers to; places inside the code are numbers of instructions"""
    import capstone
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    refs = {r[0]: r for r in c['refs']}
    items, place, own = [], {}, {l[0] for l in c['labels']}
    for at, size, _, _ in md.disasm_lite(c['code'], 0):
        place[at] = len(items)
        mine = [refs[o] for o in range(at, at + size) if o in refs]
        n = next((HOOKS[r[2]] for r in mine if r[2] in HOOKS), 0)
        if n:
            del items[len(items) - n + 1:]
            continue
        b, names, sure = bytearray(c['code'][at:at + size]), [], []
        raw = bytearray(b)
        for off, n, what, kind in mine:
            v = int.from_bytes(c['code'][off:off + n], 'little', signed=True)
            if (c['code'][at] in (0xE8, 0xE9) or c['code'][at] == 0x0F and c['code'][at + 1] & 0xF0 == 0x80) and \
                    off + n == at + size and off + n + v in own:
                names.append(('to', off + n + v))
                sure.append(names[-1])
                b[off - at:off - at + n] = raw[off - at:off - at + n] = bytes(n)
            else:
                names.append(what)
                if 'p' not in kind:
                    sure.append(what)
                if what.startswith(('address of', 'native')) or 'p' in kind:
                    b[off - at:off - at + n] = bytes(n)
                    if 'p' not in kind:
                        raw[off - at:off - at + n] = bytes(n)
        items.append((bytes(b), names, bytes(raw), sure))
    place[c['used']] = len(items)
    # a place whose instructions were the arguments of a hook is the place of the first one after them
    fix = {}
    for o in place:
        fix[o] = min(place[o], len(items))
    def places(names):
        return [('to', fix[x[1]]) if isinstance(x, tuple) else x for x in names]
    return [(b, places(names), raw, places(sure)) for b, names, raw, sure in items], fix


def same_item(p, q):
    """one instruction of two codes: the same bytes and names, or the same number that only one side took for a pointer
    (a float constant can be an address where that process has a string by chance)"""
    return p[:2] == q[:2] or p[2:] == q[2:]


def traced(a, b):
    """differences of a code without and one with the debugger hooks"""
    (x, px), (y, py) = without_hooks(a), without_hooks(b)
    out = []
    i = next((i for i, (p, q) in enumerate(zip(x, y)) if not same_item(p, q)), None)
    if i is None and len(x) != len(y):
        i = min(len(x), len(y))
    if i is not None:
        out.append((i, 'instruction %d of %d | %d: %s | %s' % (i, len(x), len(y), x[i:i + 1], y[i:i + 1])))
    for k, at in (('labels', 0), ('routines', 4)):
        u = [r[:at] + (px.get(r[at], r[at]),) + r[at + 1:] for r in a[k]]
        v = [r[:at] + (py.get(r[at], r[at]),) + r[at + 1:] for r in b[k]]
        if u != v:
            out.append((-1, '%s: %s' % (k, next(((p, q) for p, q in zip(u, v) if p != q), (len(u), len(v))))))
    if a['members'] != b['members']:
        out.append((-1, 'members differ'))
    return out


def title(src):
    ls = [l.strip() for l in src.splitlines() if l.strip()]
    return (ls[0] if ls else '(empty)')[:90]


def order(d):
    """the first compilations of the sources, in their order, without the stand's own scripts"""
    out, seen = [], set()
    for e in d['sequence']:
        if e['source'] not in seen and not ours(d['sources'][e['source']]):
            seen.add(e['source'])
            out.append(e['source'])
    return out


def compare(pa, pb, show=10):
    a, b = load(pa), load(pb)
    print('A', a['exe'], '\nB', b['exe'])
    for n, d in (('A', a), ('B', b)):
        c = plain_hooks(d)
        print('calls of hooks in the scripts of %s: %d of the script trace, %d of the debugger' % (
            n, c['trace'], c['debugger']))
    oa, ob = order(a), order(b)
    both = [s for s in oa if s in set(ob)]
    print('scripts: A %d, B %d, both %d; compilations: A %d, B %d' % (
        len(oa), len(ob), len(both), len(a['sequence']), len(b['sequence'])))
    for n, x, y, d in (('A', oa, set(ob), a), ('B', ob, set(oa), b)):
        only = [s for s in x if s not in y]
        for s in only[:show]:
            st = next(e['stage'] for e in d['sequence'] if e['source'] == s)
            print('  only in %s (%s): %s' % (n, st, title(d['sources'][s])))
        if len(only) > show:
            print('  ... %d more' % (len(only) - show))
    ia, ib = [s for s in oa if s in set(both)], [s for s in ob if s in set(both)]
    k = next((i for i, (x, y) in enumerate(zip(ia, ib)) if x != y), None)
    print('order of the first compilations:', 'the same' if k is None else 'differs from number %d on: %s | %s' % (
        k, title(a['sources'][ia[k]]), title(b['sources'][ib[k]])))

    def by_source(d):
        out, errs, opts = collections.defaultdict(dict), {}, collections.defaultdict(set)
        for (s, o, n), c in d['codes'].items():
            out[s][(o & ~HOOK_OPTIONS, n)] = c
            c['hooks'] = bool(o & 0x40)
        for e in d['sequence']:
            opts[e['source']].add(e['options'] & ~HOOK_OPTIONS)
            errs.setdefault(e['source'], (e['errors'], e['code'] is not None))
        return out, errs, opts

    (ca, ea, ta), (cb, eb, tb) = by_source(a), by_source(b)
    codes = size = routines = refs = bad = 0
    for s in both:
        if ea[s] != eb[s]:
            print('  errors differ: %s: %s | %s' % (title(a['sources'][s]), ea[s], eb[s]))
            bad += 1
        if ta[s] != tb[s] or set(ca[s]) != set(cb[s]):
            print('  options differ: %s: %s %s | %s %s' % (
                title(a['sources'][s]), ta[s], set(ca[s]), tb[s], set(cb[s])))
            bad += 1
        for key in set(ca[s]) & set(cb[s]):
            x, y = ca[s][key], cb[s][key]
            codes, size = codes + 1, size + x['used']
            routines, refs = routines + len(x['routines']), refs + len(x['refs'])
            d = differences(x, y) if x['hooks'] == y['hooks'] else traced(x, y)
            if d:
                bad += 1
                if bad <= show:
                    print('  DIFFERENT %s (%d bytes, %d differences)' % (title(a['sources'][s]), x['used'], len(d)))
                    for off, t in d[:show]:
                        print('     %06X %s' % (off & 0xFFFFFF, t[:400]))
    print('compared: %d codes, %d routines, %d bytes, %d references; %d scripts differ' % (
        codes, routines, size, refs, bad))
    for k in ('functions', 'constants', 'types', 'variables'):
        x, y = a['table'].get(k, []), b['table'].get(k, [])
        if k == 'functions':
            x, y = [(r[0], r[2]) for r in x], [(r[0], r[2]) for r in y]
        same = x == y
        print('registered %s: %d | %d, %s' % (
            k, len(x), len(y), 'the same, in the same order' if same else 'DIFFERENT'))
        if not same:
            bad += 1
            for t, p, q in (('only A', x, set(y)), ('only B', y, set(x))):
                for r in [r for r in p if r not in q][:show]:
                    print('   %s: %s' % (t, str(r)[:300]))
            if sorted(map(str, x)) == sorted(map(str, y)):
                i = next(i for i, (p, q) in enumerate(zip(x, y)) if p != q)
                print('   another order from number %d on: %s | %s' % (i, str(x[i])[:120], str(y[i])[:120]))
    for n, d in (('A', a), ('B', b)):
        print('x87 control words of the main thread, samples per stage, %s: %s' % (n, ', '.join(
            '%s %s %d' % (k + (v,)) for k, v in sorted(d['cw'].items()))))
    return bad == 0


def argument_bytes(r):
    """the bytes that the script code pushes for a registered routine: its parameters, and the address of a result
    that is a string, an array or a class"""
    n = 0
    for _, t, flags in r[3]:
        m = re.search(r':TDS\w+?(\d)[su](?:/(\d+))?', t)
        n += (int(m.group(2)) + 3) & ~3 if not flags & 0x10 and m and m.group(1) == '7' else 4
    return n + 4 * bool(re.search(r':TDS\w+?[467][su]', r[4]))


def abi(path):
    """`ret n` of the native routines of a dump against their declarations"""
    import bisect
    import capstone
    d = load(path)
    im = Image(d['exe'])
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    rows = [r for r in d['table']['functions'] if im.base <= r[1] < im.base + im.size]
    idr = ROOT / 'archive/pre-decomp-research/derived/cossacks_idr.map'
    starts = sorted({r[1] for r in rows} | ({int(x, 16) + 0x401000 for x in re.findall(
        r'0001:([0-9A-F]{8}) ', idr.read_text(encoding='latin-1'))} if not im.port else set()))
    bad = 0
    for r in rows:
        # Delphi: `ret` also ends the finally blocks before the end of the routine, all of it is read;
        # Free Pascal: the first ret is the end of the routine
        k = bisect.bisect_right(starts, r[1])
        size = 20000 if im.port or k == len(starts) else starts[k] - r[1]
        found, body, pos = set(), im.read(r[1], size), 0
        while pos < len(body):
            for at, n, mn, op in md.disasm_lite(body[pos:], pos):
                pos = at + n
                if mn == 'ret':
                    found.add(int(op, 16) if op else 0)
                    if im.port:
                        break
            if im.port:
                break
            pos += 1                                        # a jump table in the code: on to the next byte
        n = argument_bytes(r)
        if (found - {0} or {0}) != {n}:
            bad += 1
            print('  %08X %s: %d bytes pushed, ret %s' % (r[1], r[0], n, sorted(found)))
    print('%d native routines, %d take off another number of bytes than the script code pushes' % (len(rows), bad))
    return bad == 0


def show_code(path, text):
    import capstone
    d = load(path)
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    for (s, o, _), c in d['codes'].items():
        if text not in d['sources'][s]:
            continue
        print('==== %s (options %X)' % (title(d['sources'][s]), o))
        refs, labels = {r[0]: r[2] for r in c['refs']}, dict(c['labels'])
        for i in md.disasm(c['code'], 0):
            if labels.get(i.address, 'label') != 'label':
                print(labels[i.address])
            print('%06X %-22s %s %s  %s' % (i.address, i.bytes.hex(), i.mnemonic, i.op_str, ' | '.join(
                refs[k] for k in range(i.address, i.address + i.size) if k in refs)))


def selftest():
    """the comparison on made-up code"""
    def code(var, call, jump='eb02', hooks=False, name='variable a:integer', push=None, thing=None):
        h = bytes.fromhex('6a016a025568') + struct.pack('<I', var) + b'\xe8' + struct.pack('<I', call) if hooks else b''
        # mov eax,[var]; jmp +2; xor ecx,ecx; call routine; [push number;] ret
        c = h + b'\xa1' + struct.pack('<I', var) + bytes.fromhex(jump + '31c9e8') + struct.pack('<I', call) + \
            (b'\x68' + struct.pack('<I', push) if push else b'') + b'\xc3'
        n = len(h)
        refs = [(n + 1, 4, 'address of ' + name, 'f'), (n + 10, 4, 'address of routine f', 'f')]
        if hooks:
            refs = [(11, 4, 'native 0051D010', 'f')] + refs
        if thing:
            refs.append((n + 15, 4, thing, 'p'))
        return {'size': len(c), 'used': len(c), 'code': c, 'refs': refs, 'bad': None, 'members': [],
                'labels': [(0, 'routine main'), (n + 9, 'label')], 'routines': [('main', 0, 4, 0, 0)]}
    a = code(0x904464, 0x1000)
    assert differences(a, code(0xC658C0, 0x2000)) == []                       # the same things elsewhere
    assert differences(a, code(0xC658C0, 0x2000, name='variable b:integer'))  # another variable
    assert differences(a, code(0xC658C0, 0x2000, jump='eb00'))                # another jump
    assert differences(a, dict(code(0xC658C0, 0x2000), labels=[(0, 'routine main')]))
    assert differences(a, dict(code(0xC658C0, 0x2000), refs=a['refs'][:1]))   # an address without a name
    assert traced(a, code(0xC658C0, 0x2000, hooks=True)) == []
    assert traced(a, code(0xC658C0, 0x2000, hooks=True, jump='eb00'))
    assert traced(a, code(0xC658C0, 0x2000, hooks=True, name='variable b:integer'))
    # a pushed number that one side took for a pointer: the number decides; a pointer on both sides: what it points to
    n, s = 0x43300000, "string 'x'"
    for hooks, how in ((False, differences), (True, traced)):
        def d(p, q):
            return how(code(1 << 20, 0x1000, push=p[0], thing=p[1]), code(1 << 20, 0x1000, hooks=hooks, push=q[0],
                                                                          thing=q[1]))
        assert d((n, None), (n, None)) == d((n, None), (n, s)) == d((n, s), (n, None)) == d((n, s), (n + 64, s)) == []
        assert d((n, None), (n + 64, None)) and d((n, None), (n + 64, s)) and d((n, s), (n + 64, s + 'y'))
    print('selftest passed')


def main():
    a = sys.argv[1:]
    opts, args = {}, []
    while a:
        x = a.pop(0)
        if x == '--trace':
            opts['trace'] = True
        elif x.startswith('--'):
            opts[x[2:]] = a.pop(0)
        else:
            args.append(x)
    if args[:1] == ['dump']:
        dump(Path(EXES.get(args[1], args[1])), args[2], opts.get('steps', 'menu,game').split(','),
             float(opts.get('seconds', 60)), opts.get('trace', False))
    elif args[:1] == ['compare']:
        sys.exit(0 if compare(args[1], args[2], int(opts.get('show', 10))) else 1)
    elif args[:1] == ['abi']:
        sys.exit(0 if abi(args[1]) else 1)
    elif args[:1] == ['show']:
        show_code(args[1], args[2])
    elif args[:1] == ['selftest']:
        selftest()
    elif args[:1] == ['run']:
        out = FOLDER / 'out'
        out.mkdir(parents=True, exist_ok=True)
        for which in ('original', 'port'):
            dump(EXES[which], out / (which + '.gz'), opts.get('steps', 'menu,all').split(','),
                 float(opts.get('seconds', 60)), opts.get('trace', False) and which == 'port')
        ok = [compare(out / 'original.gz', out / 'port.gz', int(opts.get('show', 10)))] + \
            [abi(out / (which + '.gz')) for which in ('original', 'port')]
        sys.exit(0 if all(ok) else 1)
    else:
        print(__doc__)


if __name__ == '__main__':
    main()
