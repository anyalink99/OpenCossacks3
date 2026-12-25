"""Byte-level catalog of every unowned CODE byte of editor.exe (GOG, Delphi 7).

Unowned = CODE bytes not covered by recovery-editor/accepted.json functions[].ranges or data[].
Every unowned byte gets exactly one item of kind:
  function   entry..end, from Ghidra, VMT virtual slots, published/dynamic method tables, RTTI
             property accessors, interface tables, InitTable, call/jmp targets, address-taken
             references (relocations), Delphi prologue/flow heuristics
  vmt        Delphi 7 VMT parts (header+virtual slots, class name, field/method/dynamic/interface
             tables, interface vtables)
  typeinfo   RTTI records (with their PPTypeInfo cell)
  string     AnsiString (-1 refcount header), WideString, PChar literals
  resstring  TResStringRec descriptors
  const      float constants and other referenced constants (sets, typed constants)
  align      Delphi alignment fill (90 / 8B C0 / 8D 40 00) or zero fill
  unknown    everything else
Names: Class.Method from VMT/method tables (+ inherited slot names via the game IDR map and the
Linux FPC symbols), else <unit>.sub_<VA>.  Units: class typeinfo UnitName, Linux class unit, else
the InitTable unit segment (each Delphi unit ends with its finalization/initialization procs).

Inputs: editor.exe (or $COSSACKS_EDITOR_EXE), recovery-editor/accepted.json,
.local/ed2/{ghidra_snapshot,unit_layout,linux_symbols,transfer}.json, .local/ed2/cossacks_idr.map
Outputs: .local/ed2/catalog.json, .local/ed2/catalog.md
Usage: python tools/editor_catalog.py
"""
import array
import bisect
import collections
import hashlib
import json
import os
import re
import struct
import sys
import time
from pathlib import Path

from capstone import CS_ARCH_X86, CS_MODE_32, Cs

ROOT = Path(__file__).resolve().parents[1]
EXE = os.environ.get('COSSACKS_EDITOR_EXE', str(Path(__file__).resolve().parents[1] / '.local/ed2/editor.exe'))
SHA = '6501a96b41536dcdb3489ba977bac18c0113093dd3f38404f4a12622a82f2228'
LOCAL = ROOT / '.local/ed2'
BASE = 0x400000
CS = 0x401000
CSIZE = 6442292
CE = CS + CSIZE
DATA_LO, DATA_HI = 0xA26000, 0xA26000 + 0xB038
BSS_HI = 0xA32000 + 0x9995

TK = ['tkUnknown', 'tkInteger', 'tkChar', 'tkEnumeration', 'tkFloat', 'tkString', 'tkSet', 'tkClass',
      'tkMethod', 'tkWChar', 'tkLString', 'tkWString', 'tkVariant', 'tkArray', 'tkRecord', 'tkInterface',
      'tkInt64', 'tkDynArray']
TOBJECT_SLOTS = {-32: 'SafeCallException', -28: 'AfterConstruction', -24: 'BeforeDestruction',
                 -20: 'Dispatch', -16: 'DefaultHandler', -12: 'NewInstance', -8: 'FreeInstance',
                 -4: 'Destroy'}
IDENT = re.compile(rb'^[A-Za-z_][A-Za-z0-9_]*$')
TYPENAME = re.compile(rb'^[A-Za-z_.:0-9][A-Za-z0-9_.:]*$')
FILL = {1: (b'\x90',), 2: (b'\x8b\xc0',), 3: (b'\x8d\x40\x00',)}
BAD_MN = {'in', 'out', 'insb', 'insd', 'insw', 'outsb', 'outsd', 'outsw', 'hlt', 'int', 'into', 'int1',
          'les', 'lds', 'arpl', 'bound', 'aaa', 'aas', 'daa', 'das', 'aam', 'aad', 'salc', 'retf',
          'iretd', 'iret', 'sti', 'cli', 'ljmp', 'lcall', 'wait', 'sahf', 'lahf', 'cmc', 'icebp',
          'xlatb', 'pushal', 'popal', 'pushfd', 'into', 'enter', 'clc', 'stc', 'cld'}
# 'cld'/'pushfd'/'clc' occur in real code but never as the first instructions of a heuristic hit
BAD_FIRST = BAD_MN
BAD_ANY = BAD_MN - {'cld', 'pushfd', 'clc', 'stc', 'sahf', 'wait', 'enter', 'xlatb', 'cmc', 'lahf'}
HEX = re.compile(r'0x[0-9a-f]+')
MEMABS = re.compile(r'\b(xmmword|xword|tbyte|qword|dword|word|byte) ptr (?:[a-z]s:)?\[(0x[0-9a-f]+)\]')
JTAB = re.compile(r'dword ptr \[(?:[a-z]+\*4) \+ (0x[0-9a-f]+)\]')
WIDTH = {'byte': 1, 'word': 2, 'dword': 4, 'qword': 8, 'tbyte': 10, 'xword': 10, 'xmmword': 16}


class Img:
    def __init__(self, path):
        self.b = open(path, 'rb').read()
        if hashlib.sha256(self.b).hexdigest() != SHA:
            raise SystemExit(f'{path}: unexpected SHA-256')
        self.code = self.b[0x400:0x400 + CSIZE]
        self.arr = array.array('I')
        self.arr.frombytes(self.code[:CSIZE // 4 * 4])
        self.data = self.b[0x625200:0x625200 + 0xB038]

    def ok(self, va, n=1):
        return CS <= va and va + n <= CE

    def d(self, va):
        if CS <= va <= CE - 4:
            return struct.unpack_from('<I', self.code, va - CS)[0]
        if DATA_LO <= va <= DATA_HI - 4:
            return struct.unpack_from('<I', self.data, va - DATA_LO)[0]
        return None

    def w(self, va):
        return struct.unpack_from('<H', self.code, va - CS)[0] if CS <= va <= CE - 2 else None

    def by(self, va):
        return self.code[va - CS] if CS <= va < CE else None

    def raw(self, va, n):
        return self.code[va - CS:va - CS + n]

    def ss(self, va, pat=IDENT, allow_empty=False):
        """ShortString at va -> (text, next va) or None."""
        n = self.by(va)
        if n is None or (n == 0 and not allow_empty) or not self.ok(va, n + 1):
            return None
        s = self.raw(va + 1, n)
        if n and not pat.match(s):
            return None
        return s.decode('latin1'), va + 1 + n


def relocs(b):
    p = struct.unpack_from('<I', b, 0x3c)[0]
    rva, size = struct.unpack_from('<II', b, p + 24 + 96 + 5 * 8)
    o = 0x644000 - 0x644000  # .reloc raw offset == computed below
    nsec = struct.unpack_from('<H', b, p + 6)[0]
    so = struct.unpack_from('<H', b, p + 20)[0]
    for i in range(nsec):
        name, vs, va, rs, ro = struct.unpack_from('<8sIIII', b, p + 24 + so + i * 40)
        if va <= rva < va + vs:
            o = rva - va + ro
    out = []
    end = o + size
    while o < end:
        page, bs = struct.unpack_from('<II', b, o)
        if bs < 8:
            break
        for k in range((bs - 8) // 2):
            e = struct.unpack_from('<H', b, o + 8 + 2 * k)[0]
            if e >> 12 == 3:
                out.append(BASE + page + (e & 0xfff))
        o += bs
    return out


class Intervals:
    """Sorted, merged half-open intervals."""
    def __init__(self, iv):
        iv = sorted(iv)
        m = []
        for s, e in iv:
            if m and s <= m[-1][1]:
                m[-1][1] = max(m[-1][1], e)
            else:
                m.append([s, e])
        self.s = [a for a, _ in m]
        self.e = [b for _, b in m]

    def find(self, va):
        i = bisect.bisect_right(self.s, va) - 1
        return i if i >= 0 and va < self.e[i] else None


def load_idr():
    idr = {}
    for line in (LOCAL / 'cossacks_idr.map').read_text(encoding='latin1').splitlines():
        m = re.match(r'\s*0001:([0-9A-F]{8})\s+(\S+)', line)
        if m:
            va = 0x401000 + int(m.group(1), 16)
            idr[va] = re.sub(r'_[0-9A-F]{8}$', '', m.group(2))
    return idr


class Catalog:
    def __init__(self):
        t0 = time.time()
        self.t0 = t0
        self.img = Img(EXE)
        acc = json.loads((ROOT / 'recovery-editor/accepted.json').read_text(encoding='utf-8'))
        own = []
        self.owned_fn = {}            # entry va -> (end, game_va)
        self.owned_fn_ranges = []
        for f in acc['functions']:
            for s, e in f['ranges']:
                own.append((s, e))
                self.owned_fn_ranges.append((s, e, f['va']))
            self.owned_fn[f['va']] = (max(e for _, e in f['ranges']), f.get('game_va'))
        self.owned_data = [(d_['va'], d_['va'] + d_['size'], d_.get('game_va')) for d_ in acc['data']]
        own += [(s, e) for s, e, _ in self.owned_data]
        self.owned = Intervals(own)
        gaps, cur = [], CS
        for s, e in zip(self.owned.s, self.owned.e):
            if s >= CE:  # rows of the DATA section
                break
            if s > cur:
                gaps.append((cur, s))
            cur = max(cur, e)
        if cur < CE:
            gaps.append((cur, CE))
        self.gaps = Intervals(gaps)
        self.gap_list = gaps
        self.unowned = sum(e - s for s, e in gaps)
        self.idr = load_idr()
        self.idr_s = sorted(self.idr)
        self.relocs = relocs(self.img.b)
        self.reloc_set = set(self.relocs)
        self.cands = []               # data candidates: (start, end, kind, prio, info)
        self.entries = {}             # function entry -> info
        self.vmts = {}
        self.types = {}
        self.log(f'loaded: unowned {self.unowned} bytes in {len(gaps)} gaps, {len(self.relocs)} relocs')

    def log(self, msg):
        print(f'[{time.time() - self.t0:6.1f}s] {msg}', flush=True)

    def in_gap(self, va):
        return self.gaps.find(va) is not None

    def gap_of(self, va):
        i = self.gaps.find(va)
        return None if i is None else (self.gaps.s[i], self.gaps.e[i])

    def game_name(self, gva):
        if gva is None:
            return None
        return self.idr.get(gva)

    def game_unit(self, gva):
        if gva is None:
            return None
        i = bisect.bisect_right(self.idr_s, gva) - 1
        return self.idr[self.idr_s[i]].split('.')[0] if i >= 0 else None

    def add_data(self, s, e, kind, prio, **info):
        self.cands.append((s, e, kind, prio, info))

    def add_entry(self, va, ev, name=None, prio=9, cls=None, unit=None):
        if not self.img.ok(va) or not self.in_gap(va):
            return False
        e = self.entries.setdefault(va, dict(ev=set(), names=[], cls=None, unit=None))
        e['ev'].add(ev)
        if name:
            e['names'].append((prio, name))
        if cls and not e['cls']:
            e['cls'] = cls
        if unit and not e['unit']:
            e['unit'] = unit
        return True

    # ---------------------------------------------------------------- RTTI
    def parse_typeinfo(self, t):
        """Parse a TTypeInfo at t -> dict(kind, name, end, ...) or None."""
        img = self.img
        k = img.by(t)
        if k is None or k > 17:
            return None
        nm = img.ss(t + 1, TYPENAME, allow_empty=(k == 14))
        if not nm:
            return None
        name, q = nm
        r = dict(kind=TK[k], name=name)
        try:
            if k in (1, 2, 9):
                q += 9
            elif k == 3:
                lo, hi, bt = struct.unpack_from('<iiI', img.code, q + 1 - CS)
                q += 13
                if img.d(bt) == t and 0 <= hi - lo < 4096:
                    for _ in range(hi - lo + 1):
                        x = img.ss(q, TYPENAME)
                        if not x:
                            return None
                        q = x[1]
                    x = img.ss(q)                     # EnumUnitName
                    if x and x[0].lower() in self.unit_lc:
                        r['unit'] = self.unit_lc[x[0].lower()]
                        q = x[1]
            elif k == 4 or k == 5:
                q += 1
            elif k == 6:
                q += 5
            elif k == 7:
                ct, pi, pc = struct.unpack_from('<IIH', img.code, q - CS)
                x = img.ss(q + 10)
                if not x:
                    return None
                r['class_ptr'], r['parent_info'], r['unit'] = ct, pi, x[0]
                q = x[1]
                n = img.w(q)
                q += 2
                props = []
                for _ in range(n):
                    g, s_, st = struct.unpack_from('<III', img.code, q + 4 - CS)
                    x = img.ss(q + 26)
                    if not x:
                        return None
                    props.append((x[0], g, s_, st))
                    q = x[1]
                r['props'] = props
            elif k == 8:
                mk, pc = img.by(q), img.by(q + 1)
                q += 2
                for _ in range(pc):
                    x = img.ss(q + 1, TYPENAME, True)
                    y = x and img.ss(x[1], TYPENAME, True)
                    if not y:
                        return None
                    q = y[1]
                if mk in (1, 5, 7):
                    x = img.ss(q, TYPENAME, True)
                    if not x:
                        return None
                    q = x[1] + 4                      # ResultType name + ResultTypeRef
                q += 1 + 4 * pc                       # CallConv + ParamTypeRefs
            elif k in (10, 11, 12):
                pass
            elif k == 13:
                q += 12
            elif k == 14:
                n = struct.unpack_from('<I', img.code, q + 4 - CS)[0]
                if n > 4096:
                    return None
                q += 8 + 8 * n
            elif k == 15:
                x = img.ss(q + 21)
                if not x:
                    return None
                r['unit'] = x[0]
                q = x[1]
                cnt, rc = img.w(q), img.w(q + 2)
                q += 4
                if rc != 0xFFFF:
                    r['open'] = True          # method RTTI follows: extent from next boundary
            elif k == 16:
                q += 16
            elif k == 17:
                x = img.ss(q + 16)
                if not x:
                    return None
                r['unit'] = x[0]
                q = x[1]
        except struct.error:
            return None
        if q > CE:
            return None
        r['end'] = q
        return r

    def scan_rtti(self):
        img = self.img
        arr = img.arr
        # typeinfo with a PPTypeInfo cell
        for i in range(len(arr) - 1):
            if arr[i] == CS + 4 * i + 4:
                t = CS + 4 * i + 4
                r = self.parse_typeinfo(t)
                if r:
                    r['cell'] = t - 4
                    self.types[t] = r
        # VMTs
        for i in range(len(arr) - 19):
            if arr[i] != CS + 4 * i + 76:
                continue
            x = CS + 4 * i + 76
            h = arr[i:i + 19]
            intf, auto, init, ti, ft, mt, dt, cn, isz, par = h[1:11]
            nm = img.ss(cn) if img.ok(cn) else None
            if not nm or isz > 0x1000000:
                continue
            self.vmts[x] = dict(x=x, name=nm[0], cn=cn, cn_end=nm[1], intf=intf, auto=auto, init=init,
                                ti=ti, ft=ft, mt=mt, dt=dt, isize=isz, parent_cell=par,
                                parent=img.d(par) if par else None, header=h)
        for x, v in self.vmts.items():
            subs = [p for p in (v['intf'], v['auto'], v['init'], v['ft'], v['mt'], v['dt'], v['cn'])
                    if p and p >= x]
            end = min(subs) if subs else v['cn']
            slots = []
            q = x
            while q < end and q + 4 <= CE:
                a = img.d(q)
                if not (CS <= a < CE) or (q != x and q in self.vmts):
                    break
                slots.append(a)
                q += 4
            v['slots'] = slots
            v['vend'] = q
            ti = v['ti']
            if ti and ti not in self.types:
                r = self.parse_typeinfo(ti)
                if r:
                    self.types[ti] = r
            tr = self.types.get(ti)
            v['unit'] = tr.get('unit') if tr else None
        self.log(f'rtti: {len(self.types)} typeinfo with cell/VMT, {len(self.vmts)} VMTs')

    def class_unit(self, x):
        v = self.vmts.get(x)
        if not v:
            return None, None
        if v['unit']:
            return v['unit'], 'typeinfo-unitname'
        lu = self.lx_class_unit.get(v['name'].upper())
        if lu:
            return lu, 'linux-class-unit'
        return None, None

    def emit_vmts(self):
        img = self.img
        for x, v in self.vmts.items():
            cls = v['name']
            unit, _ = self.class_unit(x)
            par = self.vmts.get(v['parent'])
            info = dict(cls=cls, unit=unit, parent=par['name'] if par else None,
                        parent_ptr=v['parent'], instance_size=v['isize'], method_table=v['mt'] or None,
                        field_table=v['ft'] or None, dynamic_table=v['dt'] or None,
                        interface_table=v['intf'] or None, init_table=v['init'] or None,
                        typeinfo=v['ti'] or None, slots=len(v['slots']))
            self.add_data(x - 76, v['vend'], 'vmt', 7, part='header+virtuals', **info)
            self.add_data(v['cn'], v['cn_end'], 'vmt', 7, part='classname', cls=cls, unit=unit)
            pv = self.vmts.get(v['parent'])
            for k, a in enumerate(v['slots']):
                own_slot = not pv or k >= len(pv['slots']) or pv['slots'][k] != a
                self.add_entry(a, 'vmt-slot', cls=cls if own_slot else None)
            for off_, sname in TOBJECT_SLOTS.items():
                a = v['header'][19 + off_ // 4]
                if pv and pv['header'][19 + off_ // 4] == a:
                    self.add_entry(a, 'vmt-tobject-slot')
                else:
                    self.add_entry(a, 'vmt-tobject-slot', f'{cls}.{sname}', 3, cls, unit)
            if v['mt']:
                q = v['mt']
                n = img.w(q)
                q += 2
                for _ in range(n or 0):
                    sz, a = img.w(q), img.d(q + 2)
                    nm = img.ss(q + 6)
                    if not sz or not nm:
                        break
                    self.add_entry(a, 'published-method', f'{cls}.{nm[0]}', 1, cls, unit)
                    q += sz
                self.add_data(v['mt'], q, 'vmt', 7, part='method_table', cls=cls, unit=unit)
            if v['dt']:
                q = v['dt']
                n = img.w(q) or 0
                for j in range(n):
                    idx = img.w(q + 2 + 2 * j)
                    a = img.d(q + 2 + 2 * n + 4 * j)
                    self.add_entry(a, 'dynamic-method', f'{cls}.dynamic_{idx:#x}', 6, cls, unit)
                    if a is not None:
                        self.dyn_names.setdefault(a, []).append((cls, idx))
                self.add_data(q, q + 2 + 6 * n, 'vmt', 7, part='dynamic_table', cls=cls, unit=unit)
            if v['ft']:
                q = v['ft']
                n = img.w(q) or 0
                ctab = img.d(q + 2)
                q += 6
                for _ in range(n):
                    nm = img.ss(q + 6)
                    if not nm:
                        break
                    q = nm[1]
                self.add_data(v['ft'], q, 'vmt', 7, part='field_table', cls=cls, unit=unit)
                if ctab and img.ok(ctab):
                    cn_ = img.w(ctab) or 0
                    if cn_ < 1024:
                        self.add_data(ctab, ctab + 2 + 4 * cn_, 'vmt', 7, part='field_class_table', cls=cls,
                                      unit=unit)
            if v['intf']:
                q = v['intf']
                n = img.d(q) or 0
                if n < 256:
                    for j in range(n):
                        e = q + 4 + 28 * j
                        vt, io, getter = img.d(e + 16), img.d(e + 20), img.d(e + 24)
                        if vt and img.ok(vt):
                            r = vt
                            while img.ok(r, 4) and CS <= (img.d(r) or 0) < CE and r not in self.types \
                                    and (r == vt or r not in self.vmts) and r - vt < 4096:
                                self.add_entry(img.d(r), 'interface-thunk', None, 9, cls, unit)
                                r += 4
                            self.add_data(vt, r, 'vmt', 7, part='interface_vtable', cls=cls, unit=unit)
                        if getter and CS <= getter < CE:
                            self.add_entry(getter, 'interface-getter', None, 9, cls, unit)
                    self.add_data(q, q + 4 + 28 * n, 'vmt', 7, part='interface_table', cls=cls, unit=unit)
            if v['init'] and v['init'] not in self.types:
                r = self.parse_typeinfo(v['init'])
                if r:
                    self.types[v['init']] = r
        for t, r in self.types.items():
            s = r.get('cell', t)
            info = dict(name=r['name'], tk=r['kind'], unit=r.get('unit'))
            if r.get('open'):
                info['open'] = True
            self.add_data(s, r['end'], 'typeinfo', 8, **info)
            for pn, g, st, sto in r.get('props', ()):
                cls = None
                v = self.vmts.get(r.get('class_ptr'))
                if v:
                    cls = v['name']
                for a, what in ((g, 'Get'), (st, 'Set'), (sto, 'Stored')):
                    if a and (a >> 24) not in (0xFF, 0xFE) and CS <= a < CE:
                        nm = None
                        if cls and (cls.upper(), (what + pn).upper()) in self.lx_methods:
                            nm = f'{cls}.{self.lx_methods[(cls.upper(), (what + pn).upper())]}'
                        self.add_entry(a, f'rtti-prop-{what.lower()}', nm, 4, cls, r.get('unit'))

    # ---------------------------------------------------------------- symbols
    def load_symbols(self):
        ul = json.loads((LOCAL / 'unit_layout.json').read_text(encoding='utf-8'))
        self.pkg = ul['editor_packageinfo']
        self.editor_only = set(ul['stats']['editor_only'])
        self.unit_lc = {u.lower(): u for u in self.pkg}
        lx = json.loads((LOCAL / 'linux_symbols.json').read_text(encoding='utf-8'))
        self.lx_methods = {}
        cu = collections.defaultdict(set)
        for s in lx['symbols']:
            if s.get('kind') == 'method' and s.get('cls') and s.get('name'):
                c = s['cls'].upper()
                self.lx_methods.setdefault((c, s['name'].upper()), s['name'])
                cu[c].add(s['unit'])
        self.lx_class_unit = {}
        for c, us in cu.items():
            if len(us) == 1:
                u = next(iter(us))
                self.lx_class_unit[c] = self.unit_lc.get(u.lower(), u)
        self.dyn_names = {}
        tr = json.loads((LOCAL / 'transfer.json').read_text(encoding='utf-8'))
        self.transfer = {}
        for gk, m in tr['map'].items():
            ev = m.get('editor_va')
            if ev is not None and self.in_gap(ev):
                self.transfer[ev] = (int(gk, 16), m.get('size'), m.get('how'))
        self.log(f'symbols: {len(self.lx_methods)} linux methods, {len(self.transfer)} unproved transfer placements')

    # ---------------------------------------------------------------- strings etc.
    def scan_strings(self):
        img = self.img
        n = 0
        for gs, ge in self.gap_list:
            q = (gs + 3) & ~3
            while q + 9 <= ge:
                if img.d(q) == 0xFFFFFFFF:
                    L = img.d(q + 4)
                    if 0 < L < 0x100000 and q + 9 + L <= ge and img.by(q + 8 + L) == 0:
                        self.add_data(q, q + 9 + L, 'string', 6, sub='AnsiString', text=self.text(q + 8, L))
                        n += 1
                        q = (q + 9 + L + 3) & ~3
                        continue
                q += 4
        self.log(f'strings: {n} AnsiString literals by header scan')

    def text(self, va, n):
        return self.img.raw(va, min(n, 60)).decode('latin1')

    def classify_ref(self, t, width=None, mnem=None, src=None):
        """Classify a referenced unowned target t. Returns True if a data item was added."""
        img = self.img
        g = self.gap_of(t)
        if not g:
            return False
        gs, ge = g
        if t in self.types or t in self.vmts or t in self.entries:
            return True
        if mnem and mnem.startswith('f') and width in (4, 8, 10):
            self.add_data(t, min(t + width, ge), 'const', 5, sub={4: 'Single', 8: 'Double', 10: 'Extended'}[width],
                          ref=src)
            return True
        if img.d(t - 8) == 0xFFFFFFFF and t - 8 >= gs:
            L = img.d(t - 4)
            if L is not None and t + L < ge and img.by(t + L) == 0:
                self.add_data(t - 8, t + L + 1, 'string', 6, sub='AnsiString', text=self.text(t, L))
                return True
        L = img.d(t - 4)
        if L and L % 2 == 0 and L < 0x10000 and t - 4 >= gs and t + L + 2 <= ge and img.w(t + L) == 0:
            s = img.raw(t, L)
            if all(s[i + 1] == 0 and 9 <= s[i] < 127 for i in range(0, L, 2)):
                self.add_data(t - 4, t + L + 2, 'string', 6, sub='WideString', text=s.decode('utf-16le')[:60])
                return True
        r = self.parse_typeinfo(t)
        if r and r['end'] <= ge and (r['kind'] in ('tkRecord', 'tkDynArray', 'tkArray') or len(r['name']) > 1):
            self.types[t] = r
            self.add_data(t, r['end'], 'typeinfo', 8, name=r['name'], tk=r['kind'], unit=r.get('unit'))
            return True
        if width is not None and width in WIDTH.values() and not (mnem or '').startswith(('call', 'jmp')):
            self.add_data(t, min(t + width, ge), 'const', 4, sub=f'data{width}', ref=src)
            return True
        # PChar
        q = t
        while q < ge and q - t < 4096 and (32 <= img.by(q) < 127 or img.by(q) in (9, 10, 13)):
            q += 1
        if q < ge and img.by(q) == 0 and q - t >= 2:
            self.add_data(t, q + 1, 'string', 5, sub='PChar', text=self.text(t, q - t))
            return True
        return False

    def scan_resstrings(self):
        img = self.img
        cnt = collections.Counter()
        for gs, ge in self.gap_list:
            for q in range((gs + 3) & ~3, ge - 7, 4):
                m, i = img.d(q), img.d(q + 4)
                if DATA_LO <= m < BSS_HI and i < 0x10000:
                    cnt[m] += 1
        if not cnt:
            return
        mod, c = cnt.most_common(1)[0]
        self.resmod = mod
        n = 0
        for gs, ge in self.gap_list:
            q = (gs + 3) & ~3
            while q + 8 <= ge:
                if img.d(q) == mod and img.d(q + 4) < 0x10000:
                    self.add_data(q, q + 8, 'resstring', 6, sub='TResStringRec', ident=img.d(q + 4))
                    n += 1
                    q += 8
                else:
                    q += 4
        self.log(f'resstrings: module var {mod:#x}, {n} TResStringRec')

    # ---------------------------------------------------------------- code
    def decode(self, entry, lo, hi):
        """Recursive descent from entry inside [lo, hi). Returns dict."""
        img = self.img
        md = self.md
        seen = {}
        work = [entry]
        calls, jmps, refs, mems, imms = set(), set(), [], [], []
        bad = None
        ends_clean = False
        tables = []
        while work:
            a = work.pop()
            if a in seen or not (lo <= a < hi):
                continue
            o = a - CS
            win = min(hi - a, 4096)
            last = a
            for (addr, size, mn, op) in md.disasm_lite(img.code[o:o + win], a):
                if addr in seen and addr != a:
                    break
                seen[addr] = size
                last = addr + size
                if mn in BAD_ANY:
                    bad = bad or addr
                nxt = addr + size
                if mn == 'call' or mn.startswith('j') or mn.startswith('loop') or mn == 'jecxz':
                    m = HEX.fullmatch(op)
                    if m:
                        tgt = int(op, 16)
                        if mn == 'call':
                            calls.add(tgt)
                        elif lo <= tgt < hi:
                            work.append(tgt)
                        else:
                            jmps.add(tgt)
                        if mn == 'jmp':
                            ends_clean = True
                            break
                        continue
                    if mn == 'jmp':
                        jt = JTAB.search(op)
                        if jt:
                            tb = int(jt.group(1), 16)
                            tables.append(tb)
                            r = tb
                            while lo <= r < hi and r + 4 <= hi:
                                v = img.d(r)
                                if v is None or not (lo <= v < hi):
                                    break
                                work.append(v)
                                seen[r] = 4      # mark table bytes as part of the function
                                r += 4
                        else:
                            mm = MEMABS.search(op)
                            if mm:
                                mems.append((int(mm.group(2), 16), 4, mn, addr))
                        ends_clean = True
                        break
                    mm = MEMABS.search(op)
                    if mm:
                        mems.append((int(mm.group(2), 16), WIDTH[mm.group(1)], mn, addr))
                    continue
                if mn in ('ret', 'retn'):
                    ends_clean = True
                    break
                mm = MEMABS.search(op)
                if mm:
                    mems.append((int(mm.group(2), 16), WIDTH[mm.group(1)], mn, addr))
                elif '0x' in op:
                    for h in HEX.findall(op):
                        v = int(h, 16)
                        if CS <= v < CE:
                            imms.append((v, mn, addr))
                            if mn == 'push' and lo <= v < hi and v > entry:
                                work.append(v)       # SEH handler label
                if mn in ('int3', 'ud2', 'hlt'):
                    break
            else:
                # window exhausted (continue) or invalid bytes (stop)
                if win == 4096 and last > a + 4096 - 16 and last < hi:
                    work.append(last)
        if not seen:
            return None
        end = max(k + v for k, v in seen.items())
        return dict(end=end, calls=calls, jmps=jmps, mems=mems, imms=imms, bad=bad, n=len(seen),
                    clean=ends_clean, tables=tables)

    def code_refs(self, r, src):
        for tgt in r['calls']:
            if self.in_gap(tgt):
                self.add_entry(tgt, 'call-target-owned')
        for tgt in r['jmps']:
            if self.in_gap(tgt):
                self.jmp_targets[tgt] = src
        for t, w, mn, at in r['mems']:
            if self.in_gap(t):
                self.memrefs.append((t, w, mn, at))
        for t, mn, at in r['imms']:
            if self.in_gap(t):
                self.immrefs.append((t, mn, at))

    def scan_owned_code(self):
        self.md = Cs(CS_ARCH_X86, CS_MODE_32)
        self.jmp_targets = {}
        self.memrefs, self.immrefs = [], []
        n = 0
        rng = collections.defaultdict(list)
        for s, e, f in self.owned_fn_ranges:
            rng[f].append((s, e))
        for f, rs in rng.items():
            for s, e in rs:
                r = self.decode(f if s <= f < e else s, s, e)
                if r:
                    n += r['n']
                    self.code_refs(r, f)
        self.log(f'owned code: {n} instructions decoded, {len(self.entries)} entries so far')

    def data_pointer_refs(self):
        """Relocated pointers in owned data / DATA section / unowned gaps pointing into gaps."""
        img = self.img
        self.dataptr = collections.defaultdict(list)
        fn = Intervals([(s, e) for s, e, _ in self.owned_fn_ranges])
        for loc in self.relocs:
            v = img.d(loc)
            if v is None or not self.in_gap(v):
                continue
            if CS <= loc < CE and fn.find(loc) is not None:
                continue          # operand inside an owned function: handled by decoding
            self.dataptr[v].append(loc)
        self.log(f'data pointers into gaps: {len(self.dataptr)} targets')

    def init_table(self):
        img = self.img
        n, tab = img.d(0xA246A0), img.d(0xA246A4)
        self.add_data(0xA246A0, tab + 8 * n, 'table', 8, sub='InitTable')
        self.inits = []
        for i in range(n):
            ini, fin = img.d(tab + 8 * i), img.d(tab + 8 * i + 4)
            self.inits.append((ini, fin))
            if ini:
                self.add_entry(ini, 'init-table-initialization', None, 9)
            if fin:
                self.add_entry(fin, 'init-table-finalization', None, 9)
        self.add_entry(0xA259B8, 'pe-entry-point', 'editor.main', 2, None, 'editor')
        self.log(f'InitTable: {n} units')

    # ---------------------------------------------------------------- layout
    def place(self):
        """Resolve data candidates into non-overlapping items inside gaps (higher prio wins)."""
        self.items = {}          # start -> item
        occ_s, occ_e = [], []    # sorted occupied starts/ends
        strong = {'vmt-slot', 'published-method', 'init-table-initialization', 'init-table-finalization',
                  'dynamic-method', 'pe-entry-point', 'rtti-prop-get', 'rtti-prop-set', 'call-target-owned'}
        prot = sorted(va for va, e in self.entries.items() if e['ev'] & strong)
        for s, e, kind, prio, info in sorted(self.cands, key=lambda c: (-c[3], c[0], -(c[1] - c[0]))):
            g = self.gap_of(s)
            if not g or e <= s:
                continue
            e = min(e, g[1])
            i = bisect.bisect_right(occ_s, s) - 1
            if i >= 0 and occ_e[i] > s:
                continue
            j = bisect.bisect_left(occ_s, s)
            if j < len(occ_s) and occ_s[j] < e:
                e = occ_s[j]
            if kind not in ('vmt', 'typeinfo'):
                p = bisect.bisect_left(prot, s)
                if p < len(prot) and prot[p] < e:
                    e = prot[p]
            if e <= s:
                continue
            occ_s.insert(j, s)
            occ_e.insert(j, e)
            self.items[s] = dict(va=s, size=e - s, kind=kind, info=info)
        self.occ_s, self.occ_e = occ_s, occ_e

    def bound_after(self, va, starts):
        """First item/entry start > va, else end of gap."""
        g = self.gap_of(va)
        j = bisect.bisect_right(starts, va)
        b = starts[j] if j < len(starts) else CE
        return min(b, g[1]) if g else va

    def functions(self):
        """Iterate function discovery until stable; compute extents."""
        rounds = 0
        while True:
            rounds += 1
            # drop entries that fall inside placed data items (except the item start)
            for va in list(self.entries):
                i = bisect.bisect_right(self.occ_s, va) - 1
                if i >= 0 and self.occ_s[i] <= va < self.occ_e[i]:
                    self.rejected_entries[va] = self.entries.pop(va)
            starts = sorted(set(self.occ_s) | set(self.entries))
            before = len(self.entries)
            self.ext = {}
            self.jmp_targets_u = {}
            refs = []
            for va in sorted(self.entries):
                hi = self.bound_after(va, starts)
                r = self.decode(va, va, hi)
                if not r:
                    continue
                self.ext[va] = r
                for tgt in r['calls']:
                    if self.in_gap(tgt) and tgt not in self.entries:
                        i = bisect.bisect_right(self.occ_s, tgt) - 1
                        if not (i >= 0 and self.occ_s[i] <= tgt < self.occ_e[i]):
                            self.add_entry(tgt, 'call-target')
                refs.append((va, r))
            self.log(f'functions round {rounds}: {before} -> {len(self.entries)} entries')
            if len(self.entries) == before or rounds > 12:
                break
        self.unowned_code_refs = refs

    def classify_refs(self):
        n = 0
        for t, w, mn, at in self.memrefs:
            n += self.classify_ref(t, w, mn, at)
        for _, r in self.unowned_code_refs:
            for t, w, mn, at in r['mems']:
                if self.in_gap(t):
                    n += self.classify_ref(t, w, mn, at)
        self.log(f'memory-operand refs classified: {n}')

    def imm_candidates(self):
        """Immediate / data-pointer references: data if recognizable, else address-taken code."""
        tg = collections.defaultdict(list)
        for t, mn, at in self.immrefs:
            tg[t].append(('imm', at))
        for _, r in self.unowned_code_refs:
            for t, mn, at in r['imms']:
                if self.in_gap(t):
                    tg[t].append(('imm', at))
        for t, locs in self.dataptr.items():
            for loc in locs:
                tg[t].append(('ptr', loc))
        self.addr_taken = tg
        nd = nc = ni = 0
        fs = sorted((va, r['end']) for va, r in self.ext.items())
        fstarts = [a for a, _ in fs]
        for t in sorted(tg):
            if t in self.entries:
                self.entries[t]['ev'].add('address-taken')
                continue
            k = bisect.bisect_right(fstarts, t) - 1
            if k >= 0 and fs[k][0] < t < fs[k][1]:
                ni += 1           # label inside a known function (SEH handler, case target)
                continue
            i = bisect.bisect_right(self.occ_s, t) - 1
            if i >= 0 and self.occ_s[i] <= t < self.occ_e[i]:
                continue
            if self.classify_ref(t, src=tg[t][0][1]):
                nd += 1
                continue
            g = self.gap_of(t)
            r = self.decode(t, t, g[1]) if t % 4 == 0 and self.img.raw(t, 2) != b'\0\0' \
                and self.first_ok(t) else None
            if r and r['clean'] and not r['bad']:
                self.add_entry(t, 'address-taken')
                k = bisect.bisect_left(fstarts, t)
                fstarts.insert(k, t)
                fs.insert(k, (t, r['end']))
                nc += 1
        self.log(f'imm/pointer refs: {nd} data items, {nc} address-taken functions, {ni} internal labels')

    def plausible_fn(self, t, hi):
        r = self.decode(t, t, hi)
        return bool(r and r['clean'] and not r['bad'] and r['n'] >= 1)

    # ---------------------------------------------------------------- holes
    def fill_holes(self):
        """Place functions; then classify leftover bytes (jmp targets, heuristics, fill, unknown)."""
        out = []
        fn_items = []
        for va, r in self.ext.items():
            fn_items.append((va, r['end']))
        # place functions after data, clipped
        weak = {'address-taken', 'call-target', 'jmp-target', 'flow-heuristic'}
        for va, end in sorted(fn_items):
            e_ = self.entries.get(va)
            if e_ and not self.ext[va]['clean'] and e_['ev'] <= weak:
                continue
            g = self.gap_of(va)
            end = min(end, g[1])
            j = bisect.bisect_right(self.occ_s, va)
            if j < len(self.occ_s) and self.occ_s[j] < end:
                end = self.occ_s[j]
            i = j - 1
            if i >= 0 and self.occ_e[i] > va:
                continue
            if end <= va:
                continue
            self.occ_s.insert(j, va)
            self.occ_e.insert(j, end)
            self.items[va] = dict(va=va, size=end - va, kind='function', info={})
        # holes
        changed = True
        passes = 0
        while changed and passes < 6:
            passes += 1
            changed = False
            holes = self.holes()
            special = sorted(self.jmp_targets_all | set(self.entries))
            for s, e in holes:
                q = s
                while q < e:
                    # skip fill to alignment
                    k = self.fill_len(q, e)
                    if k:
                        q += k
                        continue
                    cand = None
                    known = q in self.entries
                    if known or q in self.jmp_targets_all or q % 4 == 0:
                        r = self.decode(q, q, e)
                        if r and (known or (r['clean'] and not r['bad'] and self.first_ok(q))):
                            ev = 'call-target' if known else 'jmp-target' if q in self.jmp_targets_all \
                                else 'flow-heuristic'
                            if ev != 'flow-heuristic' or self.prologue(q):
                                cand = (r, ev)
                    if cand:
                        r, ev = cand
                        self.add_entry(q, ev)
                        self.ext[q] = r
                        end = min(r['end'], e)
                        self.insert_item(q, end, 'function')
                        for tgt in r['calls']:
                            if self.in_gap(tgt) and tgt not in self.entries:
                                self.add_entry(tgt, 'call-target')
                                self.late_calls.add(tgt)
                                bisect.insort(special, tgt)
                        q = end
                        changed = True
                        continue
                    nq = (q + 4) & ~3
                    p = bisect.bisect_right(special, q)
                    if p < len(special) and special[p] < nq:
                        nq = special[p]
                    q = nq
        # late call targets landing inside holes were handled in following passes via jmp_targets_all

    def insert_item(self, s, e, kind, info=None):
        j = bisect.bisect_right(self.occ_s, s)
        self.occ_s.insert(j, s)
        self.occ_e.insert(j, e)
        self.items[s] = dict(va=s, size=e - s, kind=kind, info=info or {})

    def holes(self):
        out = []
        k = 0
        for gs, ge in self.gap_list:
            q = gs
            j = bisect.bisect_left(self.occ_s, gs)
            while j < len(self.occ_s) and self.occ_s[j] < ge:
                if self.occ_s[j] > q:
                    out.append((q, self.occ_s[j]))
                q = max(q, self.occ_e[j])
                j += 1
            if q < ge:
                out.append((q, ge))
        return out

    def fill_len(self, q, e):
        """Length of Delphi alignment fill at q (up to the next 4-aligned address), else 0."""
        img = self.img
        n = (-q) & 3
        if n == 0 or q + n > e:
            return 0
        s = img.raw(q, n)
        if s in FILL[n] or s == b'\0' * n:
            return n
        return 0

    def first_ok(self, q):
        for (addr, size, mn, op) in self.md.disasm_lite(self.img.raw(q, 16), q):
            return mn not in BAD_FIRST
        return False

    def prologue(self, q):
        s = self.img.raw(q, 3)
        return (s[:1] in (b'\x55', b'\x53', b'\x56', b'\x57', b'\x51', b'\x52', b'\x50', b'\xc3', b'\xb8',
                          b'\xa1', b'\xe9', b'\xb0', b'\xb2', b'\x8b', b'\x33', b'\x83', b'\x81', b'\x89',
                          b'\x85', b'\x84', b'\x80', b'\x3b', b'\x6a', b'\x68', b'\xd9', b'\xdd', b'\xdb',
                          b'\x0f', b'\xc2', b'\xe8')
                or s[:2] == b'\xff\x25')

    # ---------------------------------------------------------------- units & names
    def unit_segments(self):
        """Unit segments from the InitTable: each unit ends with its finalization/initialization."""
        ends = []
        for idx, (ini, fin) in enumerate(self.inits):
            e = 0
            for a in (ini, fin):
                if not a:
                    continue
                if a in self.owned_fn:
                    e = max(e, self.owned_fn[a][0])
                elif a in self.items:
                    e = max(e, a + self.items[a]['size'])
                else:
                    e = max(e, a + 1)
            if e:
                ends.append((e, idx))
        ends.sort()
        self.seg_ends = [e for e, _ in ends]
        self.seg_idx = [i for _, i in ends]
        # anchors: (va, end, unit, weight, source)
        idr_anchors = []
        for s_, e_, f in self.owned_fn_ranges:
            u = self.game_unit(self.owned_fn[f][1])
            if u:
                idr_anchors.append((s_, e_, u))
        for s_, e_, g in self.owned_data:
            u = self.game_unit(g)
            if u:
                idr_anchors.append((s_, e_, u))
        named = []
        for x, v in self.vmts.items():
            if v['unit']:
                named.append((x - 76, v['vend'], v['unit'], 100000, 'class-typeinfo'))
            elif v['name'].upper() in self.lx_class_unit:
                named.append((x - 76, v['vend'], self.lx_class_unit[v['name'].upper()], 20000, 'linux-class'))
        for t, r in self.types.items():
            if r.get('unit') and r['kind'] in ('tkInterface', 'tkDynArray', 'tkEnumeration', 'tkClass'):
                named.append((t, r['end'], r['unit'], 20000, 'typeinfo'))
        for it in self.items.values():      # Assert/exception file names in string literals
            if it['kind'] == 'string':
                m = re.search(r'([A-Za-z_][A-Za-z0-9_]*)\.pas', it['info'].get('text') or '', re.I)
                if m and m.group(1).lower() in self.unit_lc:
                    named.append((it['va'], it['va'] + it['size'], m.group(1), 5000, 'pas-filename'))
        canon = lambda u: self.unit_lc.get(u.lower(), u)  # noqa: E731
        idr_named = {canon(u) for _, _, u in idr_anchors if not u.startswith('_Unit')}
        # IDR could not name some game units (_UnitNNN): name them from RTTI found in the same segment
        anon_bytes = collections.defaultdict(collections.Counter)
        seg_named = collections.defaultdict(collections.Counter)
        for s_, e_, u in idr_anchors:
            if u.startswith('_Unit'):
                anon_bytes[u][self.seg_of(s_)] += e_ - s_
        for s_, e_, u, w, src in named:
            if canon(u) not in idr_named:
                seg_named[self.seg_of(s_)][canon(u)] += w
        self.anon_map = {}
        for a_, segs in anon_bytes.items():
            k = segs.most_common(1)[0][0]
            if seg_named[k]:
                self.anon_map[a_] = seg_named[k].most_common(1)[0][0]
        votes = collections.defaultdict(collections.Counter)
        anchors = []
        for s_, e_, u in idr_anchors:
            u = canon(self.anon_map.get(u, u))
            w = (e_ - s_) if not u.startswith('_Unit') else (e_ - s_) / 100
            votes[self.seg_of(s_)][u] += w
            anchors.append((s_, e_, u))
        for s_, e_, u, w, src in named:
            votes[self.seg_of(s_)][canon(u)] += w
            anchors.append((s_, e_, canon(u)))
        anchors.sort()
        self.anc_s = [a_[0] for a_ in anchors]
        self.anc = anchors
        self.anc_e_max = []
        m_ = 0
        for a_ in anchors:
            m_ = max(m_, a_[1])
            self.anc_e_max.append(m_)
        self.seg_name = {}
        self.seg_conflict = 0
        for k, c in votes.items():
            (u, w), = c.most_common(1)
            self.seg_name[k] = u
            if len(c) > 1:
                self.seg_conflict += 1
        self.log(f'unit segments: {len(self.seg_ends)} ({len(self.seg_name)} named, {self.seg_conflict} with mixed '
                 f'votes); {len(self.anon_map)} IDR _UnitNNN named from RTTI')

    def unit_check(self):
        """Cross-check: unit predicted for owned functions (excluding their own anchor) vs the game IDR unit."""
        agree = dis = 0
        for s_, e_, f in self.owned_fn_ranges:
            u = self.game_unit(self.owned_fn[f][1])
            if not u or u.startswith('_Unit') and u not in self.anon_map:
                continue
            u = self.unit_lc.get(self.anon_map.get(u, u).lower(), self.anon_map.get(u, u))
            k = self.seg_of(s_)
            if (self.seg_name.get(k) or '').lower() == u.lower():
                agree += e_ - s_
            else:
                dis += e_ - s_
        return dict(owned_function_bytes_segment_agrees=agree, disagrees=dis)

    def seg_of(self, va):
        return bisect.bisect_left(self.seg_ends, va + 1)

    def seg_unit(self, va, end=None):
        """Unit of [va, end): neighbouring anchors inside the same InitTable segment, else segment name."""
        end = end or va + 1
        k = self.seg_of(va)
        i = bisect.bisect_right(self.anc_s, va) - 1
        prev = self.anc[i][2] if i >= 0 and self.seg_of(self.anc[i][0]) == k else None
        j = bisect.bisect_left(self.anc_s, end)
        nxt = self.anc[j][2] if j < len(self.anc) and self.seg_of(self.anc[j][0]) == k else None
        segu = self.seg_name.get(k)
        if prev and prev == nxt:
            return prev, 'neighbours', None
        if prev or nxt:
            cands = [u for u in (prev, nxt) if u]
            best = segu if segu in cands else (prev or nxt)
            alt = [u for u in cands if u != best]
            return best, 'neighbour-' + ('segment' if segu in cands else 'prev' if best == prev else 'next'), \
                (alt[0] if alt else None)
        if segu:
            return segu, 'init-table-segment', None
        idx = self.seg_idx[k] if k < len(self.seg_idx) else None
        return (f'unit#{idx}' if idx is not None else 'unit#end'), 'init-table-segment-unnamed', None

    def slot_names(self):
        """Name virtual slots: the method name of the slot in the closest named ancestor."""
        self.slot_name = {}

        def fname(a):
            if a in self.owned_fn:
                n = self.game_name(self.owned_fn[a][1])
                if n and n.count('.') >= 2:
                    return n.split('.')[-1]
            e = self.entries.get(a)
            if e:
                for p, n in sorted(e['names']):
                    if p <= 3 and '.' in n:
                        return n.split('.')[-1]
            return None
        cache = {}
        for x, v in self.vmts.items():
            chain = []
            c = x
            while c in self.vmts and c not in chain and len(chain) < 64:
                chain.append(c)
                c = self.vmts[c]['parent']
            for k, a in enumerate(v['slots']):
                nm = None
                for anc in reversed(chain):       # from the root: introducing class names the slot
                    sl = self.vmts[anc]['slots']
                    if k < len(sl):
                        key = (anc, k)
                        if key not in cache:
                            cache[key] = fname(sl[k])
                        if cache[key] and not cache[key].startswith('sub_'):
                            nm = cache[key]
                            break
                pv = self.vmts.get(v['parent'])
                own_slot = not pv or k >= len(pv['slots']) or pv['slots'][k] != a
                if nm and own_slot and self.in_gap(a):
                    self.slot_name.setdefault(a, []).append((v['name'], nm, k))

    def name_functions(self):
        # message index -> handler method name, learned from owned (IDR-named) dynamic methods
        learned = collections.defaultdict(collections.Counter)
        for a, lst in self.dyn_names.items():
            if a in self.owned_fn:
                n = self.game_name(self.owned_fn[a][1])
                if n and n.count('.') >= 2 and 'sub_' not in n:
                    for cls, idx in lst:
                        learned[idx][n.split('.')[-1]] += 1
        self.dyn_learned = {i: c.most_common(1)[0][0] for i, c in learned.items()}
        for va, e in self.entries.items():
            names = list(e['names'])
            for cls, idx in self.dyn_names.get(va, ()):
                m = self.dyn_learned.get(idx)
                if m:
                    names.append((3.5, f'{cls}.{m}'))
                    e['ev'].add('dynamic-index-name-from-idr')
            for cls, nm, k in self.slot_name.get(va, ()):
                names.append((2, f'{cls}.{nm}'))
                e['cls'] = e['cls'] or cls
                e['ev'].add('vmt-slot-name')
            if va in self.transfer:
                gva, sz, how = self.transfer[va]
                n = self.game_name(gva)
                if n:
                    names.append((5, '.'.join(n.split('.')[1:]) or n))
                    e['ev'].add(f'transfer-unproved:{how}')
                    e['game_unit'] = n.split('.')[0]
            e['best'] = None
            for p, n in sorted(names, key=lambda pn: pn[0]):
                if 'sub_' in n:
                    continue
                e['best'] = n
                e['best_prio'] = p
                break
            if e['best'] and '.' in e['best']:
                c, m = e['best'].rsplit('.', 1)
                cls = e['cls'] or c
                if (cls.upper(), m.upper()) in self.lx_methods:
                    e['ev'].add('linux-symbol')
                    lu = self.lx_class_unit.get(cls.upper())
                    if lu and not e['unit']:
                        e['unit'] = lu

    # ---------------------------------------------------------------- output
    def finish(self):
        items = []
        holes = self.holes()
        for s, e in holes:
            q = s
            while q < e:
                k = self.fill_len(q, e)
                if k:
                    items.append(dict(va=q, size=k, kind='align', evidence=['delphi-fill' if self.img.raw(q, 1) != b'\0'
                                                                             else 'zero-fill']))
                    q += k
                    continue
                # relocated pointer runs
                z = q
                while q % 4 == 0 and z + 4 <= e and z in self.reloc_set:
                    z += 4
                if z - q >= 8:
                    items.append(dict(va=q, size=z - q, kind='table', name='pointer-table',
                                      evidence=[f'relocated-dwords={(z - q) // 4}']))
                    q = z
                    continue
                # zero runs
                z = q
                while z < e and self.img.by(z) == 0:
                    z += 1
                if z - q >= 4 and (z == e or z % 4 == 0):
                    items.append(dict(va=q, size=z - q, kind='align', evidence=['zero-run']))
                    q = z
                    continue
                u = min(e, (q + 4) & ~3)
                if items and items[-1]['kind'] == 'unknown' and items[-1]['va'] + items[-1]['size'] == q:
                    items[-1]['size'] += u - q
                    q = u
                    continue
                items.append(dict(va=q, size=u - q, kind='unknown', evidence=[]))
                q = u
        for s, it in self.items.items():
            kind, info = it['kind'], it['info']
            d = dict(va=s, size=it['size'], kind=kind)
            if kind == 'function':
                e = self.entries.get(s, dict(ev=set(), names=[], cls=None, unit=None, best=None))
                d['evidence'] = sorted(e['ev'])
                if s in self.ghidra_entries:
                    d['evidence'] = sorted(set(d['evidence']) | {'ghidra'})
                r = self.ext.get(s)
                if r and r['bad']:
                    d['evidence'].append(f'suspicious-insn@{r["bad"]:#x}')
                if r and not r['clean']:
                    d['evidence'].append('no-terminator')
                unit, uev = e.get('unit'), 'class-or-symbol'
                if not unit and e.get('cls'):
                    x = self.class_by_name.get(e['cls'])
                    unit, uev = self.class_unit(x) if x else (None, None)
                alt = None
                if not unit:
                    unit, uev, alt = self.seg_unit(s, s + it['size'])
                d['unit'] = unit
                if alt:
                    d['unit_alt'] = alt
                d['evidence'].append(f'unit:{uev}')
                if e.get('cls'):
                    d['class'] = e['cls']
                if e.get('best'):
                    d['name'] = e['best']
                    d['name_source'] = {1: 'published', 2: 'vmt-slot', 3: 'vmt-tobject-slot', 3.5: 'dynamic-message-idr',
                                        4: 'rtti-accessor',
                                        5: 'transfer-unproved-idr', 6: 'dynamic-index'}.get(e.get('best_prio'), 'other')
                else:
                    pre = e['cls'] if e.get('cls') else unit
                    d['name'] = f'{pre}.sub_{s:08X}'
                    d['name_source'] = 'sub'
            else:
                d['evidence'] = [f'{k}={v}' for k, v in info.items() if k in ('part', 'sub', 'tk', 'ref')
                                 and v is not None]
                if kind == 'vmt':
                    d['class'] = info.get('cls')
                    d['name'] = f"{info.get('cls')}.{info.get('part')}"
                    for k in ('parent', 'parent_ptr', 'instance_size', 'method_table', 'field_table',
                              'dynamic_table', 'interface_table', 'init_table', 'typeinfo', 'slots'):
                        if k in info:
                            d[k] = info[k]
                    unit = info.get('unit')
                elif kind == 'typeinfo':
                    d['name'] = info.get('name')
                    d['tk'] = info.get('tk')
                    unit = info.get('unit')
                    if info.get('open'):
                        d['evidence'].append('interface-method-rtti-not-parsed')
                elif kind == 'string':
                    d['name'] = info.get('text')
                    unit = None
                elif kind == 'resstring':
                    d['name'] = f"resourcestring#{info['ident']}"
                    d['ident'] = info['ident']
                    unit = None
                else:
                    d['name'] = info.get('sub')
                    unit = None
                if unit:
                    d['unit'] = self.unit_lc.get(unit.lower(), unit)
                    d['evidence'].append('unit:own-rtti')
                else:
                    d['unit'], uev, alt = self.seg_unit(s, s + it['size'])
                    d['evidence'].append(f'unit:{uev}')
                    if alt:
                        d['unit_alt'] = alt
            items.append(d)
        for d in items:
            if d['kind'] == 'unknown' and d['va'] in self.addr_taken:
                d['evidence'].append('referenced-by-code-or-pointer')
            if 'unit' not in d:
                d['unit'], uev, alt = self.seg_unit(d['va'], d['va'] + d['size'])
                d['evidence'].append(f'unit:{uev}')
                if alt:
                    d['unit_alt'] = alt
            if d['kind'] == 'unknown':
                d['name'] = None
        items.sort(key=lambda d: d['va'])
        self.final = items
        # class guess for unnamed functions: both neighbouring methods (owned IDR names or catalog) share a class
        cl = []
        for f, (end, gva) in self.owned_fn.items():
            n = self.game_name(gva)
            if n and n.count('.') >= 2:
                c = n.split('.')[-2]
                if c[:1] in 'TE' and not c.startswith('sub_'):
                    cl.append((f, c))
        for d in items:
            if d['kind'] == 'function' and d.get('class') and d['name_source'] != 'sub':
                cl.append((d['va'], d['class']))
        cl.sort()
        cs = [a for a, _ in cl]
        n = 0
        for d in items:
            if d['kind'] == 'function' and d['name_source'] == 'sub' and not d.get('class'):
                i = bisect.bisect_left(cs, d['va']) - 1
                j = bisect.bisect_right(cs, d['va'])
                if i >= 0 and j < len(cl) and cl[i][1] == cl[j][1]:
                    d['class_guess'] = cl[i][1]
                    d['evidence'].append('class-guess:between-methods-of-class')
                    n += 1
        self.class_guesses = n

    def validate(self):
        tot = 0
        gi = 0
        cur = None
        ok = True
        exp = iter(self.gap_list)
        items = self.final
        # tiling: walk gaps and items together
        k = 0
        for gs, ge in self.gap_list:
            q = gs
            while q < ge:
                if k >= len(items) or items[k]['va'] != q:
                    print(f'TILING ERROR at {q:#x}: next item {items[k]["va"]:#x}' if k < len(items) else 'END')
                    return False
                q += items[k]['size']
                if items[k]['size'] <= 0:
                    print('zero size', items[k])
                    return False
                k += 1
            if q != ge:
                print(f'TILING ERROR: item crosses gap end {ge:#x}')
                return False
        if k != len(items):
            print('extra items', len(items) - k)
            return False
        tot = sum(d['size'] for d in items)
        assert tot == self.unowned, (tot, self.unowned)
        return True

    def stats(self):
        items = self.final
        by_kind = collections.Counter()
        cnt_kind = collections.Counter()
        by_unit = collections.Counter()
        for d in items:
            by_kind[d['kind']] += d['size']
            cnt_kind[d['kind']] += 1
            by_unit[d['unit']] += d['size']
        fns = [d for d in items if d['kind'] == 'function']
        ns = collections.Counter(d['name_source'] for d in fns)
        st = dict(unowned_bytes=self.unowned, items=len(items),
                  bytes_by_kind=dict(by_kind.most_common()), items_by_kind=dict(cnt_kind.most_common()),
                  functions=len(fns), function_name_sources=dict(ns.most_common()),
                  functions_named=sum(1 for d in fns if d['name_source'] != 'sub'),
                  function_bytes_named=sum(d['size'] for d in fns if d['name_source'] != 'sub'),
                  unknown_bytes=by_kind['unknown'],
                  units=len(by_unit),
                  unit_segments=len(self.seg_ends), unit_segments_named=len(self.seg_name),
                  top_units=[dict(unit=u, bytes=n, editor_only=u in self.editor_only,
                                  functions=sum(1 for d in fns if d['unit'] == u))
                             for u, n in by_unit.most_common(60)])
        self.st = st
        return st

    def run(self):
        self.load_symbols()
        self.scan_rtti()
        self.class_by_name = {}
        for x, v in self.vmts.items():
            self.class_by_name.setdefault(v['name'], x)
        self.emit_vmts()
        self.scan_strings()
        self.scan_resstrings()
        self.init_table()
        g = json.loads((LOCAL / 'ghidra_snapshot.json').read_text(encoding='utf-8'))['snapshot']['functions']
        self.ghidra_entries = set()
        for f in g:
            if self.in_gap(f['ea']):
                self.ghidra_entries.add(f['ea'])
                self.add_entry(f['ea'], 'ghidra')
        for va in self.transfer:
            self.add_entry(va, 'transfer-unproved')
        self.scan_owned_code()
        self.data_pointer_refs()
        self.rejected_entries = {}
        self.place()
        self.functions()
        self.classify_refs()
        self.imm_candidates()
        # re-place data with new candidates, re-run function discovery with final boundaries
        self.place()
        self.functions()
        self.jmp_targets_all = set(self.jmp_targets)
        for _, r in self.unowned_code_refs:
            self.jmp_targets_all |= {t for t in r['jmps'] if self.in_gap(t)}
        self.late_calls = set()
        self.fill_holes()
        self.unit_segments()
        self.slot_names()
        self.name_functions()
        self.finish()
        ok = self.validate()
        st = self.stats()
        st['tiling_valid'] = ok
        st['rejected_entries_inside_data'] = len(self.rejected_entries)
        st['idr_anonymous_units_named'] = dict(sorted(self.anon_map.items()))
        st['unit_check'] = self.unit_check()
        st['sub_functions_with_class_guess'] = self.class_guesses
        st['dynamic_message_names_learned'] = len(self.dyn_learned)
        out = dict(schema=1, binary_sha256=SHA, generator='tools/editor_catalog.py',
                   note='Every unowned CODE byte of editor.exe (complement of recovery-editor/accepted.json) '
                        'tiled by exactly one item. VAs decimal.',
                   stats=st, items=self.final)
        (LOCAL / 'catalog.json').write_text(json.dumps(out, indent=0), encoding='utf-8')
        self.write_md(st)
        print(json.dumps({k: v for k, v in st.items() if k != 'top_units'}, indent=1))
        for u in st['top_units'][:25]:
            print(f"  {u['unit']:32} {u['bytes']:8}  fns={u['functions']:5}  {'editor-only' if u['editor_only'] else ''}")
        self.log('done')
        if not ok:
            raise SystemExit('tiling validation failed')

    def write_md(self, st):
        L = ['# editor.exe unowned CODE catalog', '',
             'Generated by `tools/editor_catalog.py` (regenerate: '
             '`.local/recovery310/Scripts/python.exe tools/editor_catalog.py`).', '',
             f"Unowned CODE bytes: {st['unowned_bytes']}; items: {st['items']}; tiling valid: {st.get('tiling_valid')}",
             '', '| kind | bytes | items |', '|---|---:|---:|']
        for k, n in st['bytes_by_kind'].items():
            L.append(f"| {k} | {n} | {st['items_by_kind'][k]} |")
        L += ['', f"Functions: {st['functions']}, named {st['functions_named']} "
                  f"({st['function_bytes_named']} bytes); name sources: {st['function_name_sources']}", '',
              f"Unit segments (InitTable): {st['unit_segments']}, named {st['unit_segments_named']}", '',
              '| unit | bytes | functions | editor-only |', '|---|---:|---:|---|']
        for u in st['top_units']:
            L.append(f"| {u['unit']} | {u['bytes']} | {u['functions']} | {'yes' if u['editor_only'] else ''} |")
        (LOCAL / 'catalog.md').write_text('\n'.join(L) + '\n', encoding='utf-8')


if __name__ == '__main__':
    Catalog().run()
