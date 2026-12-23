"""Where a NaN goes at every float comparison of the original, and whether the port sends it the same way.

The running game masks the x87 exceptions, so a NaN reaches the comparisons. Delphi 7 writes fcomp, fnstsw ax, sahf and
a jump or a setcc. A comparison has four outcomes: less, equal, greater, unordered (NaN). For the unordered one the
flags are those of "below" and "equal" together, so

    ja jbe seta setbe   ("a > b", "a <= b")   NaN goes with "equal"
    je jne sete setne   ("a = b", "a <> b")   NaN goes with "equal"
    jb jae setb setae   ("a < b", "a >= b")   NaN goes against "equal"

This does not depend on the order of the operands or on which way the jump is written. For the port the machine code
behind each comparison of the built exe is followed for the four outcomes (jumps, setcc, stored Booleans, the call of
D7Compare.NotTrue), so the same question has an answer there: does NaN end where "equal" ends, or not?

The routines are paired by the address of the original's routine in the port's sources (its name, the comment at its
head or at its declaration), the comparisons inside a pair by their order, their kind (equality or order) and their
operands (constants, small member offsets).

  nancmp.py [EXE] [--check | --list different,undecided,...] [--unit NAME] [--root FOLDER] [--at ADDRESS]

EXE: default .local/port/bin-win32/OpenCossacks3.exe with its .dbg; --root: the sources it was built from.
Classes: same; different; undecided (the pairing is not sure and the answers differ); lost (the port's routine has no such
comparison); library (Delphi's RTL and VCL, replaced by those of Free Pascal); no partner.
--check: exit code 1 if a comparison is different, undecided, lost or without a partner and nancmp.txt (next to this
file) does not list it, or lists one that is the same by now. Its form: a line "CLASS UNIT: reason", then indented
lines with the addresses of the comparisons (of the fcomp). Classes: a - a NaN can arrive, left on purpose; b - an
earlier test or the origin of the value keeps a NaN away; c - not known; = - read, the same way in fact (the tool cannot
pair it); x - not simulation, not read one by one."""
import bisect
import collections
import re
import struct
import subprocess
import sys
from pathlib import Path

import capstone

sys.path.insert(0, str(Path(__file__).resolve().parent))
import perf   # noqa: E402
import run    # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
CC = {0x2: 'b', 0x3: 'ae', 0x4: 'e', 0x5: 'ne', 0x6: 'be', 0x7: 'a', 0xA: 'p', 0xB: 'np'}
LIBRARY = {'system', 'sysinit', 'sysutils', 'classes', 'graphics', 'controls', 'forms', 'dialogs', 'stdctrls',
           'extctrls', 'comctrls', 'menus', 'variants', 'typinfo', 'math', 'contnrs', 'inifiles', 'dateutils',
           'varutils', 'comobj', 'jpeg', 'sysconst', 'grids', 'buttons', 'spin', 'checklst', 'colorgrd'}
MD = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
MD.skipdata = True


# ------------------------------------------------------------------------------------------ the sources of the port

HEAD = re.compile(r'(?:procedure|function|constructor|destructor|operator)\b', re.I)
TOKEN = re.compile(r"'(?:[^'\n]|'')*'|\{[^}]*\}|\(\*.*?\*\)|//[^\n]*|[A-Za-z_]\w*|[=:;().]|\n", re.S)
ADDRESS = re.compile(r'(?<!\w)(?:0x|\$)?(?:00)?([4-8][0-9A-Fa-f]{5})\b')


class Routine:
    def __init__(self, file, name, line, parent):
        self.file, self.name, self.line, self.parent = file, name, line, parent
        self.begin = self.end = None
        self.notes = []

    def full(self):
        return (self.parent.full() + '/' if self.parent else '') + self.name


def parse(path):
    """the routines of a unit with the lines of their bodies, and {class.method: address} of its declarations"""
    text = path.read_text(encoding='utf-8', errors='replace')
    routines, stack, declared = [], [], {}
    line, depth, implementation, cls, in_class, prev = 1, 0, False, None, False, ''
    tokens = []
    for m in TOKEN.finditer(text):
        t = m.group()
        tokens.append((t, line))
        line += t.count('\n')
    lines = text.splitlines()
    i, n = 0, len(tokens)
    note, note_end = '', -9
    head = None                                    # the routine whose head was read last, until its body
    asm = False
    while i < n:
        t, ln = tokens[i]
        low = t.lower()
        if t[0] in '{/' or t.startswith('(*'):
            if not t.startswith('{$'):
                end = ln + t.count('\n')
                note = note + ' ' + t if note_end >= ln - 1 else t
                note_end = end
                if stack and stack[-1].begin is None and head is stack[-1]:
                    head.notes.append(t)
            i += 1
            continue
        if t == '\n':
            i += 1
            continue
        if low == 'implementation':
            implementation = True
        m = re.match(r'\s*(\w+)\s*=\s*class\b(?!\s+of|\s*(?:\([^)]*\))?\s*;)', lines[ln - 1], re.I) \
            if low == 'class' and prev == '=' else None
        if m:
            cls, in_class = m.group(1), True
        elif low == 'end' and in_class and depth == 0:
            in_class = False
        if HEAD.fullmatch(low) and prev not in ('=', ':', 'to') and not asm and depth == 0:
            j, name = i + 1, ''
            while j < n and tokens[j][0] not in ('(', ';', ':', '\n', '='):
                name += tokens[j][0]
                j += 1
            k, par = j, 0
            while k < n:                           # to the ; behind the parameters
                x = tokens[k][0]
                par += (x == '(') - (x == ')')
                if x == ';' and par == 0:
                    break
                k += 1
            last = tokens[min(k, n - 1)][1]
            if not implementation or in_class:
                rest = ' '.join(lines[ln - 1:last])
                a = re.findall(r'\{[^}]*\}|//.*', rest)
                a = [x for c in a for x in ADDRESS.findall(c)]
                if a and cls:
                    declared[(cls + '.' + name).lower()] = [int(x, 16) for x in a]
                i = k + 1
                prev = ';'
                continue
            tail = ' '.join(x[0].lower() for x in tokens[k + 1:k + 12] if x[0] != '\n')
            if name and re.match(r'(?:(?:stdcall|cdecl|overload|register) ; )*(?:forward|external)\b', tail):
                i = k + 1
                prev = ';'
                continue
            if name:
                r = Routine(path.name, name, ln, stack[-1] if stack else None)
                if note_end >= ln - 1:
                    r.notes.append(note)
                r.notes += re.findall(r'\{[^}]*\}|//.*', ' '.join(lines[ln - 1:last]))
                routines.append(r)
                stack.append(r)
                head = r
                i = k + 1
                prev = ';'
                continue
        elif low in ('begin', 'asm') and stack and depth == 0 and not asm:
            stack[-1].begin = ln
            depth = 1
            asm = low == 'asm'
        elif low in ('begin', 'case', 'try', 'asm') and depth and not asm:
            depth += 1
        elif low in ('record', 'object') and stack and depth == 0 and prev in ('=', 'packed', ':', 'of'):
            while i < n and tokens[i][0].lower() != 'end':
                i += 1
        elif low == 'end' and depth:
            depth -= 1
            asm = False
            if depth == 0:
                stack.pop().end = ln
                head = None
        if t.strip():
            prev = low
        i += 1
    return routines, declared


class Sources:
    def __init__(self, root, starts):
        """STARTS: the addresses of the original's routines"""
        self.root, self.units, self.routines = root, {}, []
        for d in ('game', 'compat'):
            for f in sorted((root / 'port' / d).glob('*.pas')):
                rs, declared = parse(f)
                self.units[f.name.lower()] = (rs, f.read_text(encoding='utf-8', errors='replace').splitlines())
                for r in rs:
                    r.addresses = self.of(r, declared, starts)
                    self.routines.append(r)

    @staticmethod
    def of(r, declared, starts):
        """the original's addresses named for the routine: first the one of its declaration or comment, then its name"""
        found = [a for a in declared.get(r.name.lower(), []) if a in starts][:1]
        for c in r.notes:
            c = re.split(r'\bnested\b|\bcalls?\b|\bsee\b|\bcalled\b|\blike\b', c, maxsplit=1)[0]
            a = [int(x, 16) for x in ADDRESS.findall(c)]
            found += [x for x in a if x in starts][:1]
        m = re.search(r'(?:Sub|dep)_00([4-8][0-9A-F]{5})', r.name, re.I)
        if m:
            found.append(int(m.group(1), 16))
        return found

    def at(self, file, line):
        rs = self.units.get(file.lower(), ([],))[0]
        best = None
        for r in rs:
            if r.begin and r.end and r.line <= line <= r.end and (r.begin <= line or best is None):
                if best is None or r.line >= best.line:
                    best = r
        return best

    def text(self, file, line):
        ls = self.units.get(file.lower(), (0, []))[1]
        return ls[line - 1].strip() if 0 < line <= len(ls) else ''


# ------------------------------------------------------------------------------------------ comparisons in machine code

class Site:
    pass


class Code:
    def __init__(self, exe, port):
        self.names = perf.Names(exe, port)
        self.port, self.cache = port, {}
        self.lo, self.hi = self.names.code
        self.d = self.names.image.read(self.lo, self.hi - self.lo)
        self.not_true = {a for a, (n, _) in self.names.items.items() if n.startswith('D7COMPARE_$$_NOTTRUE')}

    def add_starts(self, addresses):
        """routines that the map of the original does not name: call targets and addresses the port's sources name, if
        the code in front ends there and a routine begins"""
        items = self.names.items
        targets = {x for x in self.names.returns.values() if x}
        for a in addresses:
            if a in items or a % 4 or not self.lo + 8 <= a < self.hi:
                continue
            x = self.d[a - self.lo - 4:a - self.lo]
            if a in targets and self.d[a - self.lo:a - self.lo + 3] == b'\x55\x8b\xec' or x[3] == 0xC3 or x[1] == 0xC2 and x[3] == 0 or x[2:] in (b'\x8b\xc0', b'\xc3\x90') or \
                    x[1:] == b'\x8d\x40\x00':
                near = self.names.find(a)
                items[a] = ('%s.sub_%08X' % (items[near][0].split('.')[0] if near else '', a), a)
        self.names.starts = sorted(items)

    def virtuals(self):
        """{address of a method in a class table: [(class, addresses the same slot has in the ancestors)]}"""
        d, lo, hi = self.d, self.lo, self.hi
        word = lambda a: struct.unpack_from('<I', d, a - lo)[0] if lo <= a < hi - 4 else 0     # noqa: E731
        tables = {}
        for t in range(lo + 76, hi - 76, 4):
            if word(t - 76) == t:
                n = word(t - 44)
                if lo <= n < hi:
                    tables[t] = d[n - lo + 1:n - lo + 1 + d[n - lo]].decode('latin-1')
        out = collections.defaultdict(list)
        for t, name in tables.items():
            up, q = [], t
            while word(q - 36) and len(up) < 40:
                q = word(word(q - 36))
                if q not in tables:
                    break
                up.append(q)
            for k in range(0, 4096, 4):
                a = word(t + k)
                if not lo <= a < hi or k and t + k in tables:
                    break
                out[a].append((name, [word(u + k) for u in up]))
        return out

    def routine_code(self, start):
        i = bisect.bisect_right(self.names.starts, start)
        end = self.names.starts[i] if i < len(self.names.starts) else self.hi
        return list(MD.disasm(self.d[start - self.lo:end - self.lo], start)), end

    def constant(self, a, size):
        """a number of the image: (value, sure)"""
        b = self.names.image.read(a, size)
        if not b or len(b) < size:
            return None
        if size == 4:
            return struct.unpack('<f', b)[0]
        if size == 8:
            return struct.unpack('<d', b)[0]
        m, e = struct.unpack('<QH', b)
        try:
            return (-1 if e & 0x8000 else 1) * m / 2 ** 63 * 2.0 ** ((e & 0x7FFF) - 16383)
        except OverflowError:
            return None

    def operand(self, i):
        m = re.match(r'(dword|qword|xword|word|tbyte) ptr \[(.*)\]', i.op_str)
        if not m:
            return ('?',)
        size = {'dword': 4, 'qword': 8, 'xword': 10, 'tbyte': 10, 'word': 2}[m.group(1)]
        if i.mnemonic.startswith('fi'):
            return ('int',)
        x = m.group(2)
        if re.fullmatch(r'0x[0-9a-f]+', x):
            a = int(x, 16)
            fixed = self.lo <= a < self.hi if not self.port else self.readonly(a)
            v = self.constant(a, size)
            if v is None or v != v:
                return ('global',)
            return ('const', float('%.6g' % v)) if fixed else ('global',)
        if re.match(r'(ebp|esp)\b', x):
            return ('local',)
        k = re.search(r'([+-]) (0x[0-9a-f]+|\d+)$', x)
        return ('member', (int(k.group(2), 0) if k.group(1) == '+' else -int(k.group(2), 0)) if k else 0)

    def readonly(self, a):
        for s in self.names.image.secs:
            n, vs, va = s[0], s[1], s[2]
            if self.names.image.base + va <= a < self.names.image.base + va + vs:
                return n.startswith((b'.rodata', b'.rdata', b'.text'))
        return False

    def sites(self, start):
        """the float comparisons of a routine and the addresses of the routines it calls, in the order of the code"""
        if start in self.cache:
            return self.cache[start]
        code, end = self.routine_code(start)
        out, st = [], []
        for k, i in enumerate(code):
            m = i.mnemonic
            if not m.startswith('f') and m not in ('fnstsw', 'fstsw', 'wait'):
                if m in ('call', 'jmp') and re.fullmatch(r'0x[0-9a-f]+', i.op_str) and not start <= int(i.op_str, 16) < end:
                    out.append(int(i.op_str, 16))         # a call: its address in the list
                if m == 'call':
                    st = []
                continue
            pop = lambda: st.pop() if st else ('?',)      # noqa: E731
            if m in ('fld', 'fild'):
                r = re.match(r'st\((\d)\)', i.op_str)
                if r:
                    st.append(st[-1 - int(r.group(1))] if len(st) > int(r.group(1)) else ('?',))
                else:
                    st.append(self.operand(i))
            elif m == 'fldz':
                st.append(('const', 0.0))
            elif m == 'fld1':
                st.append(('const', 1.0))
            elif m in ('fldpi', 'fldln2', 'fldlg2', 'fldl2e', 'fldl2t'):
                st.append((m,))
            elif re.match(r'fu?comi?p?p?$|ficomp?$|ftst$', m):
                a = pop()
                if m in ('fcompp', 'fucompp'):
                    b = pop()
                elif m == 'ftst':
                    b = ('const', 0.0)
                    st.append(a)
                else:
                    r = re.search(r'st\((\d)\)', i.op_str)
                    b = (st[-int(r.group(1))] if r and len(st) >= int(r.group(1)) > 0 else ('?',)) if r \
                        else self.operand(i)
                    if not m.endswith('p'):
                        st.append(a)
                n = [x.mnemonic for x in code[k + 1:k + 5]]
                j = k + 1
                while j < len(code) and code[j].mnemonic in ('wait', 'fnstsw', 'fstsw', 'fnstcw', 'fldcw', 'fnclex',
                                                             'lea', 'nop') and code[j].mnemonic != 'sahf':
                    j += 1
                s = Site()
                s.at, s.ops, s.routine, s.index = i.address, (a, b), start, k
                b0 = k - 1
                while b0 and code[b0].mnemonic[0] == 'f' and code[b0].mnemonic != 'fnstsw':
                    b0 -= 1
                s.loads = [(x.mnemonic, re.sub(r'\be[a-ds][xpi]\b', 'r', x.op_str)) for x in code[b0 + 1:k + 1]]
                if j < len(code) and code[j].mnemonic == 'sahf':
                    self.outcome(s, code[j + 1:], code[j].address + 1)
                else:
                    s.kind, s.nan, s.cc = '?', '?', ' '.join(n[:3])
                out.append(s)
            elif m in ('fstp', 'fistp', 'fistpl'):
                x = pop()
                r = re.match(r'st\((\d)\)', i.op_str)
                if r and len(st) >= int(r.group(1)) > 0:
                    st[-int(r.group(1))] = x
            elif m == 'fxch':
                r = re.search(r'st\((\d)\)', i.op_str)
                q = int(r.group(1)) if r else 1
                if len(st) > q:
                    st[-1], st[-1 - q] = st[-1 - q], st[-1]
            elif re.match(r'f(add|sub|mul|div|subr|divr|patan)p$', m) or m in ('fpatan', 'fprem'):
                pop()
                pop()
                st.append(('expr',))
            elif re.match(r'fi?(add|sub|mul|div|subr|divr)$|fabs$|fchs$|fsqrt$|fsin$|fcos$|frndint$', m):
                x = pop()
                st.append(x if m == 'fabs' and x[0] == 'const' else ('expr',))
        out = self.merged(out) if self.port else out
        self.cache[start] = out
        return out

    @staticmethod
    def merged(xs):
        """(A < B) or (A > B) is one comparison of the original, "A <> B" in Delphi's sense"""
        out = []
        for x in xs:
            y = out[-1] if out else None
            if not isinstance(x, int) and y is not None and not isinstance(y, int) and x.kind == y.kind == 'ord' and \
                    x.loads == y.loads and x.lone != y.lone and 'eq' not in (x.lone, y.lone):
                second = lambda o: x.ends[o][0]            # noqa: E731, B023
                go = {o: second(o) if y.ends[o][0] <= x.at and y.ends[o][0] >= y.at else y.ends[o][0] for o in y.ends}
                if go['lt'] == go['gt'] != go['eq']:
                    y.kind, y.lone, y.nan = 'eq', 'eq', 'with' if go['un'] == go['eq'] else 'against'
                    continue
            out.append(x)
        return out


    def calls(self, start):
        return {x for x in self.sites(start) if isinstance(x, int)}

    def spliced(self, start, foreign, depth=3, seen=()):
        """the comparisons of a routine with those of the routines it calls that FOREIGN accepts (they have no routine of
        their own on the other side)"""
        out = []
        for x in self.sites(start):
            if not isinstance(x, int):
                out.append(x)
            elif depth and x not in seen and x != start and foreign(x):
                out += self.spliced(x, foreign, depth - 1, seen + (start,))
        return out

    # the four outcomes of st(0) compared with the operand: C3 (ZF), C2 (PF), C0 (CF)
    OUTCOMES = {'lt': (0, 0, 1), 'eq': (1, 0, 0), 'gt': (0, 0, 0), 'un': (1, 1, 1)}

    def outcome(self, s, rest, after):
        """kind: 'eq' (equality) or 'ord'; nan: 'with' equal or 'against' it"""
        ends = {}
        if not self.port:
            rest = rest[1:] if rest and rest[0].mnemonic == 'pop' else rest           # 0x4A6A97, 0x4A6ACB
            m = rest[0].mnemonic if rest else ''
            cc = re.sub(r'^(j|set)', '', m)
            if cc in ('p', 'np') or cc not in CC.values():
                k = '?'
            else:
                k = 'eq' if cc in ('e', 'ne') else 'ord'
            s.cc = m
            s.kind = k
            s.nan = '?' if k == '?' else 'against' if cc in ('b', 'ae') else 'with'
            s.lone = {'b': 'lt', 'ae': 'lt', 'be': 'gt', 'a': 'gt'}.get(cc, 'eq')
            return
        for o, flags in self.OUTCOMES.items():
            ends[o] = self.follow(after, flags)
        if len({x[0] for x in ends.values()}) > 1:
            key = {o: x[0] for o, x in ends.items()}
        else:
            key = {o: x[1] for o, x in ends.items()}
        s.ends = ends
        groups = collections.defaultdict(list)
        for o in ('lt', 'eq', 'gt'):
            groups[key[o]].append(o)
        s.cc = ' '.join(x.mnemonic for x in rest[:3])
        if len(groups) != 2:
            s.kind = s.nan = '?'
            return
        s.lone = next(g[0] for g in groups.values() if len(g) == 1)
        s.kind = 'eq' if s.lone == 'eq' else 'ord'
        s.nan = 'with' if key['un'] == key['eq'] else 'against'
        if key['un'] not in groups:
            s.nan = '?'

    def follow(self, a, flags):
        """(address where something else than the use of the flags begins, the last Boolean made from them)"""
        zf, pf, cf = flags
        known, regs, mem, last = True, {}, {}, None
        for _ in range(60):
            i = next(MD.disasm(self.d[a - self.lo:a - self.lo + 16], a), None)
            if i is None:
                break
            m, o = i.mnemonic, i.op_str
            nxt = a + i.size
            p = [x.strip() for x in o.split(',')]
            cond = {'b': cf, 'ae': not cf, 'e': zf, 'ne': not zf, 'be': cf or zf, 'a': not (cf or zf), 'p': pf,
                    'np': not pf} if known else {}
            if m == 'jmp' and re.fullmatch(r'0x[0-9a-f]+', o):
                nxt = int(o, 16)
            elif m[0] == 'j' and m[1:] in cond:
                if cond[m[1:]]:
                    nxt = int(o, 16)
            elif m.startswith('set') and m[3:] in cond and p[0] in ('al', 'bl', 'cl', 'dl', 'ah', 'bh', 'ch', 'dh'):
                last = regs[p[0]] = int(bool(cond[m[3:]]))
            elif m.startswith('set') and m[3:] in cond and p[0].startswith('byte ptr'):
                last = mem[p[0]] = int(bool(cond[m[3:]]))
            elif m in ('and', 'or', 'xor') and p[0] in regs and (p[1] in regs or p[1] == '1'):
                x, y = regs[p[0]], regs.get(p[1], 1)
                last = regs[p[0]] = x & y if m == 'and' else x | y if m == 'or' else x ^ y
                zf, cf, pf, known = not last, 0, 0, True
            elif m == 'test' and p[0] in regs and p[1] == p[0]:
                zf, cf, pf, known = not regs[p[0]], 0, 0, True
            elif m == 'cmp' and p[1] == '0' and (p[0] in regs or p[0] in mem):
                zf, cf, pf, known = not (regs[p[0]] if p[0] in regs else mem[p[0]]), 0, 0, True
            elif m == 'mov' and p[1] in regs and (p[0] in ('al', 'bl', 'cl', 'dl') or 'byte ptr [ebp' in p[0]):
                (regs if p[0][1:] == 'l' else mem)[p[0]] = regs[p[1]]
                last = regs[p[1]]
            elif m == 'mov' and p[1] in mem and p[0] in ('al', 'bl', 'cl', 'dl'):
                regs[p[0]] = mem[p[1]]
            elif m == 'movzx' and p[1] in regs and p[0] in ('eax', 'ebx', 'ecx', 'edx'):
                regs[p[0][1] + 'l'] = regs[p[1]]
            elif m == 'call' and re.fullmatch(r'0x[0-9a-f]+', o) and int(o, 16) in self.not_true and 'al' in regs:
                last = 1 - regs['al']
                regs = {'al': last}
                known = False
            elif m in ('nop', 'wait') or m == 'lea' and p[0] == 'esp' or \
                    m == 'lea' and re.fullmatch(r'\[%s(?: \+ (?:eiz(?:\*1)?|0x0|0))*\]' % p[0], p[1]) or \
                    m in ('mov', 'xchg') and p[0] == p[1]:
                pass                                      # filling between the routines' labels
            else:
                break
            a = nxt
        return a, last


# ------------------------------------------------------------------------------------------ pairing

def likeness(a, b):
    """how well the comparison A of the original and B of the port fit"""
    if '?' in (a.kind, b.kind):
        return 0
    if a.kind != b.kind:
        return -6
    s = 3
    ca, cb = [x[1] for x in a.ops if x[0] == 'const'], [x[1] for x in b.ops if x[0] == 'const']
    if ca and cb:
        s += 5 if set(ca) & set(cb) or abs(ca[0] - cb[0]) < 1e-5 * max(1e-9, abs(ca[0])) else -5
        if a.kind == 'ord' and set(ca) & set(cb):          # the side of the constant and the side of "equal"
            s += 2 if side(a) == side(b) else -4
    elif bool(ca) != bool(cb):
        s -= 2
    ma, mb = {x[1] for x in a.ops if x[0] == 'member'}, {x[1] for x in b.ops if x[0] == 'member'}
    if ma and mb:
        s += 1 if ma & mb else 0
    return s


def side(s):
    """for a comparison with a constant: is the outcome that stands alone "the other operand is below it"?"""
    first = s.ops[0][0] == 'const'                          # the constant is st(0)
    return (s.lone == 'lt') != first


def align(A, B):
    """[(a or None, b or None, score)] in order, the best sum"""
    gap = -2
    T = [[0] * (len(B) + 1) for _ in range(len(A) + 1)]
    for i in range(len(A) + 1):
        for j in range(len(B) + 1):
            if i or j:
                T[i][j] = max(([T[i - 1][j] + gap] if i else []) + ([T[i][j - 1] + gap] if j else []) +
                              ([T[i - 1][j - 1] + likeness(A[i - 1], B[j - 1])] if i and j else []))
    out, i, j = [], len(A), len(B)
    while i or j:
        if i and j and T[i][j] == T[i - 1][j - 1] + likeness(A[i - 1], B[j - 1]):
            out.append((A[i - 1], B[j - 1], likeness(A[i - 1], B[j - 1])))
            i, j = i - 1, j - 1
        elif i and T[i][j] == T[i - 1][j] + gap:
            out.append((A[i - 1], None, 0))
            i -= 1
        else:
            out.append((None, B[j - 1], 0))
            j -= 1
    return out[::-1], T[-1][-1]


def judge(A, B):
    """the class of each comparison of A: [(a, b, class, how sure)]"""
    pairs, total = align(A, B)
    whole = len(A) == len(B) and all(b is not None and a is not None and s > 0 for a, b, s in pairs)
    out = []
    for a, b, s in pairs:
        if a is None:
            continue
        flags = {x.nan for x in B if x.kind == a.kind}
        near = max((x for x in B if x.kind == a.kind), key=lambda x: likeness(a, x), default=None)
        if '?' in (a.kind, a.nan) or b is not None and '?' in (b.kind, b.nan):
            out.append((a, b, 'undecided', 'form'))
        elif whole:
            out.append((a, b, 'same' if a.nan == b.nan else 'different', 'order'))
        elif b is None and near is not None and len(flags) == 1:      # a loop in place of single lines, a shared helper
            out.append((a, near, 'same' if flags == {a.nan} else 'different', 'shared'))
        elif b is None:
            out.append((a, near, 'undecided' if near else 'lost', 'shared'))
        elif flags == {a.nan}:
            out.append((a, b, 'same', 'all alike'))
        elif s >= 8:
            out.append((a, b, 'same' if a.nan == b.nan else 'different', 'constant'))
        else:
            others = {x.nan for a2, b2, _ in pairs if a2 is None for x in [b2] if x.kind == a.kind}
            unsure = bool(others - {b.nan}) or any(b2 is None and a2.kind == a.kind and a2.nan != a.nan
                                                   for a2, b2, _ in pairs)
            out.append((a, b, 'undecided' if unsure else 'same' if a.nan == b.nan else 'different', 'aligned'))
    return out, whole


# ------------------------------------------------------------------------------------------ the whole

def gdb_lines(exe, addresses):
    script = ROOT / '.local' / 'port' / 'nancmp.gdb'
    script.write_text('set pagination off\nset width 0\n' + ''.join('info line *%#x\n' % a for a in addresses))
    r = subprocess.run([str(run.GDB), '-q', '-batch', '-ex', 'symbol-file ' + exe.with_suffix('.dbg').as_posix(),
                        '-x', str(script), exe.as_posix()], capture_output=True, text=True, errors='replace')
    script.unlink()
    out = {}
    for a, x in zip(addresses, r.stdout.splitlines()):
        m = re.match(r'(?:Line (\d+) of|Address .* is at .*?line (\d+) of) "([^"]*)"', x)
        if m:
            out[a] = (re.split(r'[\\/]', m.group(3))[-1], int(m.group(1) or m.group(2)))
    return out


RANK = {'same': 0, 'different': 0, 'undecided': 1, 'lost': 2}


def in_game(code, a, mine):
    x = code.names.items.get(a)
    return bool(x) and re.split(r'\$_\$|_\$\$_|\$\$', x[0])[0].upper() in mine and a not in code.not_true


def analyse(exe, root):
    old, new = Code(perf.EXES['original'], False), Code(exe, True)
    more = set()
    for f in sorted((root / 'port' / 'game').glob('*.pas')):
        more |= {int(x, 16) for x in ADDRESS.findall(f.read_text(encoding='utf-8', errors='replace'))}
    old.add_starts(more | {x for x in old.names.returns.values() if x})
    src = Sources(root, set(old.names.items))
    mine = {f.upper().replace('.PAS', '') for f in src.units}
    starts = [a for a, (n, v) in new.names.items.items() if re.split(r'\$_\$|_\$\$_|\$\$', n)[0].upper() in mine or v]
    where = gdb_lines(exe, sorted(starts))
    partner = collections.defaultdict(list)
    for a in sorted(starts):
        if a not in where:
            continue
        f, line = where[a]
        r = src.at(f, line)
        known = [new.names.items[a][1]] if new.names.items[a][1] else []
        for v in dict.fromkeys((r.addresses if r else []) + known):
            partner[v].append((a, r, f))
    # virtual methods: in the port Class.Sub_<address of the slot in an ancestor>
    virtual, methods = old.virtuals(), collections.defaultdict(list)
    for a, (f, line) in where.items():
        x = src.at(f, line)
        if x and '.' in x.name and not x.parent:
            methods[x.name.lower()].append((a, x, f))
    for v in list(virtual):
        if not partner.get(v):
            for cls, up in virtual[v]:
                for u in dict.fromkeys(up):
                    partner[v] += methods.get('%s.sub_%08x' % (cls.lower(), u), [])
    # without the jp of sin and cos (0x403409, 0x403431: no comparison); 0x745BE5 has no jump behind it at all
    sites = [old.lo + m.start() for m in re.finditer(rb'\xdf\xe0\x9e\x58?(?=[\x70-\x79\x7b-\x7f]|\x0f[\x80-\x9f])', old.d)]
    by = collections.OrderedDict()
    for a in sites:
        by.setdefault(old.names.find(a), []).append(a)
    # the original's address of each routine of the port that has one
    owner = collections.defaultdict(set)
    for v, ps in partner.items():
        for a, _, _ in ps:
            owner[a].add(v)
    raw = {a for a in sites}
    lonely = {s for s in by if not partner.get(s)}         # routines of the original without one in the port
    done, result, used = {}, [], set()

    def valid(xs):
        return [s for s in xs if any(s.at + k in raw for k in range(2, 13))]

    callers = {s for s in old.names.starts if old.calls(s) & lonely} if lonely else set()
    for start in sorted(set(by) | callers):
        if start in lonely or not partner.get(start):
            continue
        A = valid(old.spliced(start, lambda x: x in lonely))
        best, copies = None, []
        for a, r, f in partner[start]:
            called = old.calls(start)
            B = [s for s in new.spliced(a, lambda x: any(not isinstance(y, int) for y in new.sites(x)) and
                                        in_game(new, x, mine) and not owner[x] & called)]
            if A and not B:                                # only passes the call on
                B = new.spliced(a, lambda x: in_game(new, x, mine) and not owner[x] & called)
            used |= {s.at for s in B}
            j = judge(A, B)[0]
            score = (sum(x[2] in ('same', 'different') for x in j), sum(x[3] == 'order' for x in j), -len(B))
            if j and all(x[3] == 'order' for x in j):
                copies.append((j, r, f))
            if best is None or score > best[0]:
                best = (score, j, r, f)
        # a routine that several units of the port have a copy of: one copy that differs is enough
        for j, r, f in copies:
            if j is not best[1] and any(x[2] == 'different' and y[2] != 'different' for x, y in zip(j, best[1])):
                best = (best[0], j, r, f)
        name = old.names.items[start][0]
        for x in best[1]:
            old_one = done.get(x[0].at)
            if old_one is None or RANK[x[2]] < RANK[old_one[3][2]]:
                done[x[0].at] = (start, name, best[3][:-4], x, 0, best[2])
    for start, xs in by.items():
        name = old.names.items[start][0]
        unit = name.split('.')[0]
        mineof = valid(x for x in old.sites(start) if not isinstance(x, int))
        if len(mineof) != len(xs):
            print('%#x: %d comparisons read, %d by their bytes' % (start, len(mineof), len(xs)), file=sys.stderr)
        for s in mineof:
            c = 'library' if unit.lower() in LIBRARY else 'no partner'
            result.append(done.get(s.at) or (start, name, unit, (s, None, c, ''), None, None))
    at = gdb_lines(exe, sorted({x[3][1].at for x in result if x[3][1]}))
    old.used = {x[3][1].at for x in result if x[3][1]} | used
    return result, at, src, len(sites), old, new, partner


def show(o):
    return ' '.join('%s' % (x[0] if len(x) == 1 else '%s:%s' % (x[0], '%g' % x[1] if x[0] == 'const' else hex(x[1])))
                    for x in o)


def listed():
    """nancmp.txt: {address: (class, unit, reason)}"""
    out, head = {}, None
    for n, line in enumerate(Path(__file__).with_suffix('.txt').read_text(encoding='utf-8').splitlines(), 1):
        if not line.strip() or line.startswith('#'):
            continue
        if line[0] == ' ':
            for x in line.split():
                if int(x, 16) in out:
                    raise SystemExit('nancmp.txt:%d: %s is there twice' % (n, x))
                out[int(x, 16)] = head
        else:
            m = re.fullmatch(r'([abcx=]) ([^:]+): (.+)', line)
            if not m:
                raise SystemExit('nancmp.txt:%d: no head line' % n)
            head = m.groups()
    return out


def check(result, at, src):
    known, bad, count = listed(), 0, collections.Counter()
    for start, name, unit, (s, b, c, how), pa, r in result:
        k = known.pop(s.at, None)
        count[(k[0] if k else 'new') if c not in ('same', 'library') else 'same' if c == 'same' else c] += 1
        if c in ('same', 'library') if k else c not in ('same', 'library'):
            f, line = at.get(b.at, ('', 0)) if b else ('', 0)
            print('%s: %#x %s in %#x %s, %s:%d %s' % ('listed, but ' + c if k else 'not listed, ' + c, s.at, s.cc, start,
                                                      r.full() if r else name, f, line, src.text(f, line)))
            bad += 1
    for x in known:
        print('no comparison at', hex(x))
    print('%s: %s' % ('FAIL' if bad or known else 'ok', ', '.join('%s %d' % x for x in sorted(count.items()))))
    return 1 if bad or known else 0


def main():
    a, opt, pos = sys.argv[1:], {}, []
    while a:
        x = a.pop(0)
        if x == '--check':
            opt[x] = '1'
        elif x.startswith('--'):
            opt[x] = a.pop(0)
        else:
            pos.append(x)
    exe = Path(pos[0]).resolve() if pos else ROOT / '.local/port/bin-win32/OpenCossacks3.exe'
    root = Path(opt.get('--root', ROOT))
    result, at, src, total, old, new, partner = analyse(exe, root)
    if '--check' in opt:
        return check(result, at, src)
    classes = ('same', 'different', 'undecided', 'lost', 'library', 'no partner')
    if '--list' in opt or '--at' in opt:
        for start, name, unit, (s, b, c, how), pa, r in result:
            if '--at' in opt and int(opt['--at'], 16) != start or '--list' in opt and c not in opt['--list'].split(',') \
                    or opt.get('--unit', unit).lower() != unit.lower():
                continue
            f, line = at.get(b.at, ('', 0)) if b else ('', 0)
            print('%s %#x in %#x %s | %s %s %s | %s:%d %s %s [%s] %s' % (
                c, s.at, start, r.full() if r else name, s.cc, s.nan, show(s.ops), f, line, b.nan if b else '-',
                show(b.ops) if b else '', how, src.text(f, line)))
    else:
        t = collections.defaultdict(collections.Counter)
        for x in result:
            t[x[2]][x[3][2]] += 1
        print('| Unit | ' + ' | '.join(classes) + ' |\n|---|' + '---:|' * len(classes))
        for u in sorted(t, key=lambda u: -sum(t[u].values())):
            print('| %s | ' % u + ' | '.join(str(t[u][c] or '') for c in classes) + ' |')
        s = sum(t.values(), collections.Counter())
        print('| **All** | ' + ' | '.join('**%d**' % s[c] for c in classes) + ' |')
        print('sum %d, comparisons in the original %d' % (sum(s.values()), total))
    return 0


if __name__ == '__main__':
    sys.exit(main())
