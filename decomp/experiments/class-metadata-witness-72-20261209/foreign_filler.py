"""Seventy-second route (META19, wave 14; COORDINATOR 2026-12-09): the proved foreign access filler, the approved rules
Q-ANON17-W64-2, W65-2 and W68-1 put into code as ONE shared module (other routes copy it unchanged).

A span of a declared class S that no code accesses as S is declared with the simplest unmanaged fields of its size
(FUnknown<OFFSET> Integer / Word / Byte, the owner's filler rule of 2026-12-07) even when instructions of S's own
methods, S's unit routines or S's accessors touch its offsets, provided EVERY such access is proved to be an access
to an object of another class C, unrelated to S (C is not S, not an ancestor of S, not a descendant of S). Each access
carries its own recorded proof (declarations.json, field key `foreign`); any unproved access blocks the span.

Proof of the base register of one access (a `value`, checked by data flow inside the installed routine):
* W68-1 typed base, the register holds
  - `field`: the result of `mov reg, dword ptr [b + o]` where b holds (recursively proved) an instance of K or of a
    descendant of K and K's field at +o is typed with class C, by the group's declarations.json (a class field of
    exactly 4 bytes) or by K's own published property whose field read accessor is +o and whose PropType is tkClass C;
    a field typed TObject, Pointer or with an ancestor of S is no proof (TObject / an ancestor is related to S, a
    Pointer is not a class);
  - `constructor`: the result (eax) of `call T` where eax was loaded from the VMT self cell of class C
    (`mov eax, dword ptr [cell]`, cell content = C's VMT), dl was set by `mov dl, 1` and T starts with the constructor
    prologue `[push reg]* test dl, dl; je L; add esp, -16; call System.@ClassCreate` (the instance of C);
  - `getter`: the result (eax) of `call T` where T is the static read accessor (GetProc) of a published property of
    a class K whose PropType is tkClass C; a call result of any other callee is unknown;
* W65-2 routine ownership, the register holds the routine's entry eax (`self`) and the routine is proved a method of
  class X by
  - `vmt`: X's VMT holds the routine at slot s and every relocated reference to the routine is the same slot s of the
    VMT of X or of a descendant of X (no other holder, no event cell, no address taken elsewhere);
  - `callers`: no relocated reference to the routine exists (an address-taken routine or an event cell is refused),
    every E8 / E9 byte pattern that targets it is a decoded `call` of an installed routine (a jump, an undecoded
    position or a reference outside installed code is refused), and the recorded call sites are exactly these calls,
    each with a proved `value` of eax of class X or of a descendant of X (a caller passing another class is refused).
IDR names are never proof. Data flow: the installed routine's instructions (every interval decoded up to its last ret)
form a control-flow graph (jump targets; any code address that the routine pushes, stores or holds in a relocated cell
inside its intervals is an extra entry with every register unknown: exception handlers, jump tables); a register keeps
its value through register copies and, in a frame routine (`push ebp; mov ebp, esp`, ebp written nowhere else but by
`pop ebp`), through dword stores to and loads from [ebp + d] slots whose address is never taken (no lea of [ebp + d]);
a call sets eax to its result, clobbers ecx and edx and keeps ebx, esi, edi and ebp (register convention); a call right
after `push ebp` (a nested routine) clobbers every slot; any other write gives a new unknown value; values meet only
when they are equal on every incoming edge. An indirect jump has no known successor."""
import bisect
import re
import struct

FOREIGN_COMMENT = ("never accessed as this class: every access at this offset is proved another class's "
                   "(W64-2 / W65-2 / W68-1)")
CLASS_CREATE = 0x4048EC  # System.@ClassCreate (thirty-eighth route)
MAX_DEPTH = 8
FILLER_TYPES = {'integer': 4, 'word': 2, 'byte': 1}
TK_CLASS = 7


def _x86():
    import capstone
    return capstone, capstone.x86


class Context:
    """Image facts shared by the proofs of one discover / verify / test run."""

    def __init__(self, native, md, accepted, meta, decl):
        self.native, self.md, self.accepted, self.decl = native, md, accepted, decl
        self.byvmt = {c['vmt']: c for c in meta['classes']}
        names = {}
        for c in meta['classes']:
            names.setdefault(c['name'], []).append(c)
        self.byname = {k: v[0] for k, v in names.items() if len(v) == 1}  # duplicate class names are no proof
        self.vmts = sorted(self.byvmt)
        self.refs = {}
        for cell in native.reloc:
            try:
                self.refs.setdefault(native.u32(cell), []).append(cell)
            except (ValueError, IndexError, struct.error):
                pass
        spans = sorted((a, b, r) for r, xs in accepted.items() for a, b in xs)
        self.span_lo = [s[0] for s in spans]
        self.spans = spans
        self._flow, self._ins, self._rel = {}, {}, None

    # ---- classes -------------------------------------------------------------------------------------------------
    def ancestors(self, name):
        c = self.byname.get(name)
        out = []
        while c is not None:
            out.append(c['name'])
            c = self.byvmt.get(c['parent'])
        return out  # name first

    def unrelated(self, subject, other):
        return (other in self.byname and subject in self.byname and other not in self.ancestors(subject)
                and subject not in self.ancestors(other))

    def field_class(self, owner, off):
        """Class type of owner's field at +off by declarations.json (4-byte class field) and by owner's published
        field read accessor (PropType tkClass); None when unknown, ambiguous or not a class."""
        found = set()
        for c in self.decl['classes']:
            if c['cls'] == owner:
                for f in c['fields']:
                    if f['offset'] == off and f['size'] == 4 and f['type'] in self.byname:
                        found.add(f['type'])
                    elif f['offset'] == off:
                        found.add(None)
        mc = self.byname.get(owner)
        if mc is not None:
            ti = self.native.u32(mc['vmt'] - 60)
            if ti:
                for p in self.native.props(ti):
                    if p[2] == 0xFF000000 | off:
                        t = self.native.u32(p[1])
                        name = self.native.raw(t + 2, self.native.u8(t + 1)).decode('latin1')
                        found.add(name if self.native.u8(t) == TK_CLASS and name in self.byname else None)
        return found.pop() if len(found) == 1 else None

    def getter_class(self, owner, prop, target):
        mc = self.byname.get(owner)
        if mc is None or not self.native.u32(mc['vmt'] - 60):
            return None
        for p in self.native.props(self.native.u32(mc['vmt'] - 60)):
            if p[0] == prop and p[2] == target and p[2] >> 24 not in (0xFE, 0xFF):
                t = self.native.u32(p[1])
                name = self.native.raw(t + 2, self.native.u8(t + 1)).decode('latin1')
                return name if self.native.u8(t) == TK_CLASS and name in self.byname else None
        return None

    # ---- code ----------------------------------------------------------------------------------------------------
    def routine_of(self, va):
        i = bisect.bisect_right(self.span_lo, va) - 1
        while i >= 0 and self.spans[i][0] <= va:
            a, b, r = self.spans[i]
            if a <= va < b:
                return r
            i -= 1
        return None

    def instructions(self, routine):
        if routine not in self._ins:
            out = []
            for a, b in sorted(self.accepted.get(routine, ())):
                part = list(self.md.disasm(self.native.raw(a, b - a), a))
                rets = [k for k, x in enumerate(part) if x.mnemonic == 'ret']
                out += part[:rets[-1] + 1] if rets else part
            self._ins[routine] = out if out and out[0].address == routine else None
        return self._ins[routine]

    def raw_branches(self):
        """target -> [(position, opcode)] of every E8 / E9 rel32 byte pattern of the CODE section."""
        if self._rel is None:
            n = self.native
            lo = n.off(n.lo)
            data = n.data[lo:lo + (n.hi - n.lo)]
            out = {}
            for m in re.finditer(b'[\xe8\xe9]', data):
                p = m.start()
                if p + 5 <= len(data):
                    t = (n.lo + p + 5 + struct.unpack_from('<i', data, p + 1)[0]) & 0xFFFFFFFF
                    out.setdefault(t, []).append((n.lo + p, data[p]))
            self._rel = out
        return self._rel

    def flow(self, routine):
        """va -> register / slot state before the instruction (None when the routine cannot be analysed)."""
        if routine in self._flow:
            return self._flow[routine]
        capstone, X = _x86()
        ins = self.instructions(routine)
        if ins is None:
            self._flow[routine] = None
            return None
        at = {x.address: k for k, x in enumerate(ins)}
        reg = self.md.reg_name
        framed = len(ins) > 1 and ins[0].mnemonic == 'push' and ins[0].op_str == 'ebp' and (
            ins[1].mnemonic == 'mov' and ins[1].op_str == 'ebp, esp')
        taken = set()
        for k, x in enumerate(ins):
            w = {reg(r) for r in x.regs_access()[1]}
            if framed and 'ebp' in w and k != 1 and not (x.mnemonic == 'pop' and x.op_str == 'ebp'):
                framed = False
            if x.mnemonic == 'lea':
                m = x.operands[1].mem
                if m.base and reg(m.base) == 'ebp':
                    taken.add(m.disp)
        extra = set()
        for x in ins:
            for o in x.operands:
                if o.type == X.X86_OP_IMM and o.imm in at and o.imm != routine:
                    extra.add(o.imm)
        for a, b in self.accepted.get(routine, ()):
            for cell in range(a, b - 3):
                if cell in self.native.reloc and self.native.u32(cell) in at:
                    extra.add(self.native.u32(cell))
        leaders = {routine} | extra
        succ = {}
        for k, x in enumerate(ins):
            nxt = ins[k + 1].address if k + 1 < len(ins) else None
            if x.group(capstone.CS_GRP_JUMP):
                tg = [o.imm for o in x.operands if o.type == X.X86_OP_IMM]
                s = [t for t in tg if t in at]
                if x.mnemonic != 'jmp' and nxt is not None:
                    s.append(nxt)
                succ[x.address] = s
                leaders.update(s)
                if nxt is not None:
                    leaders.add(nxt)
            elif x.group(capstone.CS_GRP_RET):
                succ[x.address] = []
                if nxt is not None:
                    leaders.add(nxt)
            else:
                succ[x.address] = [nxt] if nxt is not None else []
        entry = {r: ('entry', r) for r in ('eax', 'ecx', 'edx', 'ebx', 'esi', 'edi')}
        state_in = {routine: dict(entry)}
        for e in extra:
            state_in[e] = {r: ('unknown', e) for r in entry}
        before = {}
        work = sorted(state_in)
        full = {'eax': 'eax', 'ax': 'eax', 'al': 'eax', 'ah': 'eax', 'ecx': 'ecx', 'cx': 'ecx', 'cl': 'ecx',
                'ch': 'ecx', 'edx': 'edx', 'dx': 'edx', 'dl': 'edx', 'dh': 'edx', 'ebx': 'ebx', 'bx': 'ebx',
                'bl': 'ebx', 'bh': 'ebx', 'esi': 'esi', 'si': 'esi', 'edi': 'edi', 'di': 'edi'}
        guard = 0
        while work:
            guard += 1
            if guard > 200000:
                self._flow[routine] = None
                return None
            start = work.pop()
            st = dict(state_in[start])
            k = at[start]
            while True:
                x = ins[k]
                before[x.address] = dict(st)
                ops = x.operands
                if x.mnemonic == 'mov' and len(ops) == 2 and ops[0].type == X.X86_OP_REG and \
                        ops[1].type == X.X86_OP_REG and reg(ops[0].reg) in entry and reg(ops[1].reg) in entry:
                    st[reg(ops[0].reg)] = st.get(reg(ops[1].reg))
                elif x.mnemonic == 'mov' and len(ops) == 2 and ops[0].type == X.X86_OP_REG and \
                        reg(ops[0].reg) in entry and ops[1].type == X.X86_OP_MEM and framed and ops[1].size == 4 and \
                        ops[1].mem.base and reg(ops[1].mem.base) == 'ebp' and not ops[1].mem.index and \
                        ops[1].mem.disp not in taken:
                    st[reg(ops[0].reg)] = st.get(('slot', ops[1].mem.disp), ('def', x.address))
                elif x.group(capstone.CS_GRP_CALL):
                    st['eax'], st['ecx'], st['edx'] = ('call', x.address), ('def', x.address), ('def', x.address)
                    if k and ins[k - 1].mnemonic == 'push' and ins[k - 1].op_str == 'ebp':
                        for s in [s for s in st if isinstance(s, tuple)]:
                            st[s] = ('def', x.address)
                else:
                    for r in x.regs_access()[1]:
                        r = full.get(reg(r))
                        if r:
                            st[r] = ('def', x.address)
                if ops and ops[0].type == X.X86_OP_MEM and framed and ops[0].mem.base and \
                        reg(ops[0].mem.base) == 'ebp' and not ops[0].mem.index and \
                        (ops[0].access & capstone.CS_AC_WRITE):
                    d = ops[0].mem.disp
                    if d in taken:
                        pass
                    elif x.mnemonic == 'mov' and ops[0].size == 4 and ops[1].type == X.X86_OP_REG and \
                            reg(ops[1].reg) in entry:
                        st[('slot', d)] = before[x.address].get(reg(ops[1].reg))
                    else:
                        st[('slot', d)] = ('def', x.address)
                nxt = succ[x.address]
                if len(nxt) == 1 and nxt[0] not in leaders:
                    k = at[nxt[0]]
                    continue
                for t in nxt:
                    old = state_in.get(t)
                    if old is None:
                        state_in[t] = dict(st)
                        work.append(t)
                    else:
                        new = {r: (old[r] if old.get(r) == st.get(r) else ('phi', t, r)) for r in old}
                        new = {r: v for r, v in new.items() if v is not None}
                        if new != old:
                            state_in[t] = new
                            work.append(t)
                break
        self._flow[routine] = before
        return before

    def token(self, routine, va, register):
        f = self.flow(routine)
        if f is None or va not in f:
            return None
        return f[va].get(register)

    def insn(self, va):
        return next(self.md.disasm(self.native.raw(va, 16), va), None)

    # ---- proofs --------------------------------------------------------------------------------------------------
    def value(self, routine, va, register, v, depth=0):
        """(class, None) when register holds an instance of the proved class at va in routine, else (None, reason)."""
        capstone, X = _x86()
        if depth > MAX_DEPTH:
            return None, 'proof too deep'
        tok = self.token(routine, va, register)
        if tok is None:
            return None, 'routine %#x not analysable at %#x' % (routine, va)
        kind = v.get('kind')
        if kind == 'self':
            if tok != ('entry', 'eax'):
                return None, '%s at %#x is not the entry eax' % (register, va)
            cls, why = self.owner(routine, v.get('ownership') or {}, depth + 1)
            if why:
                return None, why
            if cls != v.get('class'):
                return None, 'routine owner %s differs from %s' % (cls, v.get('class'))
            return cls, None
        if kind == 'field':
            load = int(v['load'], 16)
            if tok != ('def', load):
                return None, '%s at %#x is not the load at %#x' % (register, va, load)
            x = self.insn(load)
            if x is None or x.mnemonic != 'mov' or len(x.operands) != 2 or x.operands[0].type != X.X86_OP_REG or \
                    x.operands[1].type != X.X86_OP_MEM or x.operands[1].size != 4:
                return None, 'load at %#x is not mov reg, dword ptr [base + offset]' % load
            m = x.operands[1].mem
            if not m.base or m.index or m.segment:
                return None, 'load at %#x is not [base + offset]' % load
            if m.disp != int(v['offset'], 16):
                return None, 'load offset differs'
            if self.routine_of(load) != routine:
                return None, 'load outside the routine'
            k, why = self.value(routine, load, self.md.reg_name(m.base), v.get('of') or {}, depth + 1)
            if why:
                return None, why
            if v['owner'] not in self.ancestors(k):
                return None, '%s is not %s or its descendant' % (k, v['owner'])
            c = self.field_class(v['owner'], m.disp)
            if c is None or c != v.get('class'):
                return None, 'field %s+%#x is not typed with class %s' % (v['owner'], m.disp, v.get('class'))
            return c, None
        if kind in ('constructor', 'getter'):
            call = int(v['call'], 16)
            if tok != ('call', call):
                return None, '%s at %#x is not the result of the call at %#x' % (register, va, call)
            x = self.insn(call)
            if x is None or x.mnemonic != 'call' or x.operands[0].type != X.X86_OP_IMM:
                return None, 'no direct call at %#x' % call
            target = x.operands[0].imm
            if kind == 'getter':
                c = self.getter_class(v.get('owner'), v.get('property'), target)
                if c is None or c != v.get('class'):
                    return None, 'call result of unknown type at %#x' % call
                return c, None
            if not self.constructor(target):
                return None, 'call at %#x is not a constructor' % call
            t_eax, t_edx = self.token(routine, call, 'eax'), self.token(routine, call, 'edx')
            if not (t_eax and t_eax[0] == 'def' and t_edx and t_edx[0] == 'def'):
                return None, 'class reference or dl not loaded in the routine'
            le, ld = self.insn(t_eax[1]), self.insn(t_edx[1])
            if ld is None or ld.mnemonic != 'mov' or ld.op_str != 'dl, 1':
                return None, 'dl is not set by mov dl, 1'
            if le is None or le.mnemonic != 'mov' or le.op_str.split(',')[0] != 'eax' or \
                    le.operands[1].type != X.X86_OP_MEM or le.operands[1].mem.base or le.operands[1].mem.index:
                return None, 'eax is not loaded from a class reference cell'
            vmt = self.native.u32(le.operands[1].mem.disp)
            c = self.byvmt.get(vmt)
            if c is None or c['name'] != v.get('class') or v.get('class') not in self.byname:
                return None, 'class reference cell does not hold %s' % v.get('class')
            return c['name'], None
        return None, 'unknown value kind %r' % kind

    def constructor(self, target):
        capstone, X = _x86()
        if not self.native.code(target):
            return False
        first = list(self.md.disasm(self.native.raw(target, 48), target))
        k = 0
        while k < len(first) and first[k].mnemonic == 'push' and first[k].operands[0].type == X.X86_OP_REG:
            k += 1
        seq = first[k:k + 4]
        return len(seq) == 4 and seq[0].mnemonic == 'test' and seq[0].op_str == 'dl, dl' and \
            seq[1].mnemonic == 'je' and seq[2].mnemonic == 'add' and seq[2].op_str == 'esp, -0x10' and \
            seq[3].mnemonic == 'call' and seq[3].operands[0].type == X.X86_OP_IMM and \
            seq[3].operands[0].imm == CLASS_CREATE

    def owner(self, routine, own, depth):
        """(class, None) when routine is proved a method of own['class'] (its entry eax an instance of it)."""
        kind, cls = own.get('kind'), own.get('class')
        if cls not in self.byname:
            return None, 'unknown or ambiguous class %r' % cls
        refs = sorted(self.refs.get(routine, ()))
        if kind == 'vmt':
            slot = int(own['slot'], 16)
            vmt = self.byname[cls]['vmt']
            if vmt + slot not in self.native.reloc or self.native.u32(vmt + slot) != routine:
                return None, '%s VMT slot %#x does not hold %#x' % (cls, slot, routine)
            for cell in refs:
                i = bisect.bisect_right(self.vmts, cell) - 1
                y = self.byvmt[self.vmts[i]] if i >= 0 else None
                if y is None or cell - y['vmt'] != slot or cls not in self.ancestors(y['name']):
                    return None, 'reference at %#x is not slot %#x of %s or a descendant' % (cell, slot, cls)
            return cls, None
        if kind == 'callers':
            if refs:
                return None, 'routine %#x is address-taken (relocated references %s)' % (
                    routine, [hex(r) for r in refs[:4]])
            calls = set()
            for pos, op in self.raw_branches().get(routine, ()):
                r = self.routine_of(pos)
                ins = self.instructions(r) if r is not None else None
                if ins is None:
                    return None, 'reference at %#x outside installed code' % pos
                x = next((y for y in ins if y.address == pos), None)
                if x is None:
                    continue  # not an instruction start inside decoded installed code: no reference
                if x.mnemonic != 'call':
                    return None, 'jump to the routine at %#x' % pos
                calls.add(pos)
            sites = {int(s['call'], 16): s for s in own.get('sites', ())}
            if set(sites) != calls:
                return None, 'call sites %s differ from the complete direct-caller set %s' % (
                    sorted(hex(s) for s in sites), sorted(hex(s) for s in calls))
            if not calls:
                return None, 'no caller'
            for site, s in sorted(sites.items()):
                r = self.routine_of(site)
                if s.get('routine') and int(s['routine'], 16) != r:
                    return None, 'call site %#x is not in routine %s' % (site, s['routine'])
                k, why = self.value(r, site, 'eax', s.get('value') or {}, depth + 1)
                if why:
                    return None, 'caller %#x: %s' % (site, why)
                if cls not in self.ancestors(k):
                    return None, 'caller %#x passes %s, not %s or its descendant' % (site, k, cls)
            return cls, None
        return None, 'unknown ownership kind %r' % kind


def foreign_access(ctx, subject, f, proof, hit_routines):
    """None when proof proves the access it cites (an instruction of hit_routines touching f's span) is to an object
    of a class unrelated to subject; else the reason."""
    capstone, X = _x86()
    va = int(proof['va'], 16)
    routine = ctx.routine_of(va)
    if routine is None or routine not in hit_routines or int(proof['routine'], 16) != routine:
        return 'access %#x: routine differs' % va
    x = ctx.insn(va)
    mem = [o for o in (x.operands if x else ()) if o.type == X.X86_OP_MEM]
    if len(mem) != 1 or not mem[0].mem.base or not f['offset'] <= mem[0].mem.disp < f['offset'] + f['size']:
        return 'access %#x: no memory operand inside the span' % va
    base = ctx.md.reg_name(mem[0].mem.base)
    if base != proof.get('base'):
        return 'access %#x: base register is %s' % (va, base)
    cls, why = ctx.value(routine, va, base, proof.get('value') or {})
    if why:
        return 'access %#x: %s' % (va, why)
    if not ctx.unrelated(subject, cls):
        return 'access %#x: %s is not unrelated to %s' % (va, cls, subject)
    return None


def foreign_filler_field(ctx, c, f, items, init, bodies, layout_accesses):
    """Field f (evidence 'foreign filler'): the filler form (simplest Integer / Word / Byte of the span of
    consecutive filler / foreign filler fields, named FUnknown<OFFSET>, outside every InitTable field) with the comment
    FOREIGN_COMMENT, whose accesses by `bodies` (own methods, unit routines, accessors) are all and exactly the
    recorded `foreign` proofs, each proved by foreign_access. None or the reason."""
    size = FILLER_TYPES.get(f['type'].lower())
    if size is None:
        return 'type %s is not Integer, Word or Byte' % f['type']
    if f['size'] != size or f['offset'] % size:
        return 'size or alignment inconsistent with %s' % f['type']
    if f['name'] != 'FUnknown%X' % f['offset']:
        return 'name is not FUnknown%X' % f['offset']
    if f.get('comment') != FOREIGN_COMMENT:
        return 'comment differs'
    if any(f['offset'] - 3 <= o < f['offset'] + size for o in init):
        return 'overlaps an InitTable field'
    i = items.index(f)
    end = i
    while end + 1 < len(items) and items[end + 1]['evidence'] in ('filler', 'foreign filler'):
        end += 1
    stop = items[end + 1]['offset'] if end + 1 < len(items) else c['instance_size']
    left = stop - f['offset']
    want = 4 if f['offset'] % 4 == 0 and left >= 4 else 2 if f['offset'] % 2 == 0 and left >= 2 else 1
    if size != want:
        return 'not the simplest field of the span (%d bytes expected)' % want
    hits = set(layout_accesses(ctx.native, bodies, ctx.accepted, f['offset'], size, ctx.md))
    proofs = f.get('foreign') or []
    if not hits:
        return 'no access: the plain filler applies'
    cited = [int(p['va'], 16) for p in proofs]
    if len(cited) != len(set(cited)) or set(cited) != hits:
        return 'proofs %s differ from the accesses %s' % (sorted(hex(h) for h in cited), sorted(hex(h) for h in hits))
    routines = {ctx.routine_of(h) for h in hits}
    for p in proofs:
        why = foreign_access(ctx, c['cls'], f, p, routines & set(bodies))
        if why:
            return why
    return None


def suggest(ctx, routine, va, register, depth=0):
    """A candidate `value` for register at va (searched, then verified with Context.value by the caller); None when
    no proof form fits. A search aid for declaration scripts; it is not itself evidence."""
    capstone, X = _x86()
    if depth > MAX_DEPTH:
        return None
    tok = ctx.token(routine, va, register)
    if not tok:
        return None
    if tok == ('entry', 'eax'):
        refs = sorted(ctx.refs.get(routine, ()))
        if refs:
            i = bisect.bisect_right(ctx.vmts, refs[0]) - 1
            if i < 0:
                return None
            y = ctx.byvmt[ctx.vmts[i]]
            slot = refs[0] - y['vmt']
            holders = []
            for cell in refs:
                j = bisect.bisect_right(ctx.vmts, cell) - 1
                holders.append(ctx.byvmt[ctx.vmts[j]]['name'])
            # the common class: the holder that is an ancestor of every holder
            for h in holders:
                if all(h in ctx.ancestors(o) for o in holders):
                    own = dict(kind='vmt', **{'class': h}, slot='0x%X' % slot)
                    if ctx.owner(routine, own, depth + 1)[1] is None:
                        return dict(kind='self', **{'class': h}, ownership=own)
            return None
        sites = []
        for pos, op in ctx.raw_branches().get(routine, ()):
            r = ctx.routine_of(pos)
            ins = ctx.instructions(r) if r is not None else None
            if ins is None:
                return None
            x = next((y for y in ins if y.address == pos), None)
            if x is None:
                continue
            if x.mnemonic != 'call':
                return None
            v = suggest(ctx, r, pos, 'eax', depth + 1)
            if v is None:
                return None
            k, why = ctx.value(r, pos, 'eax', v, depth + 1)
            if why:
                return None
            sites.append((k, dict(call='0x%X' % pos, routine='0x%X' % r, value=v)))
        if not sites:
            return None
        for k, _ in sites:
            if all(k in ctx.ancestors(o) for o, _ in sites):
                own = dict(kind='callers', **{'class': k}, sites=[s for _, s in sites])
                return dict(kind='self', **{'class': k}, ownership=own)
        return None
    if tok[0] == 'def':
        x = ctx.insn(tok[1])
        if x is not None and x.mnemonic == 'mov' and len(x.operands) == 2 and x.operands[1].type == X.X86_OP_MEM \
                and x.operands[1].size == 4 and x.operands[1].mem.base and not x.operands[1].mem.index:
            m = x.operands[1].mem
            of = suggest(ctx, routine, tok[1], ctx.md.reg_name(m.base), depth + 1)
            if of is None:
                return None
            k, why = ctx.value(routine, tok[1], ctx.md.reg_name(m.base), of, depth + 1)
            if why:
                return None
            for owner in ctx.ancestors(k):
                c = ctx.field_class(owner, m.disp)
                if c:
                    return dict(kind='field', load='0x%X' % tok[1], owner=owner, offset='0x%X' % m.disp,
                                **{'class': c}, of=of)
        return None
    if tok[0] == 'call':
        x = ctx.insn(tok[1])
        if x is None or x.operands[0].type != X.X86_OP_IMM:
            return None
        target = x.operands[0].imm
        if ctx.constructor(target):
            te = ctx.token(routine, tok[1], 'eax')
            if te and te[0] == 'def':
                le = ctx.insn(te[1])
                if le is not None and le.mnemonic == 'mov' and le.operands[1].type == X.X86_OP_MEM and \
                        not le.operands[1].mem.base and not le.operands[1].mem.index:
                    c = ctx.byvmt.get(ctx.native.u32(le.operands[1].mem.disp))
                    if c:
                        return dict(kind='constructor', call='0x%X' % tok[1], **{'class': c['name']})
        for c in ctx.byname.values():
            ti = ctx.native.u32(c['vmt'] - 60) if c['vmt'] else 0
            if not ti:
                continue
            for p in ctx.native.props(ti):
                if p[2] == target:
                    k = ctx.getter_class(c['name'], p[0], target)
                    if k:
                        return dict(kind='getter', call='0x%X' % tok[1], owner=c['name'], property=p[0],
                                    **{'class': k})
        return None
    return None
