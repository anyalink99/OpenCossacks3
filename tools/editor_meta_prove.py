"""Prove the metadata of compiled units (VMTs, RTTI, tables, literals behind routines) against editor.exe.

tools/editor_carrier_prove.py proves the data between the routines of a unit only as one block, when every routine of
the unit proved at one displacement. This tool proves it record by record, from the build of an existing receipt.

    python tools/editor_meta_prove.py NAME [NAME ...] [--units U1,U2] [-v]

NAME      carrier receipt .local/ed2/carrier_proofs/<NAME>.json with its build in .local/ed2/carrier_build/<NAME>/.
          Run it again after every new compile of the carrier (the rows name addresses of that DLL).
--units   units to look at (default: the units the receipt proved; only units compiled from tracked source count).
-v        print every record that stays open, with its reason.
          Routines of the units that proved metadata or their neighbours place, and that prove there, are written as
          functions[] rows when the carrier receipt lacks them.
Output    .local/ed2/carrier_proofs/<NAME>-meta.json (data[] rows re-checked by tools/editor_verify_receipts.py) and,
          for the prover's --targets option, .local/ed2/tmp/meta-targets/<NAME>.json {symbol: editor VA} of the unit's
          routines that proved metadata places in the editor and that no receipt proves yet.

RECORDS
  vmt        self pointer to the end of the class name: header, virtual slots, and the interface, init, field, method
             and dynamic tables between them. Found by class name, instance size and parent name.
  typeinfo   self cell to the end of the type data. Found by kind and name; a type without a name only as an equal
             neighbour of a proved record.
  interfaces the interface method tables and the interface table in front of a VMT.
  string_table  the table a unit's initialization passes to InitResStrings.
  import_thunk  `jmp [IAT]` of an external declaration.
  data       initialized DATA of a unit from an address that a proved body (of the receipt, or proved by this run and
             written as callee_bodies[]) binds, up to the next public name or bound address of the unit; or an item
             between two bound addresses of the unit that have one displacement.
  cell       DATA cell `dd @Variable` that a proved body reads and whose target it identified, or that a proved table
             row of the unit points to.
  tail       everything between the end of a proved record or routine and the next compiled record or MAP public:
             literals, interface method tables, alignment. No tail may touch a record or routine the catalog knows.

A record counts when both images hold equal bytes outside relocated dwords, relocate the same offsets, and every
relocated pointer has a named identity:
  record_internal        same offset of the record itself
  vmt / typeinfo         class or type identity of the target (names, kind, instance size, parent), or the same offset
                         inside such a record pair whose bytes are equal
  import_thunk           jmp [IAT] of the same DLL!name
  receipt_body           the routine body proved at that editor address (carrier receipts of the same build)
  accepted_name          unique MAP name = name of an accepted carrier routine
  shared_routine         unique MAP name = game symbol whose body is proved in the editor
  game_receipt_name      unique MAP name = the source symbol that the committed proof of the transferred game routine
                         names (the editor body was accepted as a copy of that game routine)
  body                   the compiled routine of that MAP name proves at the target, callees included
  stub_va_marker         declaration stub, marked with that editor address
  interface_table        the interface table of the same class, equal bytes
  interface_thunk        compiler-made thunk with equal code that jumps to an identified routine (also written as
                         functions[] rows, like the prover's --thunks receipt)
  resource_string_cell   variable that InitResStrings fills with the same text
  import_cell            import table cell of the same DLL!name
  variable               named variable that a proved body binds to the same editor address
  record_neighbour       same offset inside equal bytes next to a paired record or routine, when their pointers
                         have identities too
  pointer_cell           cell that holds a pointer with one of these identities
  resource_string        resourcestring record with equal texts
  method_after_proved    method table entry of a VMT pair, for a published method whose body is recovered but not proved:
                         the method is the next routine behind one that the carrier receipt proved, with the same
                         distance and equal bytes without relocations between them (its literals). The entry's name
                         is part of the compared bytes; the pointer row names the proved routine, and
                         tools/editor_verify_receipts.py derives the address from it again.
  method_between_proved  code pointer of a VMT pair to a routine that is exact except for the address of an unproved
                         callee: the nearest routines of the unit on both sides that the carrier receipt proved have
                         the same distances to it, and every instruction is equal outside address fields.
                         The verifier repeats both checks. Neither rule makes a functions[] row.
Routine identities are one-to-one over a run; a record with a conflicting one is refused.
"""
import argparse
import bisect
import collections
import json
import re
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
import editor_carrier_prove as cp  # noqa: E402

al = cp.al
CELL = 76
ORD_SIZES = {0: 1, 1: 1, 2: 2, 3: 2, 4: 4, 5: 4}


def equal_code(cpe, crel, x, npe, nrel, y, n):
    """Equal instructions over the whole extent, outside relocated dwords and the rel32 fields of calls and jumps."""
    a, b, end = bytearray(al.image_bytes(cpe, x, n)), bytearray(al.image_bytes(npe, y, n)), 0
    ra = [k for k in range(n - 3) if crel.get(x + k) == 3]
    if ra != [k for k in range(n - 3) if nrel.get(y + k) == 3]:
        return False
    for i in cp.MD.disasm(bytes(a), x):
        end = i.address - x + i.size
        if i.imm_size == 4 and (i.group(cp.capstone.CS_GRP_CALL) or i.group(cp.capstone.CS_GRP_JUMP)) and \
                not x <= i.operands[0].imm < x + n:
            ra.append(i.address - x + i.imm_offset)
    for k in ra:
        a[k:k + 4] = b[k:k + 4] = bytes(4)
    return end == n and a == b


def method_entries(img, vmt):
    """{address of the code pointer: method name} of the published method table of a VMT."""
    t = img.dword(vmt - 52)
    if not t or img.relocs.get(vmt - 52) != 3:
        return {}
    word = lambda a: struct.unpack('<H', al.image_bytes(img.pe, a, 2))[0]  # noqa: E731
    out, q = {}, t + 2
    for _ in range(word(t)):
        out[q + 2] = img.shortstring(q + 6).decode('latin1')
        q += word(q)
    return out


class Records:
    """Self-described metadata of an image: VMTs and TypeInfo with their full extents."""

    def __init__(self, img, ranges=None):
        self.img, self.vmts, self.types, self.at = img, collections.defaultdict(list), collections.defaultdict(list), {}
        for va in sorted(img.relocs):
            if img.relocs[va] != 3 or not img.is_code(va):
                continue
            t = img.dword(va)
            if t == va + CELL:
                r = self.vmt(va)
            elif t == va + 4:
                r = self.typeinfo(va)
            else:
                continue
            if r:
                self.at[va] = r
                (self.vmts if r['kind'] == 'vmt' else self.types)[r['key']].append(r)
        self.starts = sorted(self.at)

    def vmt(self, va):
        img, v = self.img, va + CELL
        try:
            nm = img.dword(v - 44)
            if not v <= nm < v + 0x8000 or img.relocs.get(v - 44) != 3:
                return None
            name, size, parent = img.shortstring(nm), img.dword(v - 40), img.dword(v - 36)
            pname = img.shortstring(img.dword(img.dword(parent) - 44)) if parent else b''
        except (al.LinkFailure, struct.error, IndexError):
            return None
        if not re.fullmatch(rb'[A-Za-z_]\w*', name):
            return None
        r = dict(kind='vmt', va=va, end=nm + 1 + len(name), name=name.decode(), key=(name, size, pname))
        t = img.dword(v - 72)
        if t and t < va and img.relocs.get(v - 72) == 3:  # interface method tables and the interface table before it
            n = img.dword(t)
            if 0 < n < 64:
                tabs = [img.dword(t + 20 + 28 * i) for i in range(n)]
                r['interfaces'] = (min([t] + [x for x in tabs if x and va - 0x2000 < x < t]), t + 4 + 28 * n)
        return r

    def typeinfo(self, va):
        img, p = self.img, va + 4
        b = lambda a: al.image_bytes(img.pe, a, 1)[0]  # noqa: E731
        try:
            kind, name = b(p), img.shortstring(p + 1)
            if not 1 <= kind <= 17 or not re.fullmatch(rb'[\w.:<>,$ ]*', name):
                return None
            q = p + 2 + len(name)
            if kind in (1, 2, 3, 9):                    # integer, char, enumeration, wide char
                q += 1 + 8
                if kind == 3:
                    lo, hi = struct.unpack('<ii', al.image_bytes(img.pe, q - 8, 8))
                    base = img.dword(q)
                    q += 4
                    if base == va:                       # the base type lists its names, then the unit name
                        # Boolean and its kin count from -MaxInt - 1; they list only two names
                        for _ in range(hi - lo + 1 if hi - lo < 4096 else 2):
                            q += 1 + b(q)
                        if re.fullmatch(rb'[A-Za-z_]\w*', al.image_bytes(img.pe, q + 1, max(1, min(b(q), 64)))):
                            q += 1 + b(q)                # absent in the System unit
            elif kind == 4:                              # float
                q += 1
            elif kind == 5:                              # short string
                q += 1
            elif kind == 6:                              # set
                q += 5
            elif kind == 7:                              # class
                q += 10
                q += 1 + b(q)
                q = self.props(q)
            elif kind == 8:                              # method
                n = b(q + 1)
                fun = b(q)
                q += 2
                for _ in range(n):
                    q += 1
                    q += 1 + b(q)
                    q += 1 + b(q)
                if fun == 1:
                    q += 1 + b(q) + 4
                q += 1 + 4 * n                           # calling convention, parameter types
            elif kind in (10, 11, 12):                   # AnsiString, WideString, Variant
                pass
            elif kind in (13, 14):                       # array, record
                n = img.dword(q + 4)
                q += 8 + (8 * n if kind == 14 else 4)
            elif kind == 15:                             # interface
                q += 4 + 1 + 16
                q += 1 + b(q)
                q += 4
            elif kind == 16:                             # Int64
                q += 16
            else:                                        # dynamic array
                q += 4 + 4 + 4 + 4
                q += 1 + b(q)
        except (al.LinkFailure, struct.error, IndexError):
            return None
        if q - va > 0x10000:
            return None
        return dict(kind='typeinfo', va=va, end=q, name=name.decode('latin1'), key=(kind, name))

    def props(self, q):
        n = struct.unpack('<H', al.image_bytes(self.img.pe, q, 2))[0]
        q += 2
        for _ in range(n):
            q += 26
            q += 1 + al.image_bytes(self.img.pe, q, 1)[0]
        return q

    def owner(self, x):
        i = bisect.bisect_right(self.starts, x) - 1
        if i < 0:
            return None
        r = self.at[self.starts[i]]
        return r if x < r['end'] else None


def import_cells(pe):
    """{address of an import table cell: (dll, name)}."""
    import pefile
    if not hasattr(pe, 'DIRECTORY_ENTRY_IMPORT'):
        pe.parse_data_directories([pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_IMPORT']])
    return {i.address: (d.dll.lower(), i.name or i.ordinal) for d in pe.DIRECTORY_ENTRY_IMPORT for i in d.imports}


def increasing(pairs):
    """Longest chain of (compiled, editor) pairs with rising editor addresses: a wrong name cannot shift the rest."""
    tails, last, prev = [], [], [None] * len(pairs)
    for i, (_, y) in enumerate(pairs):
        j = bisect.bisect_left(tails, y)
        prev[i] = last[j - 1] if j else None
        tails[j:j + 1], last[j:j + 1] = [y], [i]
    out, i = [], last[-1] if last else None
    while i is not None:
        out.append(pairs[i])
        i = prev[i]
    return out[::-1]


class GameSymbols:
    """{editor va: source symbol}, from the committed proofs of the game routines that the editor bodies copy."""
    def __init__(self):
        acc = json.loads((ROOT / 'recovery-editor/accepted.json').read_text(encoding='utf-8'))['functions']
        self.copies = {f['va']: f for f in acc if f.get('game_va')}
        self.files, self.where = {}, None

    def proofs(self, path):
        if path not in self.files:
            out = collections.defaultdict(set)
            if path.endswith('.json') and path.startswith('decomp/') and (ROOT / path).is_file():
                d = json.loads((ROOT / path).read_text(encoding='utf-8'))
                for f in (d.get('functions') or []) if isinstance(d, dict) else []:
                    if isinstance(f, dict) and f.get('status') == 'full_pascal_exact' and f.get('map_symbol') and f.get('va'):
                        out[f['va']].add(f['map_symbol'])
            self.files[path] = out
        return self.files[path]

    def at(self, y):
        f = self.copies.get(y)
        ns = {n for p in f['game_proof_sources'] for n in self.proofs(p).get(f['game_va'], ())} if f else set()
        return next(iter(ns)) if len(ns) == 1 else None

    def find(self, name):
        """Editor address of a source symbol, when one body only carries it."""
        if self.where is None:
            self.where = collections.defaultdict(set)
            for y in self.copies:
                n = self.at(y)
                if n:
                    self.where[n.casefold()].add(y)
        ys = self.where.get(name.casefold(), ())
        return next(iter(ys)) if len(ys) == 1 else None


GAME = None


class Prover:
    def __init__(self, ni, nrec, name):
        self.ni, self.nrec, self.name = ni, nrec, name
        self.stage = cp.BUILD / name
        self.receipt = json.loads((cp.OUT / (name + '.json')).read_text(encoding='utf-8'))
        self.dll = (self.stage / 'carrier.dll').read_bytes()
        if cp.sha(self.dll) != self.receipt['carrier']['dll_sha256']:
            raise SystemExit(name + ': the build is not the one of the receipt, prove the carrier again')
        self.ci = cp.Image(self.dll)
        self.crec = Records(self.ci)
        self.itf = {self.ci.dword(r['va'] + 4): r for r in self.crec.at.values() if 'interfaces' in r}
        text = (self.stage / 'carrier.map').read_bytes().decode('cp1252')
        self.contrib, self.publics = cp.parse_map(text, self.ci.pe)
        self.va_of = collections.defaultdict(set)
        for va, ns in self.publics.items():
            for n in ns:
                self.va_of[n.casefold()].add(va)
        self.code_publics = sorted(v for v in self.publics if self.ci.is_code(v))
        self.segments = sorted((c['start'], c['end'], c['unit']) for c in self.contrib if c['segment'] == 1)
        self.data_ranges = [(c['start'], c['end']) for c in self.contrib if c['segment'] == 2]
        global GAME
        GAME = self.game = GAME or GameSymbols()
        self.table = cp.init_table(ni)
        self.unit_ends = {}                              # {compiled va: 0 initialization, 1 finalization}
        for lo, _, u in self.segments:
            for k, n in enumerate(('%s.%s' % (u, u), u + '.finalization')):
                for v in self.va_of.get(n.casefold(), ()):
                    self.unit_ends[v] = k
        self.handlers = tuple(self.va_of.get('system.@handlefinally') or ())
        self.names = cp.Names()
        self.acc = cp.load_accepted(self.names)
        for f in self.acc['functions']:                  # rows accepted from this very receipt are no evidence for it
            if any(p.endswith('/' + name + '-meta.json') for p in f.get('proof_sources') or []) and f.get('name'):
                self.acc['name_at'].pop(f['va'], None)
                if self.acc['name_va'].get(f['name'].casefold()) == f['va']:
                    del self.acc['name_va'][f['name'].casefold()]
        self.imp_c = cp.rsi.checker.import_thunks(self.ci.pe)
        self.imp_n = cp.rsi.checker.import_thunks(ni.pe)
        self.cell_c, self.cell_n = import_cells(self.ci.pe), import_cells(ni.pe)
        self.known, self.rows_of, self.bodysize = {}, {}, {}
        self.data_cells = collections.defaultdict(set)   # pointer cells that proved bodies read
        self.data_known = collections.defaultdict(set)   # variables bound by proved bodies of the receipt
        for f in self.receipt['functions'] + self.receipt['callee_bodies']:
            if f.get('status') == 'proved' and f.get('link_proof'):
                for w in f.get('witnesses') or []:
                    if w.get('kind') in ('consistent_data', 'pointer_cell', 'stub_va_marker'):
                        self.data_known[w['compiled']].add(w['native'])
                    if w.get('kind') == 'pointer_cell':
                        self.data_cells[w['compiled']].add((w['native'], f['unit'] if 'unit' in f else None))
                        self.data_known[w['compiled_target']].add(w['native_target'])
                self.known[f['compiled_va']] = f['link_proof']['native_va']
                self.bodysize[f['compiled_va']] = f['link_proof']['size']
        p = cp.OUT / (name + '-thunks.json')
        if p.exists():
            d = json.loads(p.read_text(encoding='utf-8'))
            if d['carrier']['dll_sha256'] == cp.sha(self.dll):
                for f in d['functions']:
                    if f.get('status') == 'proved':
                        self.known.setdefault(f['compiled_va'], f['editor_va'])
                        self.bodysize.setdefault(f['compiled_va'], f['size'])
        self.stub_va = self.stubs(text)
        self.runtimes = cp.runtime_identities(self.va_of, self.names)
        self.profiles = cp.Profiles(self.ci, ni, self.handlers, self.runtimes)
        self.nodes, self.deps, self.state = {}, collections.defaultdict(set), {}
        self.uses = collections.defaultdict(set)
        self.placed_names, self.found, self.thunks = {}, {}, {}
        self.jumps = collections.defaultdict(list)
        self.cells, self.inside = {}, set()
        self.thunk_count, self.proofs, self.filled = 0, {}, {}
        self.anchors = set()                             # bodies proved by this run that bind a DATA item

    def stubs(self, text):
        c = self.receipt['carrier']
        s = c['settings']
        lib = {s['library_directory'], cp.LIB71} | {t + '/lib' for t in cp.COMPILERS.values()}
        dirs = [(ROOT / d).resolve() for d in s.get('unit_directories', [])[1:] if d not in lib]
        if not dirs:
            return {}
        return cp.stub_markers(text, self.ci, self.contrib, self.publics, self.va_of, list(self.receipt['units']),
                               ROOT / c['directory'], dirs)[0]

    # ---- routine identities

    def upper(self, x):
        i = bisect.bisect_right(self.code_publics, x)
        nxt = self.code_publics[i] if i < len(self.code_publics) else 1 << 32
        j = bisect.bisect_right(self.segments, (x, 1 << 32)) - 1
        return min(nxt, self.segments[j][1]) if j >= 0 and x < self.segments[j][1] else None

    def size(self, x):
        if x not in self.bodysize:
            up, n = self.upper(x), None
            if up:
                try:
                    n = cp.body_end(self.ci, x, up, self.handlers) - x
                except al.LinkFailure:
                    n = next((s for _, s, _ in self.profiles.extents(x, up)), None)
            self.bodysize[x] = n
        return self.bodysize[x]

    def public(self, x):
        ns = self.publics.get(x)
        return ns[0] if ns and len(ns) == 1 and len(self.va_of[ns[0].casefold()]) == 1 else None

    def named(self, x, y):
        """Identity of a routine by name, without looking at its body; None when names say nothing."""
        if x in self.stub_va:
            return 'stub_va_marker' if self.stub_va[x]['editor_va'] == y else False
        if self.imp_c(x):
            return 'import_thunk' if self.imp_c(x) == self.imp_n(y) else False
        if x in self.handlers:
            return 'shared_routine' if y == cp.E_FINALLY else False
        if x in self.known:
            return 'receipt_body' if self.known[x] == y else False
        n = self.public(x)
        if n is None:
            return None
        ev, other = self.acc['name_va'].get(n.casefold()), self.acc['name_at'].get(y)
        if ev == y:
            return 'accepted_name'
        if ev is not None or (other and other.casefold() != n.casefold()):
            return None
        _, e = self.names.editor(n)
        if e is not None and e == y:
            return 'shared_routine'
        return 'game_receipt_name' if (self.game.at(y) or '').casefold() == n.casefold() else None

    def routine(self, x, y, owner):
        """Witness kind of a code pair; body proofs are only noted here, solve() decides them."""
        k = self.named(x, y)
        if k is False:
            return None
        if k is None:
            if x not in self.publics:
                return 'interface_thunk' if self.thunk(x, y, owner) else None
            if not self.ni.is_code(y):
                return None
            self.visit(x, y)
            self.deps[owner].add((x, y))
            k = 'body'
        self.uses[owner].add((x, y))
        return k

    def thunk_shape(self, img, x):
        """(size, offset of the jump field or None, jump target) of an interface method thunk, else None."""
        at, call = x, None
        try:
            raw = al.image_bytes(img.pe, x, 32)
        except al.LinkFailure:
            return None
        for k, i in enumerate(cp.MD.disasm(raw, x)):
            at = i.address + i.size
            if k == 0 and not (i.mnemonic in ('add', 'sub') and ('esp + 4' in i.op_str or i.op_str.startswith('eax,'))):
                return None
            if i.mnemonic == 'jmp' and i.bytes[0] == 0xE9:
                return at - x, at - 4 - x, i.operands[0].imm & 0xffffffff
            if i.mnemonic in ('jmp', 'ret'):
                return (at - x,) + (call or (None, None))
            if i.bytes[0] == 0xE8 and not call:          # a dynamic method: looked up by System.@FindDynaInst
                call = at - 4 - x, i.operands[0].imm & 0xffffffff
            elif k > 9 or i.group(cp.capstone.CS_GRP_CALL):
                return None
        return None

    def thunk(self, x, y, owner):
        """Compiler-made interface thunk (no MAP name): equal code, and an identified routine as jump target."""
        a, b = self.thunk_shape(self.ci, x), self.thunk_shape(self.ni, y)
        if not a or not b or a[:2] != b[:2]:
            return False
        n, f = a[0], a[1]
        p, q = al.image_bytes(self.ci.pe, x, n), al.image_bytes(self.ni.pe, y, n)
        if al.has_relocation(self.ci.pe, x, n) or al.has_relocation(self.ni.pe, y, n):
            return False
        k = None
        if f is None:
            if p != q:
                return False
        else:
            if p[:f] != q[:f] or p[f + 4:] != q[f + 4:]:
                return False
            k = self.routine(a[2], b[2], owner)
            if not k or k == 'interface_thunk':
                return False
        self.thunks[x] = (y, n, a[2], b[2], k)
        return True

    def after_proved(self, r, k, x, y, owner):
        """[compiled, editor, size] of the proved routine that places the method of the method table entry at +k."""
        if not r or r['kind'] != 'vmt' or r['va'] + k not in method_entries(self.ci, r['va'] + CELL):
            return None
        i = bisect.bisect_left(self.code_publics, x)
        j = bisect.bisect_right(self.segments, (x, 1 << 32)) - 1
        if not i or self.code_publics[i:i + 1] != [x] or self.code_publics[i - 1] < self.segments[j][0]:
            return None
        p = self.code_publics[i - 1]
        q, n = self.known.get(p), self.bodysize.get(p)
        if not q or not n or x - p != y - q or p + n > x or (p + n < x and self.layout(p + n, q + n, x - p - n) != ([],)):
            return None
        self.uses[owner].add((x, y))
        return [p, q, n]

    def between_proved(self, r, x, y, owner):
        """[compiled, editor, size] before, [compiled, editor] behind and the size of a routine pair that stands at one
        distance from both proved neighbours and has equal instructions."""
        near = self.both_sides(x) if r and r['kind'] == 'vmt' else None
        if not near or near[1] + x - near[0] != y:
            return None
        self.uses[owner].add((x, y))
        return near

    def both_sides(self, x):
        """The witness of between_proved() for a routine, which gives its editor address."""
        n = self.size(x)
        if not n or x in self.known:
            return None
        lo, hi, _ = self.segments[bisect.bisect_right(self.segments, (x, 1 << 32)) - 1]
        near = [v for v in self.code_publics if lo <= v < hi and v in self.known and self.bodysize.get(v)]
        i = bisect.bisect_left(near, x)
        if not i or i == len(near):
            return None
        p, s = near[i - 1], near[i]
        if s - p != self.known[s] - self.known[p] or p + self.bodysize[p] > x or x + n > s or \
                not self.equal_code(x, self.known[p] + x - p, n):
            return None
        return [p, self.known[p], self.bodysize[p], s, self.known[s], n]

    def equal_code(self, x, y, n):
        try:
            return equal_code(self.ci.pe, self.ci.relocs, x, self.ni.pe, self.ni.relocs, y, n)
        except al.LinkFailure:
            return False

    def visit(self, x, y):
        if (x, y) in self.nodes:
            return
        self.nodes[(x, y)] = None
        self.nodes[(x, y)] = self.prove(x, y) if self.between(x, y) else 'outside its neighbours'

    def between(self, x, y):
        """The linker keeps the routine order of a unit: y lies between the editor addresses of the nearest routines
        of the unit that names or receipts place (short bodies are equal in many places)."""
        j = bisect.bisect_right(self.segments, (x, 1 << 32)) - 1
        lo, hi, unit = self.segments[j]
        if unit not in self.placed_names:
            a = [(v, self.place(v)) for v in self.code_publics if lo <= v < hi]
            self.placed_names[unit] = increasing([p for p in a if p[1]])
        ps = self.placed_names[unit]
        i = bisect.bisect_left(ps, (x, 0))
        k = i + 1 if i < len(ps) and ps[i][0] == x else i
        while i and ps[i - 1][1] == y:                   # a wrong name on this very address proves nothing
            i -= 1
        while k < len(ps) and ps[k][1] == y:
            k += 1
        if x in self.unit_ends:                          # initialization / finalization: the next InitTable entry
            if not i:
                return False
            return y == min((t[self.unit_ends[x]] for t in self.table if t[self.unit_ends[x]] > ps[i - 1][1]), default=0)
        return (i == 0 or ps[i - 1][1] < y) and (k == len(ps) or y < ps[k][1]) and bool(ps)

    def place(self, x):
        """Editor address of a compiled routine from receipts or names."""
        n = self.public(x)
        return self.known.get(x) or (n and (self.acc['name_va'].get(n.casefold()) or self.names.editor(n)[1] or
                                              self.game.find(n))) or None

    def operand(self, x, y, kind, owner):
        """Identity of an operand pair of a routine body."""
        k = self.pointer(x, y, owner)
        if k:
            return k
        ci, ni = self.ci, self.ni
        own, native = owner
        size = self.size(own)
        if ci.is_code(x) and own + size <= x < (self.upper(own) or 0) and y - native == x - own:
            n = self.upper(own) - x                      # the routine's own literals
            try:
                a, b = al.image_bytes(ci.pe, x, n), al.image_bytes(ni.pe, y, n)
            except al.LinkFailure:
                return None
            clean = not al.has_relocation(ci.pe, x, n) and not al.has_relocation(ni.pe, y, n)
            return 'trailing_constant' if a == b and clean else None
        if not ci.is_code(x) and not ni.is_code(y):
            if ci.relocs.get(x) == 3 and ni.relocs.get(y) == 3:
                a, b = ci.dword(x), ni.dword(y)
                if self.pointer(a, b, owner) or kind != 'cell' and self.operand(a, b, 'cell', owner):
                    return 'pointer_cell'
            if any(lo <= x < hi for lo, hi in self.data_ranges):
                self.uses[owner].add((x, y))             # a variable: one-to-one over the run
                return 'consistent_data'
        return None

    def prove(self, x, y):
        """None when the body at x proves at y (its callees are collected in deps), else the reason."""
        ci, ni, size = self.ci, self.ni, self.size(x)
        if not size:
            return 'extent'
        try:
            code, native = al.image_bytes(ci.pe, x, size), al.image_bytes(ni.pe, y, size)
        except al.LinkFailure as e:
            return str(e)
        case = (id(ci), x) in cp.CASE_BODIES
        E = (cp.E_FINALLY,)

        def plain(b):
            if case:
                r = cp.CASE.prove(code, x, ci.pe, native, y, ni.pe, b, finally_handlers=E)
                return r[0], r[1]
            return al.prove_body(code, x, ci.pe, native, y, ni.pe, b, finally_handlers=E), None
        bound, seen = {}, []
        why, got = self.bind(plain, x, y, bound, seen)
        if why is None:
            ins = cp.CASE_BODIES[(id(ci), x)] if case else al.decode(code, x)
            p = dict(schema=1, compiled_va=x, native_va=y, size=size, compiled_sha256=cp.sha(code),
                     native_sha256=cp.sha(native), instruction_sizes=[i.size for i in ins], patches=got[0],
                     compiled_finally_handlers=[h for h in self.handlers if h in bound])
            if case:
                p.update(cfg_profile=cp.CASE.PROFILE, compiled_case_shape=got[1])
                same = cp.CASE.replay(code, x, ci.pe, y, p) == native
            else:
                same = al.replay_link(code, x, ci.pe, y, p) == native
            if not same:
                return 'replay_differs'
            self.proofs[(x, y)] = (p, seen)
            return None
        if why.split(':')[0] not in cp.PROFILE_REASONS:
            return why
        for k in range(size):                            # cheap test before the profile walks
            if ci.relocs.get(x + k) == 3 and ni.relocs.get(y + k) != 3:
                return why
        for prof, n, ins in self.profiles.extents(x, self.upper(x)):
            try:
                pc, pn = al.image_bytes(ci.pe, x, n), al.image_bytes(ni.pe, y, n)
            except al.LinkFailure:
                continue
            roles, seen = {}, []
            if self.profiles.mods[prof][1] == 'except':
                c, r = self.profiles.roles(self.profiles.mods[prof][2])
                roles = {c[k]: r[k] for k in c if c[k] != -1 and r[k] != -1}
            bad, got = self.bind(lambda b: self.profiles.call(prof, pc, x, pn, y, b), x, y, roles, seen)
            if bad is None:
                try:
                    p = self.profiles.link_proof(prof, got[0], got[1], pc, x, pn, y, ins, roles)
                except Exception as e:  # noqa: BLE001
                    why = 'error: %s %s' % (prof, type(e).__name__)
                    continue
                self.bodysize[x] = n
                self.proofs[(x, y)] = (p, seen)
                return None
        return why

    def bind(self, attempt, x, y, bindings, seen):
        """(None, result) of a proof attempt once every operand pair it asks for has an identity, else (reason, None)."""
        bindings.update({h: cp.E_FINALLY for h in self.handlers})
        for _ in range(2048):
            try:
                return None, attempt(bindings)
            except al.LinkFailure as e:
                m = re.fullmatch(r'unresolved_address_identity: ([\da-f]+) -> ([\da-f]+) \((\w+)\)', str(e))
                if m:
                    a, b, kind = int(m[1], 16), int(m[2], 16), m[3]
                else:
                    m = re.search(r'unbound_operand_0x([\da-f]+)_0x([\da-f]+)_(\d+)', str(e))
                    if not m:
                        return str(e), None
                    a, b, kind = int(m[1], 16), int(m[2], 16), 'operand'
                if a in bindings:
                    return 'conflicting_operand_identity', None
                w = self.operand(a, b, kind, (x, y))
                if not w:
                    return 'unwitnessed: %x -> %x %s' % (a, b, '/'.join(self.publics.get(a, []))), None
                seen.append(dict(kind=w, name=self.public(a), compiled=a, native=b))
                bindings[a] = b
            except Exception as e:  # noqa: BLE001  (a profile that refuses the shape by assertion)
                return 'error: ' + type(e).__name__, None
        return 'binding_limit', None

    def solve(self):
        """Greatest fixpoint: a body stands only while all its callee pairs stand; then one-to-one bindings."""
        bad = {k for k, why in self.nodes.items() if why is not None}
        while True:
            more = {k for k in self.nodes if k not in bad and any(d in bad for d in self.deps[k])}
            fwd, back = collections.defaultdict(set), collections.defaultdict(set)
            for o, ps in self.uses.items():
                if o in bad or (isinstance(o, tuple) and len(o) == 2 and o in more):
                    continue
                for x, y in ps:
                    if (x, y) not in bad:
                        fwd[x].add(y)
                        back[y].add(x)
            clash = {(x, y) for x, ys in fwd.items() for y in ys if len(ys) > 1 or len(back[y]) > 1}
            more |= {k for k in self.nodes if k not in bad and self.uses[k] & clash}
            if not more:
                return bad, clash
            bad |= more

    def cause(self, k, bad, clash, seen=()):
        """Root reason of a failed identity, for the report."""
        why = self.nodes.get(k)
        nm = '/'.join(self.publics.get(k[0], [])) or '?'
        if why:
            return '%s %x -> %x: %s' % (nm, k[0], k[1], why)
        nxt = [d for d in self.deps[k] if d in bad and d not in seen]
        if nxt and len(seen) < 20:
            return nm + ' > ' + self.cause(nxt[0], bad, clash, seen + (k,))
        hit = k if k in clash else next((u for u in self.uses[k] if u in clash), k)
        return '%s: %x -> %x bound twice' % (nm, hit[0], hit[1])

    # ---- pointers and records

    def pair_record(self, r):
        """Editor record of the same identity: unique, or unique among equal bytes."""
        pool = (self.nrec.vmts if r['kind'] == 'vmt' else self.nrec.types).get(r['key'], [])
        pool = [n for n in pool if n['end'] - n['va'] == r['end'] - r['va'] and self.layout(r['va'], n['va'],
                                                                                            r['end'] - r['va'])]
        if not r['name'] or len(pool) != 1:
            return None
        return pool[0]

    def layout(self, x, y, n):
        """Equal bytes outside relocated dwords and equal relocation offsets: the offsets, else None."""
        try:
            a, b = al.image_bytes(self.ci.pe, x, n), al.image_bytes(self.ni.pe, y, n)
        except al.LinkFailure:
            return None
        ra = [k for k in range(n) if self.ci.relocs.get(x + k) == 3]
        rb = [k for k in range(n) if self.ni.relocs.get(y + k) == 3]
        if ra != rb or (ra and ra[-1] + 4 > n):
            return None
        a, b = bytearray(a), bytearray(b)
        for k in ra:
            a[k:k + 4] = b[k:k + 4] = bytes(4)
        return (ra,) if a == b else None

    def pointer(self, x, y, owner):
        ci, ni = self.ci, self.ni
        w = cp.vmt_identity(ci, ni, x, y)
        if w:
            return 'vmt'
        w = cp.typeinfo_identity(ci, ni, x, y)
        if w:
            return 'typeinfo'
        k = self.routine(x, y, owner)
        if k:
            return k
        r = self.crec.owner(x)
        if r:
            n = self.pair_record(r)
            return r['kind'] if n and y - n['va'] == x - r['va'] else None
        if self.cell_c.get(x) and self.cell_c[x] == self.cell_n.get(y):
            return 'import_cell'
        if self.cells.get(x) == y and (owner[0] == 'row' or self.inside):
            self.uses[owner].add((x, y))
            return 'resource_string_cell'
        r = self.itf.get(x)
        if r:
            n = self.pair_record(r)
            if n and n.get('interfaces') and y - n['interfaces'][0] == x - r['interfaces'][0] and self.layout(
                    r['interfaces'][0], n['interfaces'][0], r['interfaces'][1] - r['interfaces'][0]):
                return 'interface_table'
        for lo, hi, base in self.rows_of.values():
            if lo <= x < hi and y - base == x - lo and lo not in self.inside:
                self.inside.add(lo)                      # its own pointers count for this owner too
                try:
                    if self.compare(lo, base, hi - lo, owner)[1] is None:
                        return 'record_neighbour'
                finally:
                    self.inside.discard(lo)
        if (owner[0] == 'row' or self.inside) and x in self.publics and any(lo <= x < hi for lo, hi in self.data_ranges):
            # a named variable, when a standing body reads the same pair
            if self.data_known.get(x) == {y} or any((x, y) in self.uses[k] for k, why in list(self.nodes.items())
                                                    if why is None and k in self.uses):
                self.uses[owner].add((x, y))
                return 'variable'
        if (owner[0] == 'row' or self.inside) and ci.is_code(x) is False and ci.relocs.get(x) == 3 and ni.relocs.get(y) == 3:
            if self.pointer(ci.dword(x), ni.dword(y), owner):
                return 'pointer_cell'
        if ci.is_code(x) and ni.is_code(y) and x not in self.publics:
            a, b = al.resource_string_identity(ci.pe, x), al.resource_string_identity(ni.pe, y)
            if a and b and a[1] == b[1]:
                self.uses[owner].add((x, y))
                return 'resource_string'
        return None

    @staticmethod
    def text(img, v):
        """Texts of the resourcestring record at v, or of the one that the cell at v points to (another unit's)."""
        t = al.resource_string_identity(img.pe, v)
        try:
            return t or (al.resource_string_identity(img.pe, img.dword(v)) if img.relocs.get(v) == 3 else None)
        except al.LinkFailure:
            return None

    def string_tables(self, items):
        """(compiled, editor, size) of the unit's InitResStrings table, which its initialization loads."""
        out = []
        for x, _, y, kind, _, _ in items:
            if self.unit_ends.get(x) != 0:
                continue
            if y is None:                                # not placed yet: the next InitTable entry of equal shape
                ys = [t[0] for t in self.table if self.between(x, t[0]) and self.likely(x, t[0])]
                if len(ys) != 1:
                    continue
                y = ys[0]
            for k in range(1, (self.size(x) or 0) - 4):
                if self.ci.relocs.get(x + k) != 3 or self.ni.relocs.get(y + k) != 3:
                    continue
                a, b = self.ci.dword(x + k), self.ni.dword(y + k)
                if not self.ci.is_code(a) or not self.ni.is_code(b) or al.image_bytes(self.ci.pe, x + k - 1, 1) != b'\xb8':
                    continue
                n = self.ci.dword(a)
                if not 0 < n < 4096 or n != self.ni.dword(b):
                    continue
                same = True
                for i in range(n):                       # (string variable, resourcestring record) pairs
                    p, q = (self.text(g, g.dword(v + 8 + 8 * i)) for g, v in ((self.ci, a), (self.ni, b)))
                    same = same and p and q and p[1] == q[1]
                if same:
                    for i in range(n):
                        for k in (4, 8) if not al.resource_string_identity(self.ci.pe, self.ci.dword(a + 8 + 8 * i)) else (4,):
                            self.cells[self.ci.dword(a + k + 8 * i)] = self.ni.dword(b + k + 8 * i)
                    out.append((a, b, 4 + 8 * n))
        return out

    def data_items(self, unit, rows):
        """Rows of the unit's initialized DATA and of the pointer cells its proved bodies read."""
        own = [(c['start'], c['end']) for c in self.contrib if c['segment'] == 2 and c['cls'] == 'DATA' and c['unit'] == unit]
        for lo, hi, u in self.segments:                  # bodies that count elsewhere and read the unit's DATA
            for v in self.code_publics if u == unit and own else ():
                n = lo <= v < hi and v not in self.known and self.place(v) and self.size(v)
                if n and any(a <= self.ci.dword(v + k) < b for k in range(n) if self.ci.relocs.get(v + k) == 3 for a, b in own):
                    self.visit(v, self.place(v))
        pairs, source = {x: set(ys) for x, ys in self.data_known.items()}, {}
        for (a, b), (_, seen) in self.proofs.items():    # bodies this run proved; solve() may still refuse them
            if self.nodes[(a, b)] is None and a not in self.known:
                for w in seen:
                    if w['kind'] == 'consistent_data':
                        pairs.setdefault(w['compiled'], set()).add(w['native'])
                        source.setdefault(w['compiled'], (a, b))
        out, know = [], {x: next(iter(ys)) for x, ys in pairs.items() if len(ys) == 1}
        back = collections.Counter(know.values())
        for c in self.contrib:
            if c['segment'] != 2 or c['cls'] != 'DATA' or c['unit'] != unit:
                continue
            lo, hi = c['start'], c['end']
            marks = sorted({v for v in self.publics if lo <= v < hi} | {v for v in know if lo <= v < hi} | {hi + 3 & ~3})  # with the fill
            for x, e in zip(marks, marks[1:]):
                sure = [v for v in marks[:-1] if v in know and back[know[v]] == 1 and not self.ni.is_code(know[v])]
                y, by = know.get(x) if x in sure else None, [x]
                if y is None and x not in know:
                    i = bisect.bisect_left(sure, x)
                    if 0 < i < len(sure) and know[sure[i]] - know[sure[i - 1]] == sure[i] - sure[i - 1]:
                        by = sure[i - 1:i + 1]
                        y = know[by[0]] + x - by[0]
                if y is None:
                    continue
                n = e - x                                # the fill behind the last item belongs to the linker
                while n and self.layout(x, y, n) is None and n > e - x - 4:
                    n -= 1
                if n:
                    out.append((unit, 'data', '/'.join(self.publics.get(x, ['(local)'])), x, y, n, None))
                    for v in by:
                        if v not in self.data_known:
                            self.deps[('row', x, y)].add(source[v])
                            self.anchors.add(source[v])
        for x, ys in self.data_cells.items():            # a cell inside the unit's DATA is an item of a constant
            if any(i[3] <= x < i[3] + i[5] for i in out):
                continue
            if len({y for y, _ in ys}) == 1 and x in know and back[know[x]] == 1 and not self.ci.is_code(x) and \
                    any(u and u.casefold() == unit.casefold() for _, u in ys):
                out.append((unit, 'cell', '/'.join(self.publics.get(self.ci.dword(x), ['(local)'])), x, know[x], 4, None))
        have = {i[3] for i in out if i[1] == 'cell'}
        for r in rows:                                   # cells that a table of the unit names
            for k, b, w in (p for p in r['ptrs'] if p[2] == 'pointer_cell'):
                x = self.ci.dword(r['x'] + k)
                if any(i[3] <= x < i[3] + i[5] for i in out):
                    continue
                if x not in have and not self.ci.is_code(x) and not self.ni.is_code(int(b, 16)) and x not in self.publics:
                    have.add(x)
                    out.append((unit, 'cell', '(table)', x, int(b, 16), 4, None))
                    self.deps[('row', x, int(b, 16))] |= self.deps[r['owner']]
        return out

    def pieces(self, x, y, n):
        """[start, end) offsets of a tail that can be compared: all of it, or what lies around its resourcestring
        records (their string numbers depend on the program; equal texts prove the place of each record)."""
        if n <= 0:
            return []
        if self.layout(x, y, n):
            return [(0, n)]
        cuts, k = [], 0
        while k + 8 <= n:
            if self.ci.relocs.get(x + k) == 3 and self.ni.relocs.get(y + k) == 3:
                a, b = al.resource_string_identity(self.ci.pe, x + k), al.resource_string_identity(self.ni.pe, y + k)
                if a and b and a[1] == b[1]:
                    cuts.append(k)
                    k += 8
                    continue
            k += 1
        ends = [0] + [c + 8 for c in cuts]
        spans = [(a, b) for a, b in zip(ends, cuts + [n]) if b > a]
        return [(a, b) for a, b in spans if self.layout(x + a, y + a, b - a)] if cuts else []

    def compare(self, x, y, n, owner):
        """(pointers, None) or (None, reason) of a record pair."""
        l = self.layout(x, y, n)
        if l is None:
            return None, 'bytes or relocations differ'
        ptrs, rec = [], self.crec.at.get(x)
        for k in l[0]:
            a, b = self.ci.dword(x + k), self.ni.dword(y + k)
            if owner[0] == 'row' and rec and a in self.publics and self.named(a, b) is None:
                near = self.after_proved(rec, k, a, b, owner)
                if near:
                    ptrs.append([k, '%08X' % b, 'method_after_proved', near])
                    continue
                near = self.between_proved(rec, a, b, owner)
                if near:
                    ptrs.append([k, '%08X' % b, 'method_between_proved', near])
                    continue
            if x <= a < x + n or y <= b < y + n:
                w = 'record_internal' if a - x == b - y else None
            else:
                w = self.pointer(a, b, owner)
            if not w:
                return None, 'pointer +%d %x -> %x %s' % (k, a, b, '/'.join(self.publics.get(a, [])))
            ptrs.append([k, '%08X' % b, w])
        return ptrs, None

    def run(self, units, catalog, verbose, depth=0):
        rows, opened = [], []
        starts_n = sorted({x['va'] for x in catalog if x['kind'] == 'function'} | set(self.nrec.at) |
                          {e for e in self.names.g2e.values()} |
                          {f['va'] for f in self.acc['functions']})
        if not depth:
            self.imports(units, catalog)
        ends_n = sorted({(r['va'], r['end']) for r in self.nrec.at.values()} |
                        {r['interfaces'] for r in self.nrec.at.values() if 'interfaces' in r} |
                        {(x['va'], x['va'] + x['size']) for x in catalog if x['kind'] == 'function'} |
                        {(f['va'], f['va'] + f['size']) for f in self.acc['functions']})
        for lo, hi, unit in self.segments:
            if unit.casefold() not in units:
                continue
            recs = [self.crec.at[v] for v in self.crec.starts if lo <= v < hi]
            top, end = [], lo
            for r in recs:                               # records inside a VMT (init tables) belong to it
                if r['va'] >= end:
                    top.append(r)
                    end = r['end']
            items, seen = [], set()
            for r in top:
                n = self.pair_record(r)
                items.append([r['va'], r['end'], n and n['va'], r['kind'], r['name'] or '(unnamed)', r])
                if 'interfaces' in r:
                    a, b = r['interfaces']
                    items.append([a, b, n and n.get('interfaces') and n['interfaces'][0], 'interfaces', r['name'], r])
                    for t in sorted({self.ci.dword(k) for k in range(a, b, 4) if self.ci.relocs.get(k) == 3}
                                    if (a % 4) == 0 else
                                    {self.ci.dword(k) for k in range(a, b) if self.ci.relocs.get(k) == 3}):
                        sh = self.thunk_shape(self.ci, t) if t not in self.publics else None
                        if sh and lo <= t < hi and t not in seen:
                            seen.add(t)
                            hit = [v for v in self.thunks if v == t]
                            items.append([t, t + sh[0], self.thunks[t][0] if hit else self.known.get(t), 'thunk', r['name'], None])
            for x in self.code_publics:
                if not lo <= x < hi or self.crec.owner(x):
                    continue
                y = self.place(x) or self.found.get(x)
                near = None if y else self.both_sides(x)  # exact but for a callee: its literals can be compared
                y = y or (near and near[1] + x - near[0])
                items.append([x, x + (self.size(x) or 0), y, 'routine', '/'.join(self.publics[x]), None])
            items.sort(key=lambda i: i[0])
            bounds = [i[0] for i in items] + [hi]
            todo = []
            for i, it in enumerate(items):
                x, e, y, kind, name, r = it
                nxt = bounds[i + 1]
                if y is None and r is not None and i and items[i - 1][2]:
                    # a type without a unique name: the neighbour of a paired item, at the same distance
                    p = items[i - 1]
                    g = p[2] + x - p[0]
                    if g in self.nrec.at and self.nrec.at[g]['key'] == r['key'] and self.layout(x, g, e - x):
                        y = it[2] = g
                if y is None:
                    if r is not None:
                        opened.append((unit, kind, name, x, None, e - x, 'no such record in the editor'))
                    continue
                if r is not None:
                    todo.append((unit, kind, name, x, y, e - x, r))
                if e == x or nxt <= e:
                    continue
                a, b = y + e - x, y + nxt - x
                j = bisect.bisect_left(starts_n, a)
                if j < len(starts_n) and starts_n[j] < b:
                    b = starts_n[j]                      # the editor links something else next: only the part before
                for c, d in self.pieces(e, a, b - a):
                    todo.append((unit, 'tail', name, e + c, a + c, d - c, None))
                    self.rows_of[e + c] = (e + c, e + d, a + c)
            # the part in front of an item that no tail reached (the editor links another item before it)
            for i, it in enumerate(items):
                if it[2] is None:
                    continue
                x, y, p = it[0], it[2], max([k[1] for k in items[max(0, i - 8):i]], default=lo)
                j = bisect.bisect_left(ends_n, (y, 0)) - 1
                q = max((e for _, e in ends_n[max(0, j - 8):j + 1] if e <= y), default=y)
                n = min(x - p, y - q)
                if it[3] == 'thunk' and n > 0 and self.layout(x - n, y - n, n) is None:
                    n = 1                                # the int3 the compiler puts before a class's thunks; other fill differs
                if n > 0 and not any(a < x and x - n < b for a, b, _ in self.rows_of.values()) and \
                        self.layout(x - n, y - n, n):
                    todo.append((unit, 'tail', 'before ' + it[4], x - n, y - n, n, None))
                    self.rows_of[x - n] = (x - n, x, y - n)
            for t in self.string_tables(items):
                todo.append((unit, 'string_table', unit) + t + (None,))
            for x, y in self.jumps.get(unit, []):
                todo.append((unit, 'import_thunk', '/'.join(self.publics[x]), x, y, 6, None))
            for data in (False, True):                   # the DATA items look at the rows of the unit
                for unit_, kind, name, x, y, n, r in self.data_items(unit, [i for i in rows if i['unit'] == unit]) if data else todo:
                    owner = ('row', x, y)
                    ptrs, why = self.compare(x, y, n, owner)
                    if why:
                        opened.append((unit, kind, name, x, y, n, why))
                        self.uses.pop(owner, None)
                        self.deps.pop(owner, None)
                        continue
                    rows.append(dict(owner=owner, unit=unit, kind=kind, name=name, x=x, y=y, n=n, ptrs=ptrs))
        self.fill(units, catalog)
        bad, clash = self.solve()
        self.bad = bad | clash
        found = {x: y for x, y in self.nodes if (x, y) not in bad and (x, y) not in clash}
        if (set(found) - set(self.found) or len(self.thunks) != self.thunk_count) and depth < 6:   # literals behind routines the records placed
            self.found, self.thunk_count = {**self.found, **found}, len(self.thunks)
            for k in [k for k in self.uses if k[0] == 'row']:
                del self.uses[k]
                self.deps.pop(k, None)
            self.rows_of = {}
            return self.run(units, catalog, verbose, depth + 1)
        out, placed = [], {}
        for r in rows:
            o = r['owner']
            fail = [d for d in self.deps[o] if d in bad] or [u for u in self.uses[o] if u in clash]
            if fail:
                opened.append((r['unit'], r['kind'], r['name'], r['x'], r['y'], r['n'], self.cause(fail[0], bad, clash)))
                continue
            for a, b in self.uses[o]:
                placed[a] = b
            row = dict(unit=r['unit'], kind=r['kind'], name=r['name'] + ('.header+virtuals' if r['kind'] == 'vmt' else ''),
                       editor_va='%08X' % r['y'], compiled_va='%08X' % r['x'], size=r['n'], status='proved',
                       sha256=cp.sha(al.image_bytes(self.ni.pe, r['y'], r['n'])),
                       build='.local/ed2/carrier_build/%s/carrier.dll' % self.name, pointers=r['ptrs'])
            if r['kind'] == 'typeinfo':
                row['part'] = 'typeinfo'
            out.append(row)
        # two compiled records never claim one editor range
        out.sort(key=lambda r: int(r['editor_va'], 16))
        last = 0
        keep = []
        for r in out:
            a = int(r['editor_va'], 16)
            if a >= last:
                keep.append(r)
                last = a + r['size']
            else:
                opened.append((r['unit'], r['kind'], r['name'], int(r['compiled_va'], 16), a, r['size'], 'overlap'))
        bodies = self.body_rows(units, bad, clash)
        self.write(keep, units, opened, placed, self.thunk_rows(units, bad, clash, keep) + bodies)
        unowned = sum(x['size'] for x in catalog if x['kind'] != 'function' and any(
            int(r['editor_va'], 16) <= x['va'] and x['va'] + x['size'] <= int(r['editor_va'], 16) + r['size']
            for r in keep))
        kinds = collections.Counter()
        for r in keep:
            kinds[r['kind']] += r['size']
        print('%s: %d rows, %s; %d bytes open in the catalog; %d more routines, %d bytes; refused %d records, %d bytes' % (
            self.name, len(keep), dict(kinds), unowned, len(bodies), sum(f['size'] for f in bodies), len(opened),
            sum(o[5] for o in opened)))
        if verbose:
            for o in opened:
                print('   %s %s %s %x -> %s %d: %s' % (o[0], o[1], o[2], o[3], '%X' % o[4] if o[4] else '-', o[5], o[6]))

    def imports(self, units, catalog):
        """`jmp [IAT]` routines of external declarations: same DLL!name, between their placed neighbours."""
        free = [x['va'] for x in catalog if x['kind'] == 'function' and x['size'] == 6]
        by = collections.defaultdict(list)
        for y in free:
            if self.imp_n(y):
                by[self.imp_n(y)].append(y)
        for lo, hi, unit in self.segments:
            if unit.casefold() not in units:
                continue
            xs = [x for x in self.code_publics if lo <= x < hi and self.imp_c(x)]
            self.between(lo, 0)
            if not self.placed_names.get(unit):          # only external declarations: the names order the unit
                self.placed_names[unit] = increasing([(x, by[self.imp_c(x)][0]) for x in xs
                                                      if len(by.get(self.imp_c(x), [])) == 1])
            for x in xs:
                ys = [y for y in by.get(self.imp_c(x), []) if self.between(x, y)]
                if len(ys) == 1:
                    self.jumps[unit].append((x, ys[0]))
                    self.found[x], self.bodysize[x] = ys[0], 6

    def fill(self, units, catalog):
        """Routines without a place are tried on the free editor functions between their placed neighbours."""
        free = sorted(x['va'] for x in catalog if x['kind'] == 'function')
        for lo, hi, unit in self.segments:
            if unit.casefold() not in units:
                continue
            vs = [v for v in self.code_publics if lo <= v < hi and not self.crec.owner(v)]
            sure = {x: y for (x, y), why in self.nodes.items() if why is None}
            ps = increasing([(v, y) for v in vs for y in [self.place(v) or self.found.get(v) or sure.get(v)] if y])
            have = dict(ps)
            for v in vs:
                if v in have or v in self.known or v in sure or v in self.filled:
                    continue
                i = bisect.bisect_left(ps, (v, 0))
                a = ps[i - 1][1] if i else (ps[0][1] - v + ps[0][0] - 64 if ps else 0)
                b = ps[i][1] if i < len(ps) else (ps[-1][1] + v - ps[-1][0] + 0x4000 if ps else 0)
                hits = []
                near = free[bisect.bisect_right(free, a):bisect.bisect_left(free, b)][:400]
                if v in self.unit_ends:
                    self.placed_names[unit] = [p for p in ps if p[0] not in self.unit_ends]
                    near = [t[self.unit_ends[v]] for t in self.table if self.between(v, t[self.unit_ends[v]])]
                for y in near:
                    if y in have.values() or (v, y) in self.nodes or not self.likely(v, y):
                        continue
                    self.visit(v, y)
                    if self.nodes[(v, y)] is None:
                        hits.append(y)
                if len(hits) > 1:                        # equal bodies: no way to tell them apart
                    for y in hits:
                        self.nodes[(v, y)] = 'ambiguous'
                if len(hits) == 1:
                    self.filled[v] = hits[0]

    def likely(self, x, y):
        """First bytes equal outside relocated dwords and branch fields."""
        n = min(self.size(x) or 0, 24)
        if not n:
            return False
        try:
            a, b = al.image_bytes(self.ci.pe, x, n), al.image_bytes(self.ni.pe, y, n)
        except al.LinkFailure:
            return False
        for i in cp.MD.disasm(a, x):
            o = i.address - x
            m = set()
            if (i.group(cp.capstone.CS_GRP_CALL) or i.group(cp.capstone.CS_GRP_JUMP)) and i.imm_size:
                m = set(range(o + i.imm_offset, o + i.imm_offset + i.imm_size))
            for k in range(o - 3, o + i.size):
                if self.ci.relocs.get(x + k) == 3:
                    m.update(range(k, k + 4))
            if any(a[k] != b[k] for k in range(o, o + i.size) if k not in m):
                return False
        return True

    def body_rows(self, units, bad, clash):
        """functions[] rows of the units' routines that this run proved and the carrier receipt did not."""
        out = []
        for (x, y), (p, seen) in sorted(self.proofs.items()):
            j = bisect.bisect_right(self.segments, (x, 1 << 32)) - 1
            unit = self.segments[j][2]
            if (x, y) in bad or self.nodes[(x, y)] is not None or (x, y) in clash or x in self.known or \
                    unit.casefold() not in units or self.names.in_shared(y, p['size']):
                continue
            out.append(dict(symbol='/'.join(self.publics[x]), unit=unit, compiled_va=x, size=p['size'], editor_va=y,
                            location='metadata_or_neighbours', status='proved', link_proof=p, witnesses=seen))
        return out

    def thunk_rows(self, units, bad, clash, rows):
        """functions[] rows of the thunks that proved interface tables name, as the prover's --thunks receipt."""
        used = {int(p[1], 16) for r in rows for p in r['pointers'] if p[2] == 'interface_thunk'}
        out = []
        for x, (y, n, a, b, k) in sorted(self.thunks.items()):
            j = bisect.bisect_right(self.segments, (x, 1 << 32)) - 1
            unit = self.segments[j][2]
            if y not in used or unit.casefold() not in units or (a, b) in bad or (a, b) in clash or x in self.known:
                continue
            code, native = al.image_bytes(self.ci.pe, x, n), al.image_bytes(self.ni.pe, y, n)
            row = dict(symbol='%s.interface_thunk@%x' % (unit, y), unit=unit, compiled_va=x, size=n, editor_va=y,
                       location='interface_table', status='proved', link_proof=None, witnesses=[])
            if a is None:
                row['byte_proof'] = dict(kind='identical_position_independent_bytes', compiled_sha256=cp.sha(code),
                                         native_sha256=cp.sha(native), relocations=0)
            else:
                patches = al.prove_body(code, x, self.ci.pe, native, y, self.ni.pe, {a: b},
                                        finally_handlers=(cp.E_FINALLY,))
                row['link_proof'] = p = dict(
                    schema=1, compiled_va=x, native_va=y, size=n, compiled_sha256=cp.sha(code),
                    native_sha256=cp.sha(native), instruction_sizes=[i.size for i in al.decode(code, x)],
                    patches=patches, compiled_finally_handlers=[])
                if al.replay_link(code, x, self.ci.pe, y, p) != native:
                    continue
                row['witnesses'] = [dict(kind=k, name=self.public(a), compiled=a, native=b)]
            out.append(row)
        return out

    def refused(self, a, b):
        return (a, b) in self.bad

    def write(self, rows, units, opened, placed, thunks):
        rel = '.local/ed2/carrier_build/%s/carrier.dll' % self.name
        c = self.receipt['carrier']
        src = dict(c['sources'])
        src.update(c.get('referenced_sources') or {})
        used = {int(r['compiled_va'], 16) for r in rows if r['kind'] == 'data'}
        anchors = [dict(symbol='/'.join(self.publics[a]), compiled_va=a, editor_va=b, size=self.proofs[(a, b)][0]['size'],
                        status='proved', link_proof=self.proofs[(a, b)][0], witnesses=self.proofs[(a, b)][1])
                   for a, b in sorted(self.anchors) if used and self.nodes[(a, b)] is None and not self.refused(a, b)]
        d = dict(schema=1, profile='editor-meta-prove-v1', name=self.name + '-meta', editor=self.receipt['editor'],
                 carrier=c, build=self.receipt.get('build'),
                 builds=[dict(dll=rel, built_as=rel, dll_sha256=c['dll_sha256'],
                              sources=[dict(path=k, sha256=v) for k, v in sorted(src.items())])],
                 prover=dict(path='tools/editor_meta_prove.py', sha256=cp.sha(Path(__file__).read_bytes())),
                 units=sorted(units), functions=thunks, callee_bodies=anchors, data=rows,
                 open=[dict(unit=o[0], kind=o[1], name=o[2], compiled_va=o[3], editor_va=o[4], size=o[5], reason=o[6])
                       for o in opened])
        (cp.OUT / (self.name + '-meta.json')).write_text(json.dumps(d, indent=1), encoding='utf-8')
        t = {self.public(a): '%08X' % b for a, b in sorted(placed.items())
             if self.public(a) and self.public(a).split('.')[0].casefold() in units and a not in self.known
             and self.named(a, b) is None}
        p = ROOT / '.local/ed2/tmp/meta-targets'
        p.mkdir(parents=True, exist_ok=True)
        (p / (self.name + '.json')).write_text(json.dumps(t, indent=1), encoding='utf-8')


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('names', nargs='+')
    p.add_argument('--units')
    p.add_argument('-v', action='store_true')
    a = p.parse_args()
    sys.setrecursionlimit(20000)
    data = cp.EDITOR.read_bytes()
    if cp.sha(data) != cp.EDITOR_SHA256:
        raise SystemExit('editor.exe differs from the pinned SHA-256')
    ni = cp.Image(data)
    nrec = Records(ni)
    catalog = json.loads(cp.CATALOG.read_text(encoding='utf-8'))['items']
    # what earlier receipts of this tool gave the ledger is still a candidate, so a rerun writes the same rows
    have = {x['va'] for x in catalog}
    accepted = json.loads(cp.ACCEPTED.read_text(encoding='utf-8'))
    for key in ('functions', 'data'):
        for f in accepted[key]:
            if f['va'] not in have and any(s.endswith('-meta.json') for s in f.get('proof_sources') or []):
                code = key == 'functions' or f.get('kind') == 'import_thunk'
                catalog.append(dict(va=f['va'], size=f['size'], kind='function' if code else f.get('kind') or 'data'))
    catalog.sort(key=lambda x: x['va'])
    for n in a.names:
        pr = Prover(ni, nrec, n)
        units = {u.casefold() for u in (a.units.split(',') if a.units else pr.receipt['units'])}
        pr.run(units, catalog, a.v)


if __name__ == '__main__':
    main()
