"""Round 16: branch-aware lifter for procedures with forward branches (if / if-else / and / Exit).

Builds on gen_meth's symbolic values; emits structured Pascal. No loops; Result values not handled.
"""
import os
import json, re, sys
from pathlib import Path
HERE = Path(__file__).parent
R = int(sys.argv[1]) if len(sys.argv) > 1 else 0
SRCFILE = sys.argv[2] if len(sys.argv) > 2 else ''
sys.argv = sys.argv[:2]
import gen_meth as gm
from gen_meth import E, Fail, H, N, REG32, LOW, kind
from image import lit, pas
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


import fpu
import callee
CALLEE = os.environ.get('CALLEE', '1') == '1'


class Lifter(fpu.FPU):
    def __init__(self, x):
        self.x = x
        code = bytes.fromhex(x['hex']) if 'hex' in x else None
        self.ins = [tuple(t) for t in x['ins']] if 'ins' in x else [(i.address, i.mnemonic, i.op_str) for i in MD.disasm(code, x['va'])] if code else None
        if self.ins:
            self.ins = fpu.fold_compares(self.ins)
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
        m = re.fullmatch(r'(dword|byte) ptr \[esp(?: \+ (0x[0-9a-f]+|\d+))?\]', op)
        if m and getattr(self, 'espslots', None) is not None:
            return self.espslot(N(m[2]) if m[2] else 0, 1 if m[1] == 'byte' else 4)
        if op == 'esp' and ESPADDR and getattr(self, 'espslots', None) is not None:
            return E('addr', self.espslot(0))  # mov r, esp: the address of the esp local at offset 0
        m = re.fullmatch(r'(?:dword|byte|word) ptr \[(e[a-z]{2})(?: \+ (0x[0-9a-f]+|\d+))?\]', op)
        if m:
            base = regs.get(m[1])
            if base is None:
                raise Fail('undefined base')
            base.used_as_obj = True
            w = 1 if op.startswith('byte') else 2 if op.startswith('word') else 4
            return E('field', base, N(m[2]) if m[2] else 0, w)
        m = re.fullmatch(r'(dword|byte|word) ptr \[(e[a-z]{2}) \+ (e[a-z]{2})(?:\*([248]))?(?: \+ (0x[0-9a-f]+|\d+))?\]', op)
        if m and ARRAYS:
            w = {'dword': 4, 'word': 2, 'byte': 1}[m[1]]
            if int(m[4] or 1) != w:
                raise Fail('index scale')
            base, ix = regs.get(m[2]), regs.get(m[3])
            if base is None or ix is None:
                raise Fail('undefined index')
            if m[5]:
                # a static array field of an object: Obj.F<disp>[I] = [obj + index*w + disp]
                base.used_as_obj = True
                return E('index', base, ix, w, N(m[5]))
            return E('index', base, ix, w)
        m = re.fullmatch(r'(?:dword|byte) ptr \[(0x[0-9a-f]+)\]', op)
        if m and kind(N(m[1])) == 'G':
            g = E('glob', N(m[1]))
            if op.startswith('byte'):
                g.gw = 1
            return g
        if m and kind(N(m[1])) == 'CLS' and op.startswith('dword'):
            return E('cls', N(m[1]))
        if m and TCONST and kind(N(m[1])) == 'CODE':
            # a constant kept in the code section (a typed constant): read only, its bytes are the value
            from image import IMG, B
            a_ = N(m[1]); w_ = 1 if op.startswith('byte') else 4
            raw_ = bytes(IMG[a_ - B:a_ - B + w_])
            val_ = int.from_bytes(raw_, 'little')
            if w_ == 4 and val_ == a_ + 4:
                raise Fail('typeinfo cell')  # a TypeInfo pointer cell, not a constant
            e_ = E('tconst', a_, w_, val_)
            return e_
        m = re.fullmatch(r'(-?0x[0-9a-f]+|-?\d+)', op)
        if m:
            v = N(m[1]) if not m[1].startswith('-') else -N(m[1][1:])
            if v > 0x400000 and kind(v) == 'LIT':
                return E('lit', v)
            if v > 0x400000 and kind(v) in ('CLS', 'CODE'):
                if PROCADDR and v in routine_entries():
                    return E('procaddr', v)  # @Proc: the address of a routine (a callback argument)
                raise Fail('address immediate')
            return E('imm', v)
        raise Fail('operand ' + op)

    RC_LOAD = re.compile(r'(e[a-d]x), dword ptr \[(e[a-z]{2})(?: \+ (0x[0-9a-f]+|\d+))?\]')
    RC_STORE = re.compile(r'dword ptr \[(e[a-z]{2})(?: \+ (0x[0-9a-f]+|\d+))?\], (e[a-d]x)')

    def record_copy(self, i, stop, regs):
        """Two or more adjacent dword copies through one scratch register are one record assignment
        (Delphi copies a record of 8..16 bytes as mov r, [src]; mov [dst], r per dword)."""
        ins = self.ins; k = 0; first = None
        while i + 2 * k + 1 < stop:
            a, b = ins[i + 2 * k], ins[i + 2 * k + 1]
            ml = self.RC_LOAD.fullmatch(a[2]) if a[1] == 'mov' else None
            ms = self.RC_STORE.fullmatch(b[2]) if b[1] == 'mov' else None
            if not (ml and ms and ml[1] == ms[3] and ml[2] != ml[1] and ms[1] != ml[1]):
                break
            so, do = N(ml[3]) if ml[3] else 0, N(ms[2]) if ms[2] else 0
            if first is None:
                first = (ml[1], ml[2], ms[1], so, do)
            elif (ml[1], ml[2], ms[1], so, do) != (first[0], first[1], first[2], first[3] + 4 * k, first[4] + 4 * k):
                break
            k += 1
        if k < 2 or k > 4:
            return None
        r_, sb, db, so, do = first
        # the scratch register is dead after the copy unless a later instruction reads it first
        nxt = ins[i + 2 * k] if i + 2 * k < len(ins) else None
        if nxt is not None and re.search(r'' + r_ + r'', nxt[2]) and not nxt[2].startswith(r_ + ','):
            return None
        sbase, dbase = regs.get(sb), regs.get(db)
        if sbase is None or dbase is None:
            return None
        sbase.used_as_obj = True; dbase.used_as_obj = True
        w = 4 * k
        return E('field', dbase, do, w), E('field', sbase, so, w), i + 2 * k

    def movsd_copy(self, i, stop, regs):
        """A record copied with movsd: [push esi ; push edi ;] lea esi, [S + a] ; lea edi, [D + b] ;
        movsd * k [; pop edi ; pop esi] -- one record assignment D.Fb := S.Fa of 4k bytes (2 <= k <= 8)."""
        ins = self.ins
        t = lambda k: f'{ins[k][1]} {ins[k][2]}'.strip() if k < len(ins) else ''
        q = i
        wrapped = t(q) == 'push esi' and t(q + 1) == 'push edi'
        if wrapped:
            q += 2
        ms = re.fullmatch(r'lea esi, \[(e[a-z]{2})(?: \+ (0x[0-9a-f]+|\d+))?\]', t(q))
        md = re.fullmatch(r'lea edi, \[(e[a-z]{2})(?: \+ (0x[0-9a-f]+|\d+))?\]', t(q + 1))
        if not ms or not md:
            return None
        k = 0
        while q + 2 + k < stop and t(q + 2 + k) == 'movsd dword ptr es:[edi], dword ptr [esi]':
            k += 1
        if not 2 <= k <= 8:
            return None
        end = q + 2 + k
        if wrapped:
            if t(end) != 'pop edi' or t(end + 1) != 'pop esi':
                return None
            end += 2
        if ms[1] in ('esi', 'edi') or md[1] in ('esi', 'edi') and not wrapped:
            pass
        sb, db = regs.get(ms[1]), regs.get(md[1])
        if sb is None or db is None or ms[1] in ('esp',) or md[1] in ('esp',):
            return None
        sb.used_as_obj = True; db.used_as_obj = True
        w = 4 * k
        return E('field', db, N(md[2]) if md[2] else 0, w), E('field', sb, N(ms[2]) if ms[2] else 0, w), end

    def consume(self, v):
        if v.k == 'ret' and v.a[0] in self.pending:
            self.pending.remove(v.a[0])
        if v.k in ('field', 'addr'):
            self.consume(v.a[0])
        if v.k == 'bin':
            self.consume(v.a[1]); self.consume(v.a[2])
        if v.k == 'index':
            self.consume(v.a[0]); self.consume(v.a[1])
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
        while i < len(ins) and ins[i][1] == 'push' and (ins[i][2] in ('ebx', 'esi', 'edi') or (ins[i][2] == 'ebp' and not self.frame)):
            saved.append(ins[i][2]); i += 1
        # esp locals (frameless): push ecx * n or add esp, -N right after the saved registers
        nloc = 0
        if ESPLOC and not self.frame and any('[esp' in o for _, m_, o in ins if m_ not in ('push', 'pop')):
            while i < len(ins) and ins[i][1:] == ('push', 'ecx'):
                nloc += 1; i += 1
            ma = re.fullmatch(r'esp, (-?)(0x[0-9a-f]+|\d+)', ins[i][2]) if i < len(ins) and ins[i][1] == 'add' else None
            if ma and ma[1]:
                nloc += N(ma[2]) // 4; i += 1
            elif ma and N(ma[2]) >= 0x80000000:
                # a 32-bit negative immediate is printed unsigned (frames over 127 bytes)
                nloc += (0x100000000 - N(ma[2])) // 4; i += 1
            if nloc:
                self.espslots = {}; self.esp_size = 4 * nloc
        # epilogue: pops + ret at the end; every ret must be preceded by the same pops (multiple exits)
        self.epi = set()
        j = len(ins) - 1
        if ins[j][1] != 'ret' or (ins[j][2] and not self.frame):
            raise Fail('ret')
        k = j
        while k - 1 >= i and ins[k - 1][1] == 'pop':
            k -= 1
        if nloc:
            if j - k == len(saved):
                ma = re.fullmatch(r'esp, (0x[0-9a-f]+|\d+)', ins[k - 1][2]) if ins[k - 1][1] == 'add' else None
                if not ma or N(ma[1]) != 4 * nloc:
                    raise Fail('esp locals epilogue')
                k -= 1
            elif j - k != len(saved) + nloc:
                raise Fail('esp locals pops')
            mr = re.fullmatch(r'(eax|al), (dword|byte) ptr \[esp(?: \+ (0x[0-9a-f]+|\d+))?\]', ins[k - 1][2]) if ins[k - 1][1] == 'mov' else None
            if mr and R in (6, 7, 12):
                self.result_slot = self.espslot(N(mr[3]) if mr[3] else 0, 1 if mr[2] == 'byte' else 4, check=False)
                if mr[2] == 'byte':
                    self.result_slot.boolean = True
                k -= 1
        self.exit_addr = ins[k][0]
        self.end = ins[j][0] + 1
        self.saved = saved
        self.stdcall = self.frame and R in (4, 5, 7)
        self.isfunc = R in (6, 7, 12)
        regs = {} if (self.stdcall or R == 10) else {'eax': E('self'), 'edx': E('param', 0), 'ecx': E('param', 1)}
        if R in (11, 12):
            # a plain procedure or function (no Self): eax, edx and ecx are its first three parameters
            regs = {'eax': E('param', 0), 'edx': E('param', 1), 'ecx': E('param', 2)}
        if BYTEP:
            # a register parameter parked in ebx (the only callee-saved register with a byte part)
            # is a byte parameter (variant)
            for _, mn_, op_ in self.ins[:8]:
                mp_ = re.fullmatch(r'ebx, (edx|ecx)', op_) if mn_ == 'mov' else None
                if mp_ and regs.get(mp_[1]) is not None and regs[mp_[1]].k == 'param':
                    regs[mp_[1]].byteparam = True
                    break
        if R == 10 and self.frame:
            raise Fail('plain procedure with frame')
        body, regs = self.block(i, k, regs, {'edx', 'ecx'} if R in (1, 3) else set())
        self.result = None
        rtype = 'Integer'
        es = getattr(self, 'espslots', None) or {}
        for o, e in es.items():
            # an address-taken esp slot is a record or array reaching up to the next slot used
            if getattr(e, 'addrtaken', False):
                size = min([u for u in es if u > o], default=self.esp_size) - o
                if size > 4:
                    e.arrsize = size
        if getattr(self, 'result_slot', None) is not None:
            body = self.result_stores(body)
            if getattr(self.result_slot, 'boolean', False):
                rtype = 'Boolean'
        elif R in (6, 7, 12) and regs.get('eax') is None and len(self.__dict__.get('fst', [])) == 1:
            v = self.fst.pop(); self.consume(v)
            body.append(('result', v)); rtype = 'Double' if getattr(v, 'double', False) else 'Single'
        elif R in (6, 7, 12):
            v = regs.get('eax')
            li = getattr(self, 'last_if', None)
            if v is None and body and li and body[-1] is li[0] and li[2] is not None and li[1].get('eax') is not None and li[2].get('eax') is not None                     and not any(st[0] == 'exit_if' for st in body):
                for branch, rr in ((li[0][2], li[1]), (li[0][3], li[2])):
                    self.consume(rr['eax']); branch.append(('result', rr['eax']))
                rv = [li[1]['eax'], li[2]['eax']]
                if BYTERES and any(_bytefield(v_) for v_ in rv) and all(_bytefield(v_) or (v_.k == 'imm' and 0 <= v_.a[0] < 256) for v_ in rv):
                    rtype = 'Byte'
            elif (RESFIRST and v is None and body and body[0][0] == 'exit_if' and _cond_on(body[0][1], body[0][1][1])
                  and sum(st[0] == 'exit_if' for st in body) == 1 and li and body[-1] is li[0] and li[2] is not None
                  and li[1].get('eax') is not None and li[2].get('eax') is not None):
                # Result := X; if Result <> nil then Exit; ... (X stays in eax on the early exit)
                x_ = body[0][1][1]; rv_ = E('resv')
                self.consume(x_)
                body[0:1] = [('result', x_), ('exit_if', _cond_sub(body[0][1], x_, rv_))]
                for branch, rr in ((li[0][2], li[1]), (li[0][3], li[2])):
                    self.consume(rr['eax']); branch.append(('result', rr['eax']))
            elif (RESFIRST and v is None and body and li and body[-1] is li[0] and li[2] is None and len(li) > 3
                  and li[3] is not None and li[1].get('eax') is not None and body[-1][0] == 'if' and len(body[-1][1]) == 1
                  and _cond_on(body[-1][1][0], li[3]) and not any(st[0] == 'exit_if' for st in body)):
                # Result := X; if Result = nil then begin ...; Result := Y end (Result lives in eax)
                x_, st_ = li[3], body[-1]
                rv_ = E('resv'); rv_.resv_of = x_
                self.consume(x_); self.consume(li[1]['eax'])
                body[-1] = ('if', [_cond_sub(st_[1][0], x_, rv_)], st_[2] + [('result', li[1]['eax'])], None)
                body.insert(len(body) - 1, ('result', x_))
            elif (RESLOC and v is not None and v.k == 'local' and getattr(v, 'brloc', False)
                  and not any(st[0] == 'exit_if' for st in body) and _only_stored(body, v, self.calls)):
                # a branch local only assigned and returned at the end is Result itself
                self.result_slot = v
                body = self.result_stores(body)
            else:
                if v is None or any(st[0] == 'exit_if' for st in body):
                    raise Fail('no result')
                self.consume(v)
                body.append(('result', v))
                if BYTERES and _bytefield(v):
                    rtype = 'Byte'
        if BOOLRES and R in (6, 7, 12) and rtype == 'Integer':
            # results that are all 0/1 with at least one written as al: a Boolean function
            res = []

            def walk_(t_):
                for s_ in t_:
                    if s_[0] == 'result':
                        res.append(s_[1])
                    elif s_[0] == 'if':
                        walk_(s_[2]); walk_(s_[3] or [])
                    elif s_[0] == 'for':
                        walk_(s_[3])
                    elif s_[0] == 'case':
                        for _, a_ in s_[2]:
                            walk_(a_)
                        walk_(s_[3] or [])
            walk_(body)
            if res and all(v_.k == 'imm' and v_.a[0] in (0, 1) for v_ in res) and any(getattr(v_, 'byte', False) for v_ in res):
                for v_ in res:
                    v_.boolres = True
                rtype = 'Boolean'
            elif res and all(v_.k == 'cond' or (v_.k == 'imm' and v_.a[0] in (0, 1)) for v_ in res) and any(v_.k == 'cond' for v_ in res):
                for v_ in res:
                    if v_.k == 'imm':
                        v_.boolres = True
                rtype = 'Boolean'  # results computed by setCC are a Boolean function
            elif (BYTERES2 and res and any(_bytefield(v_) for v_ in res)
                  and all(_bytefield(v_) or (v_.k == 'imm' and 0 <= v_.a[0] < 256) for v_ in res)):
                rtype = 'Byte'  # byte fields (and small constants) returned on every path
        if R == 10:
            return body, self.calls, self.pending, saved, dict(frame=True, nstack=0, stdcall=False, plain=True, result=False)
        if self.__dict__.get('fst'):
            raise Fail('fpu left')
        if R in (11, 12):
            if self.frame:
                raise Fail('plain routine with frame')
            return body, self.calls, self.pending, saved, dict(frame=True, nstack=0, stdcall=False, plain=True, result=R == 12, rtype=rtype)
        return body, self.calls, self.pending, saved, dict(frame=self.frame, nstack=self.nstack, stdcall=self.stdcall, result=R in (6, 7, 12), rtype=rtype)

    def espslot(self, off, width=4, check=True):
        """A frameless stack local at [esp + off] (only while no argument push is pending)."""
        if check and (getattr(self, '_pushes', None) or getattr(self, 'saves', None)):
            # each pending argument push or saved value (push X ... pop R) moved esp down by 4:
            # [esp + off] is slot off - 4 * (pushes + saves)
            if not ESPPUSH:
                raise Fail('esp slot under pushes')
            off -= 4 * (len(getattr(self, '_pushes', None) or ()) + len(getattr(self, 'saves', None) or {}))
            if off < 0:
                raise Fail('esp slot under pushes')
        if off % 4 or off >= self.esp_size:
            raise Fail('esp slot offset')
        if off not in self.espslots:
            self.espslots[off] = E('local', f'S{off:X}')
            self.espslots[off].espmem = True  # a stack slot in the native code: memory, never a register
        e = self.espslots[off]
        if width == 1:
            e.byteparam = True
        return e

    def result_stores(self, body):
        """Stores to the Result slot are `Result := v`."""
        rs = getattr(self, 'result_slot', None)
        if rs is None:
            rs = getattr(self, 'result_e', None)
        out = []
        for st in body:
            if st[0] == 'store_local' and st[1] is rs:
                out.append(('result', st[2])); continue
            if st[0] == 'if':
                out.append(('if', st[1], self.result_stores(st[2]), self.result_stores(st[3]) if st[3] is not None else None)); continue
            if st[0] == 'for':
                out.append(('for', st[1], st[2], self.result_stores(st[3]))); continue
            if st[0] == 'try':
                out.append(('try', self.result_stores(st[1]), self.result_stores(st[2])) + tuple(st[3:])); continue
            if st[0] == 'case':
                out.append(('case', st[1], [(l_, self.result_stores(a_)) for l_, a_ in st[2]], self.result_stores(st[3]) if st[3] is not None else None)); continue
            out.append(st)
        return out

    def loop_at(self, i, stop, regs):
        """for I := 0 to HI do: [dec C] test C,C; jl SKIP; inc C; xor I,I; LOOP: body; inc I; dec C; jne LOOP; SKIP:"""
        ins = self.ins
        t = lambda k: f'{ins[k][1]} {ins[k][2]}'.strip() if k < len(ins) else ''
        k = i
        md = re.fullmatch(r'dec (ebx|esi|edi|ebp)', t(k))
        if DOWNTO and md and t(k + 1) == f'cmp {md[1]}, 0' and t(k + 2).startswith('jl '):
            # for I := X - 1 downto 0 do: the index is its own counter
            r_ = md[1]; body_from = k + 3; loop_addr = ins[body_from][0]
            j = next((q for q in range(body_from, stop) if t(q) == f'dec {r_}' and t(q + 1) == f'cmp {r_}, -1'
                      and t(q + 2) == f'jne {hex(loop_addr)}'), None)
            if j is not None and (ins[j + 3][0] if j + 3 < len(ins) else self.end) == N(t(k + 2).split()[1]):
                v = regs.get(r_)
                if v is None:
                    raise Fail('loop bound')
                self.consume(v)
                ivar = E('local', f'I{len(self.locals)}'); self.locals.append(ivar); ivar.loopvar = True; ivar.downto = True
                return ivar, E('bin', '-', v, E('imm', 1)), body_from, j, j + 3, r_, r_
        if MEMLOOP:
            # the count in a frame slot (registers short, e.g. inside a try): [dec R] test R,R; jl SKIP;
            # inc R; mov [ebp - N], R; xor I,I; LOOP: body; inc I; dec dword ptr [ebp - N]; jne LOOP
            q = k
            mm = re.fullmatch(r'dec (e[a-d]x|ebx|esi|edi)', t(q))
            if mm:
                q += 1
            mt = re.fullmatch(r'test (e[a-d]x|ebx|esi|edi), (e[a-d]x|ebx|esi|edi)', t(q))
            if mt and mt[1] == mt[2] and (not mm or mm[1] == mt[1]) and t(q + 1).startswith('jl ') and t(q + 2) == f'inc {mt[1]}':
                ms = re.fullmatch(r'mov dword ptr \[ebp - (0x[0-9a-f]+|\d+)\], ' + mt[1], t(q + 3))
                mx = re.fullmatch(r'xor (ebx|esi|edi|ebp), (ebx|esi|edi|ebp)', t(q + 4))
                if ms and mx and mx[1] == mx[2]:
                    slot, ireg = ms[1], mx[1]
                    body_from = q + 5; loop_addr = ins[body_from][0]
                    j = next((p for p in range(body_from, stop) if t(p) == f'inc {ireg}'
                              and re.fullmatch(r'dec dword ptr \[ebp - ' + slot + r'\]', t(p + 1)) and t(p + 2) == f'jne {hex(loop_addr)}'), None)
                    if j is not None and (ins[j + 3][0] if j + 3 < len(ins) else self.end) == N(t(q + 1).split()[1]):
                        v = regs.get(mt[1])
                        if v is None:
                            raise Fail('loop bound')
                        self.consume(v)
                        hi = E('bin', '-', v, E('imm', 1)) if mm else v
                        ivar = E('local', f'I{len(self.locals)}'); self.locals.append(ivar); ivar.loopvar = True
                        return ivar, hi, body_from, j, j + 3, None, ireg
        m = re.fullmatch(r'dec (ebx|esi|edi|ebp)', t(k))
        dec = bool(m)
        if dec:
            k += 1
        m2 = re.fullmatch(r'test (ebx|esi|edi|ebp), (ebx|esi|edi|ebp)', t(k))
        if not m2 or m2[1] != m2[2] or (dec and m2[1] != m[1]):
            return None
        creg = m2[1]
        if not t(k + 1).startswith('jl ') or t(k + 2) != f'inc {creg}':
            return None
        m3 = re.fullmatch(r'xor (ebx|esi|edi|ebp), (ebx|esi|edi|ebp)', t(k + 3))
        if not m3 and NOINDEX:
            # for I := .. do with I unused: no index register, the tail is `dec C ; jne LOOP`
            body_from = k + 3; loop_addr = ins[body_from][0]; skip = N(t(k + 1).split()[1])
            j = next((q for q in range(body_from, stop) if t(q) == f'dec {creg}' and t(q + 1) == f'jne {hex(loop_addr)}'), None)
            if j is None or (ins[j + 2][0] if j + 2 < len(ins) else self.end) != skip:
                return None
            v = regs.get(creg)
            if v is None:
                raise Fail('loop bound')
            self.consume(v)
            hi = E('bin', '-', v, E('imm', 1)) if dec else v
            ivar = E('local', f'I{len(self.locals)}'); self.locals.append(ivar); ivar.loopvar = True
            return ivar, hi, body_from, j, j + 2, creg, None
        if not m3 or m3[1] != m3[2] or m3[1] == creg:
            return None
        ireg = m3[1]
        skip = N(t(k + 1).split()[1])
        body_from = k + 4
        loop_addr = ins[body_from][0]
        j = next((q for q in range(body_from, stop) if t(q) == f'inc {ireg}' and t(q + 1) == f'dec {creg}'
                  and t(q + 2) == f'jne {hex(loop_addr)}'), None)
        if j is None:
            raise Fail('loop tail')
        nxt = j + 3
        if (ins[nxt][0] if nxt < len(ins) else self.end) != skip:
            raise Fail('loop skip')
        v = regs.get(creg)
        if v is None:
            raise Fail('loop bound')
        self.consume(v)
        hi = E('bin', '-', v, E('imm', 1)) if dec else v
        ivar = E('local', f'I{len(self.locals)}'); self.locals.append(ivar); ivar.loopvar = True
        return ivar, hi, body_from, j, nxt, creg, ireg

    CASE_STEP = re.compile(r'(?:sub (al|bl|cl|dl|eax|ebx|ecx|edx|esi|edi), (\d+|0x[0-9a-f]+)|dec (al|bl|cl|dl|eax|ebx|ecx|edx|esi|edi)|test (al|bl|cl|dl|eax|ebx|ecx|edx|esi|edi), (al|bl|cl|dl|eax|ebx|ecx|edx|esi|edi))')

    def case_at(self, i, stop, regs):
        """case V of: a linear chain of `test R,R | dec R | sub R,k` each followed by `je ARM`, then
        `jmp ELSE` or the else part. Returns (V, [(labels, start, end)], else (start, end) or None,
        join index) or None. Arms end with `jmp JOIN` (the last one may fall through)."""
        ins = self.ins
        t = lambda k: f'{ins[k][1]} {ins[k][2]}'.strip() if k < len(ins) else ''
        reg, cum, arms, j = None, 0, [], i
        while j + 1 < stop:
            m = self.CASE_STEP.fullmatch(t(j))
            if not m or not t(j + 1).startswith('je '):
                break
            r_ = m[1] or m[3] or m[4]
            if m[4] and m[4] != m[5]:
                break
            if reg is None:
                reg = r_
            elif r_ != reg:
                break
            cum += N(m[2]) if m[1] else 1 if m[3] else 0
            arms.append((cum, N(t(j + 1).split()[1])))
            j += 2
        if len(arms) < 2 or (reg in LOW and self.CASE_STEP is None):
            return None
        v = regs.get(LOW.get(reg, reg))
        if v is None:
            return None
        if t(j).startswith('jmp '):
            dflt = N(t(j).split()[1]); after = j + 1
        else:
            dflt = ins[j][0]; after = j
        exit_dflt = dflt == getattr(self, 'exit_addr', None) or dflt in getattr(self, 'exit_addrs', ()) or dflt >= self.end - 1
        starts = sorted({a for _, a in arms} | (set() if exit_dflt else {dflt}))
        try:
            idx = {a: self.idx_of(a) for a in starts}
        except Fail:
            return None
        if any(idx[a] < after or idx[a] > stop for a in starts):
            return None
        # the join: where the arms jump when they end
        joins = set()
        for n_, a in enumerate(starts):
            e = idx[starts[n_ + 1]] if n_ + 1 < len(starts) else None
            if e is not None and e > 0 and ins[e - 1][1] == 'jmp' and re.fullmatch(r'0x[0-9a-f]+', ins[e - 1][2]):
                joins.add(N(ins[e - 1][2]))
        if len(joins) > 1:
            return None
        if joins:
            jaddr = joins.pop()
            try:
                jidx = self.idx_of(jaddr)
            except Fail:
                return None
        else:
            jidx = stop
        if jidx > stop or any(idx[a] > jidx for a in starts):
            return None
        bodies = []
        for n_, a in enumerate(starts):
            e = idx[starts[n_ + 1]] if n_ + 1 < len(starts) else jidx
            labels = [c for c, x in arms if x == a]
            bodies.append((labels, idx[a], e))
        width = 1 if reg in LOW else 4
        els = 'exit' if exit_dflt else next(((s_, e_) for l_, s_, e_ in bodies if not l_ and s_ != jidx), None)
        return v, [b for b in bodies if b[0]], els, jidx, width

    def idx_of(self, addr):
        for n, (a, _, _) in enumerate(self.ins):
            if a == addr:
                return n
        raise Fail('target not an instruction')

    def try_except_at(self, i, stop):
        """try BODY except EXC end: `xor eax,eax; push ebp; push H; push fs:[eax]; mov fs:[eax],esp;
        BODY; xor eax,eax; pop edx; pop ecx; pop ecx; mov fs:[eax],edx; jmp AFTER;
        H: jmp @HandleAnyException; EXC; call @DoneExcept; AFTER:`. Returns indexes or None."""
        ins = self.ins
        t = lambda k: f'{ins[k][1]} {ins[k][2]}'.strip() if k < len(ins) else ''
        if t(i) != 'xor eax, eax' or t(i + 1) != 'push ebp' or not re.fullmatch(r'push 0x[0-9a-f]+', t(i + 2)) \
                or t(i + 3) != 'push dword ptr fs:[eax]' or t(i + 4) != 'mov dword ptr fs:[eax], esp':
            return None
        h = N(t(i + 2).split()[1])
        hi = next((q for q in range(i + 5, len(ins)) if ins[q][0] == h), None)
        if hi is None or t(hi) != 'jmp 0x404a68':
            return None
        lv = hi - 6
        if [t(q) for q in range(lv, lv + 5)] != ['xor eax, eax', 'pop edx', 'pop ecx', 'pop ecx', 'mov dword ptr fs:[eax], edx'] \
                or not t(lv + 5).startswith('jmp 0x'):
            raise Fail('try leave')
        after = N(t(lv + 5).split()[1])
        done = next((q for q in range(hi + 1, len(ins)) if t(q) == 'call 0x404dd0'), None)
        if done is None or done + 1 >= len(ins) or ins[done + 1][0] != after or done + 1 > stop:
            raise Fail('try except end')
        return lv, hi, done, done + 1

    def try_finally_at(self, i, stop):
        """An inner try BODY finally FIN end: `xor eax,eax; push ebp; push H; push fs:[eax];
        mov fs:[eax],esp; BODY; xor eax,eax; pop edx; pop ecx; pop ecx; mov fs:[eax],edx; push AFTER;
        FIN: ...; ret; H: jmp @HandleFinally; jmp FIN; AFTER:`. Returns (FIN, ret index, AFTER index)."""
        ins = self.ins
        t = lambda k: f'{ins[k][1]} {ins[k][2]}'.strip() if k < len(ins) else ''
        if t(i) != 'xor eax, eax' or t(i + 1) != 'push ebp' or not re.fullmatch(r'push 0x[0-9a-f]+', t(i + 2))                 or t(i + 3) != 'push dword ptr fs:[eax]' or t(i + 4) != 'mov dword ptr fs:[eax], esp':
            return None
        h = N(t(i + 2).split()[1])
        hi = next((q for q in range(i + 5, min(len(ins), stop + 3)) if ins[q][0] == h), None)
        if hi is None or t(hi) != 'jmp 0x404d1c' or not t(hi + 1).startswith('jmp 0x') or t(hi - 1) != 'ret':
            return None
        fin = N(t(hi + 1).split()[1])
        fi = next((q for q in range(i + 5, hi) if ins[q][0] == fin), None)
        if fi is None or fi < 6 or [t(q) for q in range(fi - 6, fi - 1)] != ['xor eax, eax', 'pop edx', 'pop ecx', 'pop ecx', 'mov dword ptr fs:[eax], edx']:
            return None
        if not re.fullmatch(r'push 0x[0-9a-f]+', t(fi - 1)):
            return None
        after = N(t(fi - 1).split()[1])
        if hi + 2 >= len(ins) or ins[hi + 2][0] != after or hi + 2 > stop:
            raise Fail('inner finally continuation')
        return fi, hi - 1, hi + 2

    def seg_end(self, q, stop):
        """End of the straight-line code at q that only loads registers or calls: the operands of
        the next test in a short-circuit chain."""
        ins, s = self.ins, q
        while s < stop and s - q < 16:
            m_, o_ = ins[s][1], ins[s][2]
            if m_ == 'call' and re.fullmatch(r'0x[0-9a-f]+', o_):
                s += 1; continue
            if m_ in ('mov', 'movzx', 'movsx', 'lea') and o_.split(',')[0].strip() in (REG32 | set(LOW)) \
                    and o_.split(',')[0].strip() not in ('esp', 'ebp', 'ebx', 'esi', 'edi'):
                s += 1; continue
            break
        return s

    def or_chain(self, i, stop, t):
        """Indexes of the compare instructions of `if A or B ...`: compares at i, i+2, ... whose jumps
        all go to t, then one compare whose jump goes past THEN, where t is the instruction right after
        that last jump. Returns (compare indexes, skip target) or None."""
        ins = self.ins
        q, idx = i, []
        while q + 1 < stop and ins[q][1] in ('cmp', 'test', 'fcmp') and ins[q + 1][1].startswith('j') and ins[q + 1][1] != 'jmp' \
                and re.fullmatch(r'0x[0-9a-f]+', ins[q + 1][2]):
            idx.append(q)
            tq = N(ins[q + 1][2])
            if tq != t:
                if len(idx) >= 2 and q + 2 < len(ins) and ins[q + 2][0] == t and tq > t:
                    return idx, tq
                return None
            q += 2
            if ANDLOADS:
                q = self.seg_end(q, stop)
        return None

    def cond_of(self, cmp, jcc, regs):
        mn, ops = cmp
        if jcc not in NEG:
            raise Fail('jcc ' + jcc)
        if mn == 'fcmp':
            # fcomp M / fcompp; fnstsw ax; sahf: compare st(0) with M (or st(1)); eax is clobbered
            kind_, op = ops.split('|')
            fst = self.__dict__.setdefault('fst', [])
            if not fst:
                raise Fail('fcmp empty')
            lhs = fst.pop()
            if kind_ == 'fcompp':
                if not fst:
                    raise Fail('fcompp empty')
                rhs = fst.pop()
            else:
                rhs = self.fmem(op, regs, integer=kind_ == 'ficomp')
            regs.pop('eax', None)
            return ('cmp', lhs, NEG[jcc], rhs, False)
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
            self._pushes = pushes
            rc = self.record_copy(i, stop, regs) if RECCOPY else None
            if not rc and MOVSD:
                rc = self.movsd_copy(i, stop, regs)
            if rc:
                dst_e, src_e, i = rc
                self.consume(src_e)
                out.append(('store', dst_e, src_e))
                continue
            cs = self.case_at(i, stop, regs) if CASE else None
            if cs:
                v, arms, els, jidx, width = cs
                self.consume(v)
                if width == 1 and v.k in ('param', 'local', 'sparam'):
                    v.byteparam = True
                saved_regs = {r: regs[r] for r in ('ebx', 'esi', 'edi', 'ebp') if r in regs}
                outer_ends = getattr(self, '_ends', frozenset())
                self._ends = frozenset([ins[jidx][0]]) if jidx < len(ins) else frozenset()
                arms_out = []
                for labels, s_, e_ in arms + ([((), els[0], els[1])] if els and els != 'exit' else []):
                    st_, r_ = self.block(s_, e_, dict(regs), set())
                    if any(r_.get(r) is not saved_regs[r] for r in saved_regs):
                        raise Fail('callee-saved changed in case')
                    arms_out.append((labels, st_))
                self._ends = outer_ends
                els_out = [('exit',)] if els == 'exit' else arms_out.pop()[1] if els else None
                out.append(('case', v, arms_out, els_out))
                regs = {r: v_ for r, v_ in regs.items() if r in ('ebx', 'esi', 'edi', 'ebp')}
                loaded = set()
                i = jidx
                continue
            lp = self.loop_at(i, stop, regs)
            if lp:
                ivar, hi, body_from, tail_at, nxt, creg, ireg = lp
                if (FORINL and getattr(ivar, 'downto', False) and hi.k == 'bin' and hi.a[1].k == 'local'
                        and getattr(hi.a[1], 'alias', None) is not None and out and out[-1][0] == 'store_local' and out[-1][1] is hi.a[1]
                        and creg == ireg):
                    # `L := Count; for I := L - 1 downto 0`: the bound register becomes the index, so the
                    # source had no local (`for I := Obj.Count - 1 downto 0`)
                    out.pop(); hi = E('bin', '-', hi.a[1].alias, hi.a[2])
                inner = {r: v for r, v in regs.items() if r in ('ebx', 'esi', 'edi', 'ebp') and r not in (creg, ireg)}
                if ireg is not None:
                    inner[ireg] = ivar
                outer_exit = getattr(self, 'loop_exit', None)
                self.loop_exit = ins[nxt][0] if nxt < len(ins) else self.end
                outer_ends = getattr(self, '_ends', frozenset()); self._ends = frozenset()
                lbody, r1 = self.block(body_from, tail_at, dict(inner), set())
                self._ends = outer_ends
                self.loop_exit = outer_exit
                for r in inner:
                    if r1.get(r) is not inner[r]:
                        raise Fail('callee-saved changed in loop')
                out.append(('for', ivar, hi, lbody))
                regs = {r: v for r, v in regs.items() if r in ('ebx', 'esi', 'edi', 'ebp') and r not in (creg, ireg)}
                loaded = set()
                i = nxt
                continue
            tf = self.try_finally_at(i, stop) if TRYFIN else None
            if tf:
                fin_from, fin_to, after_at = tf
                saved_regs = {r: regs[r] for r in ('ebx', 'esi', 'edi') if r in regs}
                outer_ends = getattr(self, '_ends', frozenset()); self._ends = frozenset()
                tbody, r1 = self.block(i + 5, fin_from - 6, dict(regs), set())
                fbody, r2 = self.block(fin_from, fin_to, dict(saved_regs), set())
                self._ends = outer_ends
                for r in saved_regs:
                    if r1.get(r) is not saved_regs[r] or r2.get(r) is not saved_regs[r]:
                        raise Fail('callee-saved changed in try')
                if not fbody:
                    raise Fail('empty finally')
                out.append(('try', tbody, fbody))
                regs = dict(saved_regs); loaded = set(); pushes = []
                i = after_at
                continue
            te = self.try_except_at(i, stop) if TRYEXC else None
            if te:
                body_to, h_at, done_at, after_at = te
                saved_regs = {r: regs[r] for r in ('ebx', 'esi', 'edi') if r in regs}
                outer_ends = getattr(self, '_ends', frozenset()); self._ends = frozenset()
                tbody, r1 = self.block(i + 5, body_to, dict(regs), set())
                ebody, r2 = self.block(h_at + 1, done_at, dict(saved_regs), set())
                self._ends = outer_ends
                for r in saved_regs:
                    if r1.get(r) is not saved_regs[r] or r2.get(r) is not saved_regs[r]:
                        raise Fail('callee-saved changed in try')
                out.append(('try', tbody, ebody, 'except'))
                regs = dict(saved_regs); loaded = set(); pushes = []
                i = after_at
                continue
            if mn == 'jmp' and re.fullmatch(r'0x[0-9a-f]+', ops) and getattr(self, 'loop_exit', None) == N(ops):
                out.append(('break',)); i += 1
                continue
            # conditional forward branch
            if i + 1 < stop and mn in ('cmp', 'test', 'fcmp') and ins[i + 1][1].startswith('j') and ins[i + 1][1] != 'jmp':
                jcc, tgt = ins[i + 1][1], ins[i + 1][2]
                if not re.fullmatch(r'0x[0-9a-f]+', tgt):
                    raise Fail('jcc target')
                t = N(tgt)
                orc = self.or_chain(i, stop, t) if ORCOND else None
                if orc:
                    # if A or B then: earlier tests jump into THEN when true, the last one skips it
                    parts, prev = [], i
                    for q in orc[0]:
                        if q > prev:
                            # straight-line code between two tests computes the next operand
                            seg, regs = self.block(prev, q, regs, set())
                            out.extend(seg)
                        c_ = self.cond_of((ins[q][1], ins[q][2]), ins[q + 1][1], regs)
                        parts.append(c_ if q == orc[0][-1] else gm.invc(c_))
                        prev = q + 2
                    cond = ('or', parts); t = orc[1]; after = q + 2
                else:
                    cond = self.cond_of((mn, ops), jcc, regs); after = i + 2
                if LOOPBRK and t == getattr(self, 'loop_exit', None) and t > addr:
                    out.append(('if', [cond], [('break',)], None))  # a test leaving the loop: if ... then Break
                    regs = {r: v for r, v in regs.items() if r in ('ebx', 'esi', 'edi', 'ebp')}
                    i = after
                    continue
                if t <= addr:
                    raise Fail('backward')
                if t == self.exit_addr or t in getattr(self, 'exit_addrs', ()) or t >= self.end - 1 and t not in [a for a, _, _ in ins[:stop]]:
                    # if <cond> then Exit
                    out.append(('exit_if', cond))
                    i = after
                    continue
                ends = getattr(self, '_ends', frozenset())
                if THREAD and t in ends and (stop >= len(ins) or t != ins[stop][0]) and not any(ins[q][0] == t for q in range(i, stop)):
                    ti = stop  # the optimizer threaded a jump to the end of this block on to the enclosing join
                else:
                    ti = self.idx_of(t)
                if ti > stop:
                    self.fail_at = (addr, t, ins[stop - 1][0] if stop else None)
                    raise Fail('branch past block')
                # and-chain: following tests jumping to the same target
                conds = [cond]
                k = after
                while True:
                    # pure loads into eax/edx/ecx may prepare the next test: (A) and (B.F > C)
                    k2 = self.seg_end(k, ti) if ANDLOADS else k
                    if not (k2 + 1 < ti and ins[k2][1] in ('cmp', 'test', 'fcmp') and ins[k2 + 1][1].startswith('j') and ins[k2 + 1][1] != 'jmp'
                            and re.fullmatch(r'0x[0-9a-f]+', ins[k2 + 1][2]) and N(ins[k2 + 1][2]) == t):
                        break
                    if k2 > k:
                        seg, regs = self.block(k, k2, regs, set())
                        out.extend(seg)
                    conds.append(self.cond_of((ins[k2][1], ins[k2][2]), ins[k2 + 1][1], regs)); k = k2 + 2
                # else part?
                then_end = ti
                else_part = None
                if ti - 1 > k and ins[ti - 1][1] == 'jmp' and re.fullmatch(r'0x[0-9a-f]+', ins[ti - 1][2]) and ti < stop                         and not (RESEXIT and getattr(self, 'isfunc', False) and N(ins[ti - 1][2]) == self.exit_addr
                                 and self.idx_of(self.exit_addr) > stop):
                    e = N(ins[ti - 1][2])
                    if e > t:
                        if THREAD and e in getattr(self, '_ends', frozenset()) and not any(ins[q][0] == e for q in range(ti, stop)):
                            ei = stop
                        else:
                            ei = self.idx_of(e)
                        if ei <= stop:
                            then_end = ti - 1
                            else_part = (ti, ei)
                saved_regs = {r: regs[r] for r in ('ebx', 'esi', 'edi', 'ebp') if r in regs}
                outer_ends = getattr(self, '_ends', frozenset())
                nxt = else_part[1] if else_part else ti
                join = (frozenset([ins[nxt][0]]) if nxt < len(ins) else frozenset()) | (outer_ends if nxt == stop else frozenset())
                self._ends = join | (frozenset([ins[ti][0]]) if not else_part and ti < len(ins) else frozenset())
                self._depth = getattr(self, '_depth', 0) + 1
                self.__dict__.setdefault('_brlive', []).append(set(saved_regs))
                then_stmts, r1 = self.block(k, then_end, dict(regs), set())
                stmt = ('if', conds, then_stmts, None)
                r2 = None
                if else_part:
                    self._ends = join
                    else_stmts, r2 = self.block(else_part[0], else_part[1], dict(regs), set())
                    stmt = ('if', conds, then_stmts, else_stmts)
                self._depth -= 1
                self._brlive.pop()
                self._ends = outer_ends
                merged = {}
                for r in saved_regs:
                    a_, b_ = r1.get(r), (r2.get(r) if r2 is not None else saved_regs[r])
                    if a_ is saved_regs[r] and b_ is saved_regs[r]:
                        continue
                    # a local assigned in a branch: L := old before the if, L := new inside (BRLOC)
                    locs_ = {id(x): x for x in (a_, b_) if x is not saved_regs[r]}
                    if BRLOC and len(locs_) == 1:
                        loc_ = next(iter(locs_.values()))
                        if loc_ is not None and loc_.k == 'local' and getattr(loc_, 'brloc', False):
                            self.consume(saved_regs[r])
                            zp_ = self.__dict__.get('_zpos', {}).get(id(saved_regs[r]))
                            if ZEROPOS and zp_ is not None and zp_[0] == id(out) and zp_[1] <= len(out):
                                out.insert(zp_[1], ('store_local', loc_, saved_regs[r]))  # at the zeroing, not at the if
                            else:
                                out.append(('store_local', loc_, saved_regs[r]))
                            merged[r] = loc_
                            continue
                    raise Fail('callee-saved changed in branch')
                if BRMERGE and else_part and r2 is not None:
                    # a register not live before the if but set in both arms: one local, stored in each arm
                    for r in ('ebx', 'esi', 'edi'):
                        if r in saved_regs or r1.get(r) is None or r2.get(r) is None or r1.get(r) is r2.get(r):
                            continue
                        a_, b_ = r1[r], r2[r]
                        loc_ = a_ if a_.k == 'local' and not getattr(a_, 'loopvar', False) else b_ if b_.k == 'local' and not getattr(b_, 'loopvar', False) else None
                        if loc_ is None:
                            loc_ = E('local', f'L{len(self.locals)}'); self.locals.append(loc_)
                        for side, val in ((stmt[2], a_), (stmt[3], b_)):
                            if val is not loc_:
                                self.consume(val); side.append(('store_local', loc_, val))
                        merged[r] = loc_
                out.append(stmt)
                self.last_if = (stmt, r1, r2 if else_part else None, regs.get('eax'))
                regs = {r: v for r, v in regs.items() if r in ('ebx', 'esi', 'edi', 'ebp')}
                regs.update(merged)
                i = nxt
                continue
            i += 1
            if (SETCC and mn in ('cmp', 'test') and i < stop and ins[i][1].startswith('set') and ins[i][1] != 'set'
                    and ins[i][2] in ('al', 'bl', 'cl', 'dl')):
                # a Boolean expression: cmp/test then setCC r8 (the value is the condition)
                cc = ins[i][1][3:]
                cond = gm.invc(self.cond_of((mn, ops), 'j' + cc, regs))
                v = E('cond', cond); v.boolean = True
                r8 = ins[i][2]; regs[LOW.get(r8, r8)] = v
                if LOW.get(r8, r8) in ('eax', 'edx', 'ecx'):
                    loaded.add(LOW.get(r8, r8))
                i += 1
                continue
            if mn == 'pop' and INLINE_EPI and not self.frame and not getattr(self, 'espslots', None):
                # an inline copy of the epilogue (pops of the saved registers, ret) ends a path: Exit
                tail = [f'{m_} {o_}'.strip() for _, m_, o_ in ins[i - 1:i - 1 + len(self.saved) + 1]]
                if tail == [f'pop {r_}' for r_ in reversed(self.saved)] + [f'{ins[-1][1]} {ins[-1][2]}'.strip()]:
                    if R in (6, 7, 12):
                        v = regs.get('eax')
                        if v is None:
                            raise Fail('inline exit without result')
                        self.consume(v); out.append(('result', v))
                    out.append(('exit',))
                    i = i - 1 + len(tail)
                    continue
            if mn == 'ret' and not ops and INLINE_EPI and not self.frame and not self.saved and not getattr(self, 'espslots', None):
                # with nothing to restore, an inline epilogue is a bare ret: Exit
                if self.isfunc:
                    v = regs.get('eax')
                    if v is None:
                        raise Fail('inline exit without result')
                    self.consume(v); out.append(('result', v))
                out.append(('exit',))
                continue
            if (mn.startswith('f') and mn != 'fcmp') or mn == 'wait':
                i = self.fpu_step(mn, ops, regs, out, pushes, ins, i, stop)
                continue
            if mn == 'add' and ops in ('esp, -4', 'esp, -8', 'esp, -0xc'):
                ni = self.fpu_push(ops, ins, i, stop, pushes)
                if ni is not None:
                    i = ni
                    continue
            mz = re.fullmatch(r'(eax|edx|ecx), ax', ops) if mn == 'movzx' and WORDRES else None
            if mz and regs.get('eax') is not None and regs['eax'].k == 'ret':
                # a Word function result zero-extended where it is used as an Integer
                v = regs['eax']; v.wordres = True
                calls_ci = v.a[0]
                self.calls[calls_ci]['wordres'] = True
                regs[mz[1]] = v
                if mz[1] in ('eax', 'edx', 'ecx'):
                    loaded.add(mz[1])
                continue
            if mn == 'mov' and WORDARG and re.fullmatch(r'(ax|cx|dx), (0x[0-9a-f]+|\d+)', ops):
                # a Word argument: mov dx, imm
                r16, imm_ = [o.strip() for o in ops.split(',', 1)]
                v = E('imm', N(imm_)); v.word = True
                regs['e' + r16] = v; loaded.add('e' + r16)
                continue
            if mn == 'mov':
                dst, src = [o.strip() for o in ops.split(',', 1)]
                if dst in REG32 or dst in LOW:
                    r32 = LOW.get(dst, dst)
                    if src == 'dword ptr [eax]' and i < stop and f'{ins[i][1]} {ins[i][2]}' == f'call dword ptr [{dst} - 4]':
                        i += 1
                        obj = regs.get('eax')
                        flag = regs.get('edx')
                        if obj is None or flag is None or flag.k != 'imm' or flag.a[0] != 1 or 'edx' not in loaded:
                            raise Fail('destructor call')
                        obj.used_as_obj = True
                        self.consume(obj)
                        self.calls.append(dict(kind='destroy', obj=obj, args=[]))
                        ci = len(self.calls) - 1; out.append(('call', ci)); self.pending.append(ci)
                        regs = {k2: v for k2, v in regs.items() if k2 not in ('eax', 'ecx', 'edx')}
                        loaded = set()
                        continue
                    if src == 'dword ptr [eax]' and i < stop and re.fullmatch(r'call dword ptr \[' + dst + r'(?: \+ (0x[0-9a-f]+|\d+))?\]', f'{ins[i][1]} {ins[i][2]}'):
                        mm = re.fullmatch(r'call dword ptr \[' + dst + r'(?: \+ (0x[0-9a-f]+|\d+))?\]', f'{ins[i][1]} {ins[i][2]}'); i += 1
                        obj = regs.get('eax')
                        if obj is None:
                            raise Fail('undefined eax')
                        obj.used_as_obj = True
                        args = [regs.get(r) for r in ('edx', 'ecx') if r in loaded and r != r32 and regs.get(r) is not None]
                        if VMTREG and r32 == 'ecx' and 'edx' not in loaded and regs.get('edx') is not None:
                            # Delphi loads the VMT into edx unless edx holds an argument: a VMT in ecx
                            # means the value already in edx (here one passed through) is the first argument
                            args = [regs['edx']] + args
                        for a in [obj] + args:
                            self.consume(a)
                        self.calls.append(dict(kind='virtual', obj=obj, slot=N(mm[1]) if mm[1] else 0, args=args))
                        ci = len(self.calls) - 1; self.pending.append(ci); out.append(('call', ci))
                        regs = {k2: v for k2, v in regs.items() if k2 not in ('eax', 'ecx', 'edx')}
                        regs['eax'] = E('ret', ci); self.calls[ci]['ret_e'] = regs['eax']; loaded = set()
                        continue
                    v = self.val(src, regs)
                    copy_ = REGCOPY and r32 in ('ebx', 'esi', 'edi', 'ebp') and src in ('ebx', 'esi', 'edi', 'ebp') and v.k in ('param', 'local')
                    brloc_ = (BRLOC and getattr(self, '_brlive', None) and r32 in self._brlive[-1] and r32 in ('ebx', 'esi', 'edi')
                              and v.k in ('param', 'sparam', 'imm', 'local', 'bin', 'self', 'addr'))
                    if brloc_ and r32 in getattr(self, 'reglocals', {}) and getattr(self.reglocals[r32], 'brloc', False):
                        loc = self.reglocals[r32]; self.consume(v); out.append(('store_local', loc, v)); regs[r32] = loc
                        continue
                    if brloc_:
                        self.consume(v)
                        loc = E('local', f'L{len(self.locals)}'); self.locals.append(loc); loc.brloc = True
                        self.__dict__.setdefault('reglocals', {})[r32] = loc
                        out.append(('store_local', loc, v)); regs[r32] = loc
                        continue
                    if r32 in ('ebx', 'esi', 'edi', 'ebp') and (v.k in ('field', 'glob', 'ret') or copy_):
                        self.consume(v)
                        inbr = BRLOC and getattr(self, '_brlive', None) and r32 in self._brlive[-1] and r32 != 'ebp'
                        if REUSE and r32 in getattr(self, 'reglocals', {}):
                            loc = self.reglocals[r32]; loc.reused = True
                        elif inbr:
                            # assigned inside a branch while live before it: a branch local (merged after the if)
                            loc = E('local', f'L{len(self.locals)}'); self.locals.append(loc); loc.brloc = True
                            self.__dict__.setdefault('reglocals', {})[r32] = loc
                        else:
                            loc = E('local', f'L{len(self.locals)}'); self.locals.append(loc); loc.alias = v
                            self.__dict__.setdefault('reglocals', {})[r32] = loc
                        out.append(('store_local', loc, v))
                        v = loc
                    regs[r32] = v
                    if r32 in ('eax', 'edx', 'ecx'):
                        loaded.add(r32)
                    if dst in LOW and v.k == 'imm':
                        v.byte = True
                    continue
                me = re.fullmatch(r'(dword|byte) ptr \[esp(?: \+ (0x[0-9a-f]+|\d+))?\]', dst)
                if me and getattr(self, 'espslots', None) is not None:
                    off_ = N(me[2]) if me[2] else 0
                    if HOME and me[1] == 'dword' and src in ('eax', 'edx', 'ecx') and off_ not in self.espslots and regs.get(src) is not None                             and regs[src].k in ('param', 'self') and not out:
                        # a register parameter spilled to its stack home before the body: the slot is that parameter
                        self.espslot(off_); self.espslots[off_] = regs[src]
                        continue
                    slot = self.espslot(off_, 1 if me[1] == 'byte' else 4)
                    if slot.k != 'local':
                        raise Fail('store to parameter home')
                    v = self.val(src, regs); self.consume(v)
                    if me[1] == 'byte' and v.k == 'imm':
                        v.byte = True
                    out.append(('store_local', slot, v))
                    continue
                ms = re.fullmatch(r'(dword|byte|word) ptr \[ebp - (0x[0-9a-f]+|\d+)\]', dst)
                if ms and hasattr(self, 'slots'):
                    slot = self.slot(N(ms[2]), 1 if ms[1] == 'byte' else 4)
                    v = self.val(src, regs); self.consume(v)
                    if slot.k == 'param':
                        raise Fail('store to parameter slot')
                    if slot.k == 'field':
                        out.append(('store', slot, v)); continue  # a field of a value record parameter's copy
                    out.append(('store_local', slot, v))
                    continue
                m = re.fullmatch(r'(dword|byte|word) ptr \[(e[a-z]{2})(?: \+ (0x[0-9a-f]+|\d+))?\]', dst)
                if m:
                    base = regs.get(m[2])
                    if base is None:
                        raise Fail('store base')
                    base.used_as_obj = True
                    v = self.val(src, regs); self.consume(v)
                    fe = E('field', base, N(m[3]) if m[3] else 0, {'dword': 4, 'byte': 1, 'word': 2}[m[1]])
                    if ZEROSINGLE and m[1] == 'dword' and v.k == 'imm' and v.a[0] == 0 and src.strip() == '0':
                        # Delphi stores an Integer 0 through a zeroed register; an immediate 0 dword is a
                        # Single 0.0 (its bits are an immediate operand)
                        v = E('imm', 0); v.single = True
                    if (ZERO8I and m[1] == 'dword' and src.strip() == '0' and out and out[-1][0] == 'store'
                            and getattr(out[-1][2], 'imm0', False) and out[-1][1].k == 'field' and out[-1][1].a[0] is base
                            and out[-1][1].a[2] == 4 and out[-1][1].a[1] + 4 == fe.a[1]):
                        # two immediate zero dwords at adjacent offsets: an Int64 field set to 0
                        f8 = E('field', base, out[-1][1].a[1], 8); f8.int64 = True
                        out[-1] = ('store', f8, E('imm', 0))
                        continue
                    if m[1] == 'dword' and src.strip() == '0' and v.k == 'imm':
                        v.imm0 = True
                    if (ZERO8 and m[1] == 'dword' and v.k == 'imm' and v.a[0] == 0 and out and out[-1][0] == 'store'
                            and out[-1][2] is v and out[-1][1].k == 'field' and out[-1][1].a[0] is base
                            and out[-1][1].a[2] == 4 and out[-1][1].a[1] + 4 == fe.a[1] and not getattr(out[-1][1], 'zero8', False)):
                        # one zeroed register stored into two adjacent dwords: an 8-byte field set to 0
                        f8 = E('field', base, out[-1][1].a[1], 8); f8.zero8 = True
                        out[-1] = ('store', f8, v)
                        continue
                    out.append(('store', fe, v))
                    if STOREFIX and LOW.get(src, src) in ('eax', 'ecx', 'edx'):
                        loaded.discard(LOW.get(src, src))
                    if R in (2, 3) and v.k == 'param':
                        for rr, vv in list(regs.items()):
                            if vv is v:
                                regs[rr] = E('field', base, fe.a[1], fe.a[2])
                    continue
                m = re.fullmatch(r'(dword|byte) ptr \[(0x[0-9a-f]+)\]', dst)
                if m and kind(N(m[2])) == 'G':
                    v = self.val(src, regs); self.consume(v)
                    out.append(('gstore', N(m[2]), v, {'dword': 4, 'byte': 1}[m[1]])); continue
                if ARRAYS and re.fullmatch(r'(dword|byte|word) ptr \[(e[a-z]{2}) \+ (e[a-z]{2})(?:\*([248]))?(?: \+ (0x[0-9a-f]+|\d+))?\]', dst):
                    ie = self.val(dst, regs)  # P^[I] := V
                    v = self.val(src, regs); self.consume(v); self.consume(ie.a[0]); self.consume(ie.a[1])
                    out.append(('store', ie, v))
                    if STOREFIX and LOW.get(src, src) in ('eax', 'ecx', 'edx'):
                        loaded.discard(LOW.get(src, src))
                    continue
                raise Fail('mov ' + ops)
            if mn == 'xor' and ops.split(',')[0].strip() == ops.split(',')[1].strip():
                a = ops.split(',')[0].strip()
                if a in REG32 or a in LOW:
                    r32 = LOW.get(a, a)
                    regs[r32] = E('imm', 0)
                    if r32 in ('ebx', 'esi', 'edi'):
                        # where a callee-saved register was zeroed: a branch local's `L := 0` goes here
                        self.__dict__.setdefault('_zpos', {})[id(regs[r32])] = (id(out), len(out))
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
                    if STRADDR and mn == 'add' and rhs.k == 'imm' and 0 < rhs.a[0] < 0x10000 and r32 == 'eax'                             and any(ins[q][1] == 'call' and ins[q][2] in ('0x405454', '0x405400') for q in range(i, min(i + 3, stop))):
                        # `add eax, N` before a string assign/clear: the address of the AnsiString field N
                        cur.used_as_obj = True
                        regs['eax'] = E('addr', E('field', cur, rhs.a[0], 4)); loaded.add('eax')
                        continue
                    if (RECADDR and mn == 'add' and rhs.k == 'imm' and 0 < rhs.a[0] < 0x10000
                            and (cur.k == 'self' or cur.used_as_obj) and cur.k in ('self', 'param', 'sparam', 'field', 'local', 'ret', 'glob')):
                        # the address of a record field inside the object (passed by reference)
                        cur.used_as_obj = True; self.consume(cur)
                        regs[r32] = E('addr', E('field', cur, rhs.a[0], 4))
                        if r32 in ('eax', 'edx', 'ecx'):
                            loaded.add(r32)
                        continue
                    if cur.k in ('self',) or cur.used_as_obj:
                        raise Fail('pointer arithmetic')
                    self.consume(cur)
                    regs[r32] = E('un', mn, cur) if mn in ('neg', 'not') else E('bin', op, cur, rhs)
                    if r32 in ('eax', 'edx', 'ecx'):
                        loaded.add(r32)
                    continue
                me_ = re.fullmatch(r'(dword|byte) ptr \[esp(?: \+ (0x[0-9a-f]+|\d+))?\]', dst)
                if me_ and ESPRMW and getattr(self, 'espslots', None) is not None and mn not in ('neg', 'not'):
                    # read-modify-write of an esp local: L := L op rhs
                    slot = self.espslot(N(me_[2]) if me_[2] else 0, 1 if me_[1] == 'byte' else 4)
                    out.append(('store_local', slot, E('bin', op, slot, rhs)))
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
                ms = re.fullmatch(r'(dword|byte) ptr \[ebp - (0x[0-9a-f]+|\d+)\]', dst)
                if ms and hasattr(self, 'slots') and mn not in ('neg', 'not'):
                    # read-modify-write of a stack local: L := L op rhs
                    slot = self.slot(N(ms[2]), 1 if ms[1] == 'byte' else 4)
                    if slot.k == 'field':
                        out.append(('store', slot, E('bin', op, slot, rhs))); continue
                    if slot.k != 'local':
                        raise Fail('rmw parameter slot')
                    out.append(('store_local', slot, E('bin', op, slot, rhs)))
                    continue
                mg = re.fullmatch(r'(dword|byte) ptr \[(0x[0-9a-f]+)\]', dst)
                if mg and kind(N(mg[2])) == 'G' and mn not in ('neg', 'not'):
                    g = E('glob', N(mg[2]))
                    if mg[1] == 'byte':
                        g.gw = 1
                    out.append(('gstore', N(mg[2]), E('bin', op, g, rhs), {'dword': 4, 'byte': 1}[mg[1]]))
                    continue
                self.fail_at = (mn, ops)
                raise Fail('arith ' + mn)
            if mn == 'lea' and getattr(self, 'espslots', None) is not None and re.fullmatch(r'e[a-z]{2}, \[esp(?: \+ (0x[0-9a-f]+|\d+))?\]', ops):
                dst, src = [o.strip() for o in ops.split(',', 1)]
                mo = re.search(r'\+ (0x[0-9a-f]+|\d+)', src)
                sl = self.espslot(N(mo[1]) if mo else 0)
                sl.addrtaken = True
                regs[dst] = E('addr', sl)
                if dst in ('eax', 'edx', 'ecx'):
                    loaded.add(dst)
                continue
            if mn == 'lea' and hasattr(self, 'slots') and re.fullmatch(r'e[a-z]{2}, \[ebp - (0x[0-9a-f]+|\d+)\]', ops):
                dst, src = [o.strip() for o in ops.split(',', 1)]
                off = N(re.search(r'- (0x[0-9a-f]+|\d+)', src)[1])
                if off not in self.slots and hasattr(self, 'frame_size') and 0 < off <= self.frame_size:
                    self.slot(off)
                if off not in self.slots:
                    raise Fail('lea slot')
                self.addr_taken = True
                self.slots[off].addrtaken = True
                regs[dst] = E('addr', self.slots[off])
                if dst in ('eax', 'edx', 'ecx'):
                    loaded.add(dst)
                continue
            if mn == 'lea' and re.fullmatch(r'e[a-d]x, \[ebp \+ (0x[0-9a-f]+|\d+)\]', ops) and getattr(self, 'frame', False):
                dst_, src_ = [o.strip() for o in ops.split(',', 1)]
                regs[dst_] = E('addr', self.val('dword ptr ' + src_, regs)); loaded.add(dst_)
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
                j = i
                while j < stop and ins[j][1] not in ('push', 'pop') and not (ins[j][1].startswith('j')) and ins[j][1] != 'ret':
                    j += 1
                if j < stop and ins[j][1] == 'pop' and ins[j][2] in REG32 and j > i:
                    if not hasattr(self, 'saves'):
                        self.saves = {}
                    v = self.val(ops, regs)
                    self.saves[j] = v
                    continue
                pushes.append(self.val(ops, regs)); continue
            if mn == 'pop' and getattr(self, 'saves', None) and (i - 1) in self.saves:
                v = self.saves.pop(i - 1)
                regs[ops] = v
                if ops in ('eax', 'edx', 'ecx'):
                    loaded.add(ops)
                continue
            if mn == 'call' and ops in REG32 and regs.get(ops) is not None and regs[ops].k == 'glob' and regs[ops].a[0] in set(self.x.get('imported', ())):
                # call through a procedure variable of another unit (imported-data cell)
                if any(r in loaded for r in ('eax', 'edx', 'ecx') if r != ops):
                    raise Fail('pvar register args')
                args, i, conv = gm.pvar_convention(list(reversed(pushes)), ins, i, stop)
                for a in args:
                    self.consume(a)
                self.calls.append(dict(kind='pvar', target=regs[ops].a[0], obj=None, args=args, conv=conv))
                ci = len(self.calls) - 1; self.pending.append(ci); out.append(('call', ci))
                regs = {k2: v for k2, v in regs.items() if k2 not in ('eax', 'ecx', 'edx')}
                regs['eax'] = E('ret', ci); self.calls[ci]['ret_e'] = regs['eax']; loaded = set(); pushes = []
                continue
            if mn == 'call':
                mp = re.fullmatch(r'dword ptr \[(e[a-z]{2})(?: \+ (0x[0-9a-f]+|\d+))?\]', ops) if MPTR else None
                if mp and regs.get(mp[1]) is not None and regs.get('eax') is not None and 'eax' in loaded:
                    base = regs[mp[1]]; off = N(mp[2]) if mp[2] else 0
                    ea = regs['eax']
                    if ea.k == 'field' and ea.a[0] is base and ea.a[1] == off + 4 and not pushes:
                        # a method pointer (procedure of object) field: data at +4 in eax, code at +0
                        base.used_as_obj = True
                        args = [regs[r] for r in ('edx', 'ecx') if r in loaded and regs.get(r) is not None]
                        for a in [base] + args:
                            self.consume(a)
                        self.calls.append(dict(kind='mcall', target=off, obj=base, args=args))
                        ci = len(self.calls) - 1; self.pending.append(ci); out.append(('call', ci))
                        regs = {k2: v for k2, v in regs.items() if k2 not in ('eax', 'ecx', 'edx')}
                        regs['eax'] = E('ret', ci); self.calls[ci]['ret_e'] = regs['eax']; loaded = set(); pushes = []
                        continue
                if not re.fullmatch(r'0x[0-9a-f]+', ops):
                    raise Fail('indirect call')
                t = N(ops)
                if t in (0x405454, 0x405400):
                    a = regs.get('eax')
                    if VARSTR and a is not None and a.k in ('param', 'sparam') and not a.used_as_obj:
                        # the address of the target is a parameter: a var AnsiString parameter
                        a.varstring = True; a.string = True
                        a = E('addr', a)
                    if a is None or a.k != 'addr':
                        raise Fail('string target')
                    f = a.a[0]; f.string = True
                    v = regs.get('edx') if t == 0x405454 else E('empty')
                    if v is None:
                        raise Fail('string value')
                    v.string = True; self.consume(v)
                    if f.k == 'field':
                        self.consume(f.a[0])
                    out.append(('store', f, v))
                    regs = {k2: v2 for k2, v2 in regs.items() if k2 not in ('eax', 'ecx', 'edx')}; loaded = set()
                    continue
                if t == 0x404574 and FREE and regs.get('eax') is not None and 'eax' in loaded:
                    # TObject.Free
                    obj = regs['eax']; obj.used_as_obj = True; self.consume(obj)
                    self.calls.append(dict(kind='free', target=t, obj=obj, args=[]))
                    ci = len(self.calls) - 1; out.append(('call', ci)); self.pending.append(ci)
                    regs = {k2: v for k2, v in regs.items() if k2 not in ('eax', 'ecx', 'edx')}; loaded = set(); pushes = []
                    continue
                if t == 0x4056C0 and LSTRLEN and regs.get('eax') is not None and 'eax' in loaded and not regs['eax'].used_as_obj:
                    # System.@LStrLen: Length(S) of an AnsiString
                    v = regs['eax']; v.string = True; self.consume(v)
                    self.calls.append(dict(kind='strlen', target=t, obj=None, args=[v]))
                    ci = len(self.calls) - 1; self.pending.append(ci); out.append(('call', ci))
                    regs = {k2: v2 for k2, v2 in regs.items() if k2 not in ('eax', 'ecx', 'edx')}
                    regs['eax'] = E('ret', ci); self.calls[ci]['ret_e'] = regs['eax']; loaded = set(); pushes = []
                    continue
                if t in (0x404574, 0x40493c, 0x404954, 0x4048ec, 0x404944):
                    raise Fail('runtime call')
                nreg = callee.regargs(t) if CALLEE else 3
                # a method whose Self is unused still gets Self loaded by the caller: only a value that
                # the caller did not load for this call is left over
                if nreg == 0 and ('eax' not in loaded or (SAVEDEAX and CALLEE and regs.get('eax') is not None and callee.stack_bytes(t) == 0
                                                          and any(sv_ is regs['eax'] for sv_ in getattr(self, 'saves', {}).values()))
                                  or (KEEPPUSH and CALLEE and pushes and regs.get('eax') is not None and (regs['eax'] is pushes[-1] or regs['eax'].key() == pushes[-1].key())
                                                       and callee.stack_bytes(t) == 0))                         and (not (pushes and not loaded) or (KEEPPUSH and CALLEE and callee.stack_bytes(t) == 0)):
                    # (eax loaded only to be pushed for a later call is no argument of this one)
                    # the callee reads no register argument: whatever eax/edx/ecx hold is left over;
                    # pushes are its arguments only if it pops them (ret N)
                    sb = callee.stack_bytes(t) if CALLEE else None
                    args = list(reversed(pushes)) if sb != 0 else []
                    if sb is not None and sb != 4 * len(args):
                        raise Fail('stack argument count')
                    for a in args:
                        self.consume(a)
                    self.calls.append(dict(kind='stdcall' if args else 'plain0', target=t, obj=None, args=args))
                    if not args and pushes:
                        keep_pushes = pushes  # pushed for a later call
                elif pushes and not loaded:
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
                    keep_pushes = None
                    if DEFER and pushes and len(args) >= 1 and args[-1].k == 'addr' and args[-1].a[0].k == 'local' and getattr(args[-1].a[0], 'string', False):
                        keep_pushes, pushes = pushes, []
                    if KEEPPUSH and CALLEE and pushes and callee.stack_bytes(t) == 0:
                        # the callee pops nothing (plain ret): the pushes are stack arguments of a later
                        # call whose register argument this call computes
                        keep_pushes, pushes = pushes, []
                    if pushes:
                        if len(args) != 2:
                            for p_ in pushes:
                                if p_.k != 'lit' and not getattr(p_, 'string', False) and not (PUSHINT and intlike(p_)):
                                    p_.single = True
                        args += pushes
                    for a in [obj] + args:
                        self.consume(a)
                    if t == 0x40470C and gm.ISOP:
                        obj.used_as_obj = True  # the left operand of `is` is an object
                    self.calls.append(dict(kind='static', target=t, obj=obj, args=args))
                ci = len(self.calls) - 1; self.pending.append(ci); out.append(('call', ci))
                regs = {k2: v for k2, v in regs.items() if k2 not in ('eax', 'ecx', 'edx')}
                regs['eax'] = E('ret', ci); self.calls[ci]['ret_e'] = regs['eax']; loaded = set(); pushes = []
                if mn == 'call' and locals().get('keep_pushes'):
                    pushes = keep_pushes
                keep_pushes = None
                continue
            if mn == 'jmp' and THREAD and re.fullmatch(r'0x[0-9a-f]+', ops):
                tj = N(ops)
                if i == stop and (tj in getattr(self, '_ends', frozenset()) or (stop < len(ins) and tj == ins[stop][0])):
                    continue  # the last jump of a block goes to its join
                if tj == self.exit_addr and not getattr(self, 'isfunc', True) and not self.__dict__.get('fst'):
                    out.append(('exit',))
                    continue
                if (RESEXIT and tj == self.exit_addr and getattr(self, 'isfunc', False) and not self.__dict__.get('fst')
                        and regs.get('eax') is not None and getattr(self, 'result_slot', None) is None):
                    # Result := X; Exit (the value is left in eax for the epilogue)
                    v_ = regs['eax']; self.consume(v_)
                    out.append(('result', v_)); out.append(('exit',))
                    self.__dict__['resexit'] = True
                    continue
            if mn == 'jmp':
                raise Fail('stray jmp')
            self.fail_at = (mn, ops, ins[i - 2][1:] if i >= 2 else None)
            raise Fail('insn ' + mn)
        return out, regs


TEMPS = __import__('os').environ.get('TEMPS', '0') == '1'
# a function whose result is a byte field (mov al, [r + N]) returns Byte
LOOPBRK = __import__('os').environ.get('LOOPBRK', '1') == '1'
BOOLRES = __import__('os').environ.get('BOOLRES', '1') == '1'
KEEPPUSH = __import__('os').environ.get('KEEPPUSH', '1') == '1'
BYTERES2 = __import__('os').environ.get('BYTERES2', '1') == '1'
LSTRLEN = __import__('os').environ.get('LSTRLEN', '1') == '1'
RECADDR = __import__('os').environ.get('RECADDR', '1') == '1'
FORINL = __import__('os').environ.get('FORINL', '1') == '1'
TRYFIN = __import__('os').environ.get('TRYFIN', '1') == '1'
ZERO8 = __import__('os').environ.get('ZERO8', '1') == '1'
ZEROPOS = __import__('os').environ.get('ZEROPOS', '1') == '1'
ZERO8I = __import__('os').environ.get('ZERO8I', '1') == '1'
SAVEDEAX = __import__('os').environ.get('SAVEDEAX', '1') == '1'
BYTERES = __import__('os').environ.get('BYTERES', '1') == '1'


def _cond_on(c, x):
    return (c[0] == 'cmp' and c[1] is x and c[3].k == 'imm' and c[3].a[0] == 0) or (c[0] == 'bool' and c[1] is x)


def _cond_sub(c, x, y):
    if c[0] == 'cmp':
        return ('cmp', y if c[1] is x else c[1], c[2], c[3], c[4])
    return ('bool', y, c[2])


RESFIRST = __import__('os').environ.get('RESFIRST', '1') == '1'
RESEXIT = __import__('os').environ.get('RESEXIT', '1') == '1'
BYTEP = __import__('os').environ.get('BYTEP', '0') == '1'


def _only_stored(body, v, calls):
    """v occurs only as the target of store_local statements in body."""
    found = [False]

    def f(e):
        if e is v:
            found[0] = True

    def walk(tree):
        for st in tree:
            es = _exprs_of_stmt(st, calls)
            if st[0] == 'store_local' and st[1] is v:
                es = [st[2]]
            for e in es:
                _walk_e(e, calls, f, set())
            for ch in _children(st):
                walk(ch)
    walk(body)
    return not found[0]


RESLOC = __import__('os').environ.get('RESLOC', '1') == '1'


def _bytefield(v):
    if v is None or getattr(v, 'boolean', False):
        return False
    if v.k == 'field':
        return v.a[2] == 1
    # a byte global or a byte array element returned as is (BYTERES3)
    return BYTERES3 and ((v.k == 'glob' and getattr(v, 'gw', 4) == 1) or (v.k == 'index' and len(v.a) > 2 and v.a[2] == 1))


BYTERES3 = __import__('os').environ.get('BYTERES3', '1') == '1'
# a call result used twice is a local in the source, never a second call
RETTEMPS = __import__('os').environ.get('RETTEMPS', '1') == '1'
ESPLOC = __import__('os').environ.get('ESPLOC', '1') == '1'
INLINE_EPI = __import__('os').environ.get('INLINE_EPI', '1') == '1'
WORDARG = __import__('os').environ.get('WORDARG', '1') == '1'
FREE = __import__('os').environ.get('FREE', '1') == '1'
TRYEXC = __import__('os').environ.get('TRYEXC', '1') == '1'
STRADDR = __import__('os').environ.get('STRADDR', '1') == '1'
DOWNTO = __import__('os').environ.get('DOWNTO', '1') == '1'
ORCOND = __import__('os').environ.get('ORCOND', '1') == '1'
VMTREG = os.environ.get('VMTREG', '1') == '1'
# P^[I]: [base + index*w] with scale = element width is an element of a pointer to an array
ARRAYS = os.environ.get('ARRAYS', '1') == '1'
# a callee-saved register assigned inside a branch is a local: L := old; if c then L := new
BRLOC = os.environ.get('BRLOC', '1') == '1'
# adjacent dword copies through one register: a record assignment (TR<size> fields); a search
# variant, since an Assign copying fields one by one compiles to the same pairs
RECCOPY = os.environ.get('RECCOPY', '0') == '1'
ESPPUSH = os.environ.get('ESPPUSH', '1') == '1'
# a pushed immediate whose bits are not a plausible Single (denormal or tiny) is an integer argument
PUSHINT = os.environ.get('PUSHINT', '1') == '1'
VARSTR = os.environ.get('VARSTR', '1') == '1'
BRMERGE = os.environ.get('BRMERGE', '1') == '1'
ESPADDR = os.environ.get('ESPADDR', '1') == '1'
MEMLOOP = os.environ.get('MEMLOOP', '1') == '1'
MPTR = os.environ.get('MPTR', '1') == '1'
CASE = os.environ.get('CASE', '1') == '1'
MOVSD = os.environ.get('MOVSD', '1') == '1'
NOINDEX = os.environ.get('NOINDEX', '1') == '1'
TCONST = os.environ.get('TCONST', '1') == '1'
PROCADDR = os.environ.get('PROCADDR', '1') == '1'
ESPRMW = os.environ.get('ESPRMW', '1') == '1'
WORDRES = os.environ.get('WORDRES', '1') == '1'
SETCC = os.environ.get('SETCC', '1') == '1'
_ENTRIES = []


def routine_entries():
    """VAs that begin a routine: fixed-index entries and working-index rows."""
    if not _ENTRIES:
        from pathlib import Path as _P
        root = _P(__file__).resolve().parents[2]
        idx = json.loads((root / 'decomp/reference/native_ranges.json').read_bytes())['ranges']
        rows = json.loads((root / 'decomp/reference/native_index_v2.json').read_bytes())['rows']
        _ENTRIES.append(set(int(k) for k in idx) | {r['va'] for r in rows})
    return _ENTRIES[0]
ZEROSINGLE = os.environ.get('ZEROSINGLE', '0') == '1'  # variant: an immediate 0 store is not always a Single


def intlike(e):
    if e.k != 'imm':
        return False
    v = e.a[0] & 0xffffffff
    exp = (v >> 23) & 0xff
    return v != 0 and (exp == 0 or exp < 127 - 40 or exp > 127 + 40)
THREAD = __import__('os').environ.get('THREAD', '1') == '1'
ANDLOADS = __import__('os').environ.get('ANDLOADS', '1') == '1'
# a copy between callee-saved registers is a second local in the source (S := TFoo(Source))
REGCOPY = __import__('os').environ.get('REGCOPY', '0') == '1'
HOME = __import__('os').environ.get('HOME_SLOTS', '1') == '1'
STOREFIX = __import__('os').environ.get('STOREFIX', '1') == '1'
REUSE = __import__('os').environ.get('REUSE', '0') == '1'
DEFER = __import__('os').environ.get('DEFER', '1') == '1'


def _cond_exprs(c):
    if c[0] in ('or', 'and'):
        return [e for x in c[1] for e in _cond_exprs(x)]
    if c[0] == 'cmp':
        return [c[1], c[3]]
    return [c[1]]


def _exprs_of_stmt(st, calls):
    k = st[0]
    if k == 'call':
        c = calls[st[1]]
        return ([c['obj']] if c.get('obj') is not None else []) + list(c['args'])
    if k in ('store', 'store_local'):
        return [st[1], st[2]]
    if k == 'gstore':
        return [st[2]]
    if k == 'result':
        return [st[1]]
    if k == 'inherited':
        return list(st[1])
    if k == 'exit_if':
        return _cond_exprs(st[1])
    if k == 'if':
        return [e for c in st[1] for e in _cond_exprs(c)]
    if k == 'for':
        return [st[2]]
    if k == 'case':
        return [st[1]]
    return []


def _walk_e(e, calls, f, seen_calls):
    if not isinstance(e, E):
        return
    f(e)
    if e.k in ('field', 'addr'):
        _walk_e(e.a[0], calls, f, seen_calls)
    elif e.k == 'bin':
        _walk_e(e.a[1], calls, f, seen_calls); _walk_e(e.a[2], calls, f, seen_calls)
    elif e.k == 'un':
        _walk_e(e.a[1], calls, f, seen_calls)
    elif e.k == 'ret' and e.a[0] not in seen_calls:
        seen_calls.add(e.a[0])
        c = calls[e.a[0]]
        for a in ([c['obj']] if c.get('obj') is not None else []) + list(c['args']):
            _walk_e(a, calls, f, seen_calls)


def _children(st):
    if st[0] == 'case':
        return [a_ for _, a_ in st[2]] + ([st[3]] if st[3] is not None else [])
    if st[0] == 'for':
        return [st[3]]
    if st[0] == 'if':
        return [st[2]] + ([st[3]] if st[3] is not None else [])
    if st[0] == 'try':
        return [st[1], st[2]]
    return []


def _occ_head(st, calls, target):
    n = [0]

    def f(e):
        if e is target:
            n[0] += 1
    for e in _exprs_of_stmt(st, calls):
        _walk_e(e, calls, f, set())
    return n[0]


def _occ(st, calls, target):
    n = _occ_head(st, calls, target)
    for ch in _children(st):
        for s2 in ch:
            n += _occ(s2, calls, target)
    return n


def introduce_temps(body, calls, pending, kinds=('field', 'ret', 'glob')):
    """A loaded value used more than once from a scratch register was a local variable in the source."""
    counts, objs = {}, {}

    def f(e):
        if e.k in kinds:
            counts[id(e)] = counts.get(id(e), 0) + 1; objs[id(e)] = e

    seen_all = set()

    def walk(tree):
        for st in tree:
            if st[0] == 'call':
                if st[1] in seen_all:
                    continue
                seen_all.add(st[1])
            for e in _exprs_of_stmt(st, calls):
                _walk_e(e, calls, f, seen_all)
            for ch in _children(st):
                walk(ch)
    walk(body)
    multi = [objs[i] for i, c in counts.items() if c > 1]
    sel_ = os.environ.get('TEMPSEL')
    if sel_ is not None:
        # one value at a time (in order of first use): the source kept only some of them in locals
        if int(sel_) >= len(multi):
            return body, 0
        multi = [multi[int(sel_)]]
    n = 0
    for e in multi:
        loc = E('local', f'T{n}'); n += 1
        loc.alias = e
        for a_ in ('string', 'byteparam', 'boolean', 'single', 'used_as_obj', 'setbits'):
            if getattr(e, a_, False):
                setattr(loc, a_, True)

        def place(tree):
            if e.k == 'ret':
                for i, st in enumerate(tree):
                    if st[0] == 'call' and st[1] == e.a[0]:
                        return tree, i
                for st in tree:
                    for ch in _children(st):
                        r = place(ch)
                        if r:
                            return r
                return None
            idx = [i for i, st in enumerate(tree) if _occ(st, calls, e)]
            if not idx:
                return None
            if len(idx) == 1 and not _occ_head(tree[idx[0]], calls, e):
                for ch in _children(tree[idx[0]]):
                    if any(_occ(s2, calls, e) for s2 in ch):
                        if sum(_occ(s2, calls, e) for s2 in ch) == _occ(tree[idx[0]], calls, e):
                            return place(ch)
                        break
            return tree, idx[0]
        r = place(body)
        if r is None:
            raise Fail('temp anchor')
        tree, i = r
        _replace(body, calls, e, loc)
        if e.k == 'ret':
            tree[i] = ('store_local', loc, e)
            if e.a[0] in pending:
                pending.remove(e.a[0])
        else:
            tree.insert(i, ('store_local', loc, e))
    return body, n


def _sub(e, old, new, calls, seen):
    if e is old or (callable(old) and isinstance(e, E) and old(e)):
        return new
    if not isinstance(e, E):
        return e
    if e.k in ('field', 'addr'):
        b = _sub(e.a[0], old, new, calls, seen)
        if b is not e.a[0]:
            e.a = (b,) + e.a[1:]
    elif e.k == 'bin':
        e.a = (e.a[0], _sub(e.a[1], old, new, calls, seen), _sub(e.a[2], old, new, calls, seen))
    elif e.k == 'un':
        e.a = (e.a[0], _sub(e.a[1], old, new, calls, seen))
    elif e.k == 'ret' and e.a[0] not in seen:
        seen.add(e.a[0]); _sub_call(calls[e.a[0]], old, new, calls, seen)
    return e


def _sub_call(c, old, new, calls, seen):
    if c.get('obj') is not None:
        c['obj'] = _sub(c['obj'], old, new, calls, seen)
    c['args'] = [_sub(a, old, new, calls, seen) for a in c['args']]


def _sub_cond(c, old, new, calls, seen):
    if c[0] in ('or', 'and'):
        return (c[0], [_sub_cond(x, old, new, calls, seen) for x in c[1]])
    if c[0] == 'cmp':
        return (c[0], _sub(c[1], old, new, calls, seen), c[2], _sub(c[3], old, new, calls, seen), c[4])
    return (c[0], _sub(c[1], old, new, calls, seen)) + tuple(c[2:])


def _replace(tree, calls, old, new):
    seen = set()
    for c in calls:
        _sub_call(c, old, new, calls, seen)

    def rec(t):
        for i, st in enumerate(t):
            k = st[0]
            if k == 'store':
                t[i] = (k, _sub(st[1], old, new, calls, seen), _sub(st[2], old, new, calls, seen))
            elif k == 'store_local':
                t[i] = (k, st[1], _sub(st[2], old, new, calls, seen))
            elif k == 'gstore':
                t[i] = (k, st[1], _sub(st[2], old, new, calls, seen)) + tuple(st[3:])
            elif k == 'result':
                t[i] = (k, _sub(st[1], old, new, calls, seen))
            elif k == 'inherited':
                t[i] = (k, [_sub(a, old, new, calls, seen) for a in st[1]])
            elif k == 'exit_if':
                t[i] = (k, _sub_cond(st[1], old, new, calls, seen))
            elif k == 'if':
                t[i] = (k, [_sub_cond(c, old, new, calls, seen) for c in st[1]], st[2], st[3])
                rec(st[2]); rec(st[3] or [])
            elif k == 'try':
                rec(st[1]); rec(st[2])
            elif k == 'for':
                t[i] = (k, st[1], _sub(st[2], old, new, calls, seen), st[3])
                rec(st[3])
    rec(tree)


# register-allocation search shapes (off by default; drive.py runs them as separate variants)
COPYMERGE = __import__('os').environ.get('COPYMERGE', '0') == '1'
SELFALIAS = __import__('os').environ.get('SELFALIAS', '0') == '1'


def merge_copies(body, calls):
    """`T := X; ...; S := T` with T a compiler temporary becomes `S := X` with S for T: the source
    had one variable, which changes which values Delphi keeps in callee-saved registers."""
    done = 0

    def rec(t):
        nonlocal done
        for a, st in enumerate(t):
            if st[0] == 'store_local' and st[1].a[0].startswith('T'):
                T = st[1]
                for b in range(a + 1, len(t)):
                    sb = t[b]
                    if sb[0] == 'store_local' and sb[2] is T and sb[1] is not T:
                        S = sb[1]
                        t[a] = ('store_local', S, st[2]); del t[b]
                        _replace(body, calls, T, S)
                        done += 1
                        return True
            for ch in _children(st):
                if rec(ch):
                    return True
        return False
    while rec(body):
        pass
    return done


def self_alias(body, calls):
    """Read Self through a local (`P := Self`), the shape that keeps Self in a callee-saved register."""
    selfs = []

    def f(e):
        if e.k == 'self':
            selfs.append(e)
    seen = set()

    def walk(t):
        for st in t:
            for e in _exprs_of_stmt(st, calls):
                _walk_e(e, calls, f, seen)
            for ch in _children(st):
                walk(ch)
    walk(body)
    if not selfs:
        return False
    P = E('local', 'SelfP'); P.alias = selfs[0]; P.used_as_obj = True
    _replace(body, calls, lambda e: e.k == 'self', P)
    body.insert(0, ('store_local', P, E('self')))
    return True


def emit(x, lifted):
    """Reuse gen_meth.emit by flattening: it expects events; we render structured statements here."""
    body_tree, calls, pending, saved, fr = lifted
    if TEMPS or RETTEMPS:
        body_tree, nt = introduce_temps(body_tree, calls, pending, ('field', 'ret', 'glob') if TEMPS else ('ret',))
        if TEMPS and not nt:
            return None
    if COPYMERGE and not merge_copies(body_tree, calls):
        return None
    if SELFALIAS and not self_alias(body_tree, calls):
        return None
    # Build a flat event list for gen_meth.emit's declaration machinery, then splice structured body.
    flat = []

    def walk(t):
        for s in t:
            if s[0] == 'if':
                walk(s[2])
                if s[3]:
                    walk(s[3])
            elif s[0] == 'for':
                walk(s[3])
            elif s[0] == 'try':
                walk(s[1]); walk(s[2])
            elif s[0] == 'case':
                for _, a_ in s[2]:
                    walk(a_)
                walk(s[3] or [])
            elif s[0] not in ('exit_if', 'break', 'exit'):
                flat.append(s)
    walk(body_tree)
    unit = gm.emit(x, (flat, calls, pending, saved), 0, structured=(body_tree, cond_text), frame=fr)
    return unit


def cond_text(c, expr):
    if c[0] in ('or', 'and'):
        return f' {c[0]} '.join(f'({cond_text(x, expr)})' for x in c[1])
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
    src = gm.prepare(json.loads(Path(SRCFILE).read_bytes()))
    out, why = [], collections.Counter()
    for x in src:
        try:
            L = Lifter(x).run()
            out.append(emit(x, L))
        except Fail as e:
            why[str(e)[:28]] += 1
        except AssertionError:
            why['literal'] += 1
    (Path(os.environ.get('LIFT_OUT', '.')) / f'br{R}.json').write_text(json.dumps([o for o in out if o], indent=0))
    print(len(out), sum(o['size'] for o in out if o), why.most_common(10))
