"""Round 16: branch-aware lifter for procedures with forward branches (if / if-else / and / Exit).

Builds on gen_meth's symbolic values; emits structured Pascal. No loops; Result values not handled.
"""
import json, re, sys
from pathlib import Path
HERE = Path(__file__).parent
R = int(sys.argv[1]) if len(sys.argv) > 1 else 0
SRCFILE = sys.argv[2] if len(sys.argv) > 2 else 'C:/cossacks-deep/.local/run-8h/branchy.json'
sys.argv = sys.argv[:2]
import gen_meth as gm
from gen_meth import E, Fail, H, N, REG32, LOW, kind
from lits import lit, pas
import capstone
MD = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
NEG = {'je': '<>', 'jne': '=', 'jl': '>=', 'jge': '<', 'jg': '<=', 'jle': '>', 'jb': '>=', 'jae': '<', 'ja': '<=', 'jbe': '>'}
UNSIGNED = {'jb', 'jae', 'ja', 'jbe'}


def decode(x):
    out = []
    va = x['va']
    for a in x['asm']:
        out.append(a.strip())
    return out


class Lifter:
    def __init__(self, x):
        self.x = x
        code = bytes.fromhex(x['hex']) if 'hex' in x else None
        self.ins = [(i.address, i.mnemonic, i.op_str) for i in MD.disasm(code, x['va'])] if code else None
        self.calls, self.events_count = [], 0
        self.pending = []
        self.locals = []
        self.sp = {}

    # value parsing shares gen_meth semantics
    def val(self, op, regs):
        op = op.strip()
        if op in REG32 or op in LOW:
            v = regs.get(LOW.get(op, op))
            if v is None:
                raise Fail('undefined ' + op)
            if op in LOW and v.k in ('param', 'local'):
                v.byteparam = True
            return v
        m = re.fullmatch(r'(?:dword|byte|word) ptr \[ebp \+ (0x[0-9a-f]+|\d+)\]', op)
        if m and getattr(self, 'frame', False):
            off = N(m[1])
            if off < 8 or (off - 8) % 4 or (off - 8) // 4 >= self.nstack:
                raise Fail('stack operand')
            slot = (off - 8) // 4
            idx_ = slot if self.stdcall else self.nstack - 1 - slot
            key = ('sparam', idx_)
            if key not in self.sp:
                self.sp[key] = E('sparam', idx_)
            v = self.sp[key]
            if op.startswith('byte'):
                v.byteparam = True
            return v
        m = re.fullmatch(r'(?:dword|byte|word) ptr \[(e[a-z]{2})(?: \+ (0x[0-9a-f]+|\d+))?\]', op)
        if m:
            base = regs.get(m[1])
            if base is None:
                raise Fail('undefined base')
            base.used_as_obj = True
            w = 1 if op.startswith('byte') else 2 if op.startswith('word') else 4
            return E('field', base, N(m[2]) if m[2] else 0, w)
        m = re.fullmatch(r'(?:dword|byte) ptr \[(0x[0-9a-f]+)\]', op)
        if m and kind(N(m[1])) == 'G':
            return E('glob', N(m[1]))
        if m and kind(N(m[1])) == 'CLS' and op.startswith('dword'):
            return E('cls', N(m[1]))
        m = re.fullmatch(r'(0x[0-9a-f]+|-?\d+)', op)
        if m:
            v = N(m[1]) if not m[1].startswith('-') else int(m[1])
            if v > 0x400000 and kind(v) == 'LIT':
                return E('lit', v)
            if v > 0x400000 and kind(v) in ('CLS', 'CODE'):
                raise Fail('address immediate')
            return E('imm', v)
        raise Fail('operand ' + op)

    def consume(self, v):
        if v.k == 'ret' and v.a[0] in self.pending:
            self.pending.remove(v.a[0])
        if v.k in ('field', 'addr'):
            self.consume(v.a[0])
        if v.k == 'bin':
            self.consume(v.a[1]); self.consume(v.a[2])
        if v.k == 'un':
            self.consume(v.a[1])

    def run(self):
        ins = self.ins
        i = 0
        saved = []
        self.frame = False
        self.nstack = 0
        if len(ins) > 2 and ins[0][1:] == ('push', 'ebp') and ins[1][1:] == ('mov', 'ebp, esp'):
            self.frame = True; i = 2
            last = ins[-1]
            if last[1] != 'ret' or not last[2]:
                raise Fail('frame without stack params')
            self.nstack = N(last[2]) // 4
        while i < len(ins) and ins[i][1] == 'push' and ins[i][2] in ('ebx', 'esi', 'edi'):
            saved.append(ins[i][2]); i += 1
        # epilogue: pops + ret at the end; every ret must be preceded by the same pops (multiple exits)
        self.epi = set()
        j = len(ins) - 1
        if ins[j][1] != 'ret' or (ins[j][2] and not self.frame):
            raise Fail('ret')
        k = j
        while k - 1 >= i and ins[k - 1][1] == 'pop':
            k -= 1
        self.exit_addr = ins[k][0]
        self.end = ins[j][0] + 1
        self.saved = saved
        self.stdcall = self.frame and R in (4, 5, 7)
        regs = {} if self.stdcall else {'eax': E('self'), 'edx': E('param', 0), 'ecx': E('param', 1)}
        body, regs = self.block(i, k, regs, {'edx', 'ecx'} if R in (1, 3) else set())
        self.result = None
        if R in (6, 7):
            v = regs.get('eax')
            if v is None or any(st[0] == 'exit_if' for st in body):
                raise Fail('no result')
            self.consume(v)
            body.append(('result', v))
        return body, self.calls, self.pending, saved, dict(frame=self.frame, nstack=self.nstack, stdcall=self.stdcall, result=R in (6, 7))

    def idx_of(self, addr):
        for n, (a, _, _) in enumerate(self.ins):
            if a == addr:
                return n
        raise Fail('target not an instruction')

    def cond_of(self, cmp, jcc, regs):
        mn, ops = cmp
        if jcc not in NEG:
            raise Fail('jcc ' + jcc)
        a, b = [o.strip() for o in ops.split(',', 1)]
        if mn == 'test':
            if a != b:
                if re.fullmatch(r'0x[0-9a-f]+|\d+', b) and jcc in ('je', 'jne'):
                    lhs = self.val(a, regs); self.consume(lhs)
                    bit = N(b)
                    if bit & (bit - 1):
                        raise Fail('test mask')
                    lhs.setbits = True
                    return ('bit', lhs, bit.bit_length() - 1, jcc == 'je')
                raise Fail('test pair')
            v = self.val(a, regs); self.consume(v)
            if a in ('al', 'bl', 'cl', 'dl'):
                v.boolean = True
                return ('bool', v, jcc == 'jne')  # jump-if-true -> condition for THEN is negation
            return ('cmp', v, NEG[jcc], E('imm', 0), jcc in UNSIGNED)
        if mn == 'cmp':
            lhs = self.val(a, regs); rhs = self.val(b, regs)
            self.consume(lhs); self.consume(rhs)
            if lhs.k == 'field' and lhs.a[2] == 1 and rhs.k == 'imm' and rhs.a[0] == 0 and jcc in ('je', 'jne'):
                lhs.boolean = True
                return ('bool', lhs, jcc == 'jne')
            return ('cmp', lhs, NEG[jcc], rhs, jcc in UNSIGNED)
        raise Fail('cond ' + mn)

    def block(self, i, stop, regs, loaded):
        out = []
        pushes = []
        ins = self.ins
        while i < stop:
            addr, mn, ops = ins[i]
            # conditional forward branch
            if i + 1 < stop and mn in ('cmp', 'test') and ins[i + 1][1].startswith('j') and ins[i + 1][1] != 'jmp':
                jcc, tgt = ins[i + 1][1], ins[i + 1][2]
                if not re.fullmatch(r'0x[0-9a-f]+', tgt):
                    raise Fail('jcc target')
                t = N(tgt)
                cond = self.cond_of((mn, ops), jcc, regs)
                if t <= addr:
                    raise Fail('backward')
                if t == self.exit_addr or t >= self.end - 1 and t not in [a for a, _, _ in ins[:stop]]:
                    # if <cond> then Exit
                    out.append(('exit_if', cond))
                    i += 2
                    continue
                ti = self.idx_of(t)
                if ti > stop:
                    raise Fail('branch past block')
                # and-chain: following tests jumping to the same target
                conds = [cond]
                k = i + 2
                while k + 1 < ti and ins[k][1] in ('cmp', 'test') and ins[k + 1][1].startswith('j') and ins[k + 1][1] != 'jmp' \
                        and re.fullmatch(r'0x[0-9a-f]+', ins[k + 1][2]) and N(ins[k + 1][2]) == t:
                    conds.append(self.cond_of((ins[k][1], ins[k][2]), ins[k + 1][1], regs)); k += 2
                # else part?
                then_end = ti
                else_part = None
                if ti - 1 > k and ins[ti - 1][1] == 'jmp' and re.fullmatch(r'0x[0-9a-f]+', ins[ti - 1][2]):
                    e = N(ins[ti - 1][2])
                    if e > t and (e == self.exit_addr or e <= ins[stop - 1][0] + 1 or True):
                        ei = self.idx_of(e) if e != self.exit_addr else stop
                        if e == self.exit_addr:
                            ei = self.idx_of(e)
                        if ei <= stop:
                            then_end = ti - 1
                            else_part = (ti, ei)
                saved_regs = {r: regs[r] for r in ('ebx', 'esi', 'edi') if r in regs}
                then_stmts, r1 = self.block(k, then_end, dict(regs), set())
                stmt = ('if', conds, then_stmts, None)
                nxt = ti
                if else_part:
                    else_stmts, r2 = self.block(else_part[0], else_part[1], dict(regs), set())
                    stmt = ('if', conds, then_stmts, else_stmts)
                    nxt = else_part[1]
                for r in saved_regs:
                    if r1.get(r) is not saved_regs[r]:
                        raise Fail('callee-saved changed in branch')
                out.append(stmt)
                regs = {r: v for r, v in regs.items() if r in ('ebx', 'esi', 'edi')}
                i = nxt
                continue
            i += 1
            if mn == 'mov':
                dst, src = [o.strip() for o in ops.split(',', 1)]
                if dst in REG32 or dst in LOW:
                    r32 = LOW.get(dst, dst)
                    if src == 'dword ptr [eax]' and i < stop and re.fullmatch(r'call dword ptr \[' + dst + r'(?: \+ (0x[0-9a-f]+|\d+))?\]', f'{ins[i][1]} {ins[i][2]}'):
                        mm = re.fullmatch(r'call dword ptr \[' + dst + r'(?: \+ (0x[0-9a-f]+|\d+))?\]', f'{ins[i][1]} {ins[i][2]}'); i += 1
                        obj = regs['eax']; obj.used_as_obj = True
                        args = [regs.get(r) for r in ('edx', 'ecx') if r in loaded and r != r32 and regs.get(r) is not None]
                        for a in [obj] + args:
                            self.consume(a)
                        self.calls.append(dict(kind='virtual', obj=obj, slot=N(mm[1]) if mm[1] else 0, args=args))
                        ci = len(self.calls) - 1; self.pending.append(ci); out.append(('call', ci))
                        regs = {k2: v for k2, v in regs.items() if k2 not in ('eax', 'ecx', 'edx')}
                        regs['eax'] = E('ret', ci); self.calls[ci]['ret_e'] = regs['eax']; loaded = set()
                        continue
                    v = self.val(src, regs)
                    if r32 in ('ebx', 'esi', 'edi') and v.k in ('field', 'glob', 'ret') :
                        self.consume(v)
                        loc = E('local', f'L{len(self.locals)}'); self.locals.append(loc)
                        out.append(('store_local', loc, v))
                        v = loc
                    regs[r32] = v
                    if r32 in ('eax', 'edx', 'ecx'):
                        loaded.add(r32)
                    if dst in LOW and v.k == 'imm':
                        v.byte = True
                    continue
                m = re.fullmatch(r'(dword|byte|word) ptr \[(e[a-z]{2})(?: \+ (0x[0-9a-f]+|\d+))?\]', dst)
                if m:
                    base = regs.get(m[2])
                    if base is None:
                        raise Fail('store base')
                    base.used_as_obj = True
                    v = self.val(src, regs); self.consume(v)
                    fe = E('field', base, N(m[3]) if m[3] else 0, {'dword': 4, 'byte': 1, 'word': 2}[m[1]])
                    out.append(('store', fe, v))
                    if R in (2, 3) and v.k == 'param':
                        for rr, vv in list(regs.items()):
                            if vv is v:
                                regs[rr] = E('field', base, fe.a[1], fe.a[2])
                    continue
                m = re.fullmatch(r'(dword|byte) ptr \[(0x[0-9a-f]+)\]', dst)
                if m and kind(N(m[2])) == 'G':
                    v = self.val(src, regs); self.consume(v)
                    out.append(('gstore', N(m[2]), v, 4)); continue
                raise Fail('mov ' + ops)
            if mn == 'xor' and ops.split(',')[0].strip() == ops.split(',')[1].strip():
                a = ops.split(',')[0].strip()
                if a in REG32 or a in LOW:
                    r32 = LOW.get(a, a)
                    regs[r32] = E('imm', 0)
                    if r32 in ('eax', 'edx', 'ecx'):
                        loaded.add(r32)
                    continue
                raise Fail('xor')
            if mn in ('add', 'sub', 'and', 'or', 'imul', 'shl', 'shr', 'sar', 'inc', 'dec', 'neg', 'not') or (mn == 'xor' and len(ops.split(',')) == 2 and ops.split(',')[0].strip() != ops.split(',')[1].strip()):
                OPS = {'add': '+', 'sub': '-', 'and': 'and', 'or': 'or', 'xor': 'xor', 'imul': '*', 'shl': 'shl', 'shr': 'shr', 'sar': 'shr'}
                parts = [o.strip() for o in ops.split(',')]
                dst = parts[0]
                if mn in ('inc', 'dec', 'neg', 'not'):
                    rhs = E('imm', 1)
                    op = {'inc': '+', 'dec': '-'}.get(mn)
                else:
                    if len(parts) != 2:
                        raise Fail('arith form')
                    rhs = self.val(parts[1], regs); self.consume(rhs)
                    op = OPS[mn]
                if dst in REG32 or dst in LOW:
                    r32 = LOW.get(dst, dst)
                    cur = regs.get(r32)
                    if cur is None:
                        raise Fail('arith undefined')
                    if cur.k in ('self',) or cur.used_as_obj:
                        raise Fail('pointer arithmetic')
                    self.consume(cur)
                    regs[r32] = E('un', mn, cur) if mn in ('neg', 'not') else E('bin', op, cur, rhs)
                    if r32 in ('eax', 'edx', 'ecx'):
                        loaded.add(r32)
                    continue
                mm = re.fullmatch(r'(dword|byte|word) ptr \[(e[a-z]{2})(?: \+ (0x[0-9a-f]+|\d+))?\]', dst)
                if mm and mn not in ('neg', 'not'):
                    base = regs.get(mm[2])
                    if base is None:
                        raise Fail('rmw base')
                    base.used_as_obj = True
                    w = {'dword': 4, 'byte': 1, 'word': 2}[mm[1]]
                    fe = E('field', base, N(mm[3]) if mm[3] else 0, w)
                    cur = E('field', base, fe.a[1], w)
                    out.append(('store', fe, E('bin', op, cur, rhs)))
                    continue
                raise Fail('arith ' + mn)
            if mn == 'lea' and hasattr(self, 'slots') and re.fullmatch(r'e[a-z]{2}, \[ebp - (0x[0-9a-f]+|\d+)\]', ops):
                dst, src = [o.strip() for o in ops.split(',', 1)]
                off = N(re.search(r'- (0x[0-9a-f]+|\d+)', src)[1])
                if off not in self.slots:
                    raise Fail('lea slot')
                regs[dst] = E('addr', self.slots[off])
                if dst in ('eax', 'edx', 'ecx'):
                    loaded.add(dst)
                continue
            if mn == 'lea':
                dst, src = [o.strip() for o in ops.split(',', 1)]
                m = re.fullmatch(r'\[(e[a-z]{2})(?: \+ (0x[0-9a-f]+|\d+))?\]', src)
                if not m or regs.get(m[1]) is None:
                    raise Fail('lea')
                base = regs[m[1]]; base.used_as_obj = True
                regs[dst] = E('addr', E('field', base, N(m[2]) if m[2] else 0, 4))
                if dst in ('eax', 'edx', 'ecx'):
                    loaded.add(dst)
                continue
            if mn == 'push':
                pushes.append(self.val(ops, regs)); continue
            if mn == 'call':
                if not re.fullmatch(r'0x[0-9a-f]+', ops):
                    raise Fail('indirect call')
                t = N(ops)
                if t in (0x405454, 0x405400):
                    a = regs.get('eax')
                    if a is None or a.k != 'addr':
                        raise Fail('string target')
                    f = a.a[0]; f.string = True
                    v = regs.get('edx') if t == 0x405454 else E('empty')
                    if v is None:
                        raise Fail('string value')
                    v.string = True; self.consume(v); self.consume(f.a[0])
                    out.append(('store', f, v))
                    regs = {k2: v2 for k2, v2 in regs.items() if k2 not in ('eax', 'ecx', 'edx')}; loaded = set()
                    continue
                if t in (0x404574, 0x40493c, 0x404954, 0x4048ec, 0x404944):
                    raise Fail('runtime call')
                if pushes and not loaded:
                    args = list(reversed(pushes))
                    for a in args:
                        self.consume(a)
                    self.calls.append(dict(kind='stdcall', target=t, obj=None, args=args))
                elif regs.get('eax') is None or ('eax' not in loaded and getattr(self, 'stdcall', False) and regs.get('eax').k != 'ret'):
                    args = [regs[r] for r in ('edx', 'ecx') if r in loaded and regs.get(r) is not None]
                    for a in args:
                        self.consume(a)
                    self.calls.append(dict(kind='plain0', target=t, obj=None, args=args))
                else:
                    obj = regs.get('eax')
                    if obj is None:
                        raise Fail('no eax')
                    args = [regs[r] for r in ('edx', 'ecx') if r in loaded and regs.get(r) is not None]
                    if pushes:
                        if len(args) != 2:
                            for p_ in pushes:
                                p_.single = True
                        args += pushes
                    for a in [obj] + args:
                        self.consume(a)
                    self.calls.append(dict(kind='static', target=t, obj=obj, args=args))
                ci = len(self.calls) - 1; self.pending.append(ci); out.append(('call', ci))
                regs = {k2: v for k2, v in regs.items() if k2 not in ('eax', 'ecx', 'edx')}
                regs['eax'] = E('ret', ci); self.calls[ci]['ret_e'] = regs['eax']; loaded = set(); pushes = []
                continue
            if mn == 'jmp':
                raise Fail('stray jmp')
            raise Fail('insn ' + mn)
        return out, regs


def emit(x, lifted):
    """Reuse gen_meth.emit by flattening: it expects events; we render structured statements here."""
    body_tree, calls, pending, saved, fr = lifted
    # Build a flat event list for gen_meth.emit's declaration machinery, then splice structured body.
    flat = []

    def walk(t):
        for s in t:
            if s[0] == 'if':
                walk(s[2])
                if s[3]:
                    walk(s[3])
            elif s[0] != 'exit_if':
                flat.append(s)
    walk(body_tree)
    unit = gm.emit(x, (flat, calls, pending, saved), 0, structured=(body_tree, cond_text), frame=fr)
    return unit


def cond_text(c, expr):
    if c[0] == 'cmp':
        _, l, op, r, uns = c
        return f'{expr(l)} {op} {expr(r)}'
    if c[0] == 'bool':
        _, v, jump_if_true = c
        return f'not {expr(v)}' if jump_if_true else expr(v)
    if c[0] == 'bit':
        _, v, bit, jump_if_zero = c
        return f'({expr(v)} and {1 << bit}) <> 0' if jump_if_zero else f'({expr(v)} and {1 << bit}) = 0'
    raise Fail('cond')


if __name__ == '__main__':
    import collections
    src = json.loads(Path(SRCFILE).read_bytes())
    out, why = [], collections.Counter()
    for x in src:
        try:
            L = Lifter(x).run()
            out.append(emit(x, L))
        except Fail as e:
            why[str(e)[:28]] += 1
        except AssertionError:
            why['literal'] += 1
    (HERE / f'br{R}.json').write_text(json.dumps([o for o in out if o], indent=0))
    print(len(out), sum(o['size'] for o in out if o), why.most_common(10))
