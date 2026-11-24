"""Round 18: routines with string locals finalized by an implicit try/finally (gen_br lifter inside).

Frame:  push ebp; mov ebp,esp; [push 0]*k | push ecx | add esp,-N; push saved; <setup>;
        xor eax,eax; push ebp; push H; push fs:[eax]; mov fs:[eax],esp; <body>;
        xor eax,eax; pop edx; pop ecx; pop ecx; mov fs:[eax],edx; push L; <string clears>; ret;
        jmp @HandleFinally; jmp F; L: <pops>; ret
"""
import os
import json, re, sys
from pathlib import Path
HERE = Path(__file__).parent
R = int(sys.argv[1]) if len(sys.argv) > 1 else 0
SRCFILE = sys.argv[2] if len(sys.argv) > 2 else ''
sys.argv = [sys.argv[0], str(R), SRCFILE]
import gen_br as gb
from gen_br import Lifter, E, Fail, N
import gen_meth as gm


class TryLifter(Lifter):
    def slot(self, off, width=4):
        if off not in self.slots:
            if off > self.frame_size or off <= 0:
                raise Fail('unknown slot')
            self.slots[off] = E('local', f'L{off:X}')
        e = self.slots[off]
        if width == 1 and e.k == 'local':
            e.byteparam = True
        return e

    def val(self, op, regs):
        m = re.fullmatch(r'(dword|byte|word) ptr \[ebp - (0x[0-9a-f]+|\d+)\]', op.strip())
        if m:
            return self.slot(N(m[2]), 1 if m[1] == 'byte' else 4)
        return super().val(op, regs)

    def run(self):
        ins = self.ins
        txt = [f'{m} {o}'.strip() for _, m, o in ins]
        if txt[:2] != ['push ebp', 'mov ebp, esp']:
            raise Fail('frame')
        i = 2
        self.slots, self.stringslots, order = {}, set(), []
        nslot = 0
        xchg = False
        if txt[i] == 'push ecx' and re.fullmatch(r'mov ecx, (\d+|0x[0-9a-f]+)', txt[i + 1]):
            # the ecx parameter parks in the first slot while the loop zeroes the others, then
            # `xchg [ebp - 4], ecx` restores it and leaves the slot zero: one more string slot
            nslot = 1; self.slots[4] = E('local', 'L4'); self.stringslots.add(4); i += 1; xchg = True
        mloop = re.fullmatch(r'mov ecx, (\d+|0x[0-9a-f]+)', txt[i])
        if mloop:
            j = i + 1; m_ = 0
            while txt[j] == 'push 0':
                m_ += 1; j += 1
            if m_ and txt[j] == 'dec ecx' and txt[j + 1].startswith('jne ') and N(txt[j + 1].split()[1]) == ins[i + 1][0]:
                for k_ in range(N(mloop[1]) * m_):
                    nslot += 1; self.slots[4 * nslot] = E('local', f'L{4 * nslot:X}'); self.stringslots.add(4 * nslot)
                i = j + 2
                if txt[i] == 'push ecx':
                    nslot += 1; self.slots[4 * nslot] = E('local', f'L{4 * nslot:X}'); self.stringslots.add(4 * nslot); i += 1
                if xchg:
                    if txt[i] != 'xchg dword ptr [ebp - 4], ecx':
                        raise Fail('zeroing loop without xchg')
                    i += 1
        elif xchg:
            raise Fail('parked ecx without loop')
        if txt[i] == 'xor ecx, ecx' and txt[i + 1] == 'push ecx':
            i += 1
            while txt[i] == 'push ecx':
                nslot += 1; self.slots[4 * nslot] = E('local', f'L{4 * nslot:X}'); self.stringslots.add(4 * nslot); i += 1
        while i < len(ins) and txt[i] in ('push 0', 'push ecx'):
            nslot += 1
            off = 4 * nslot
            self.slots[off] = E('local', f'L{off:X}')
            if txt[i] == 'push 0':
                self.stringslots.add(off)
            i += 1
        m = re.fullmatch(r'add esp, (-?)(0x[0-9a-f]+|\d+)', txt[i]) if i < len(ins) else None
        if m:
            amount = N(m[2]) if m[1] else (1 << 32) - N(m[2])
            if amount <= 0 or amount > 0x10000:
                raise Fail('stack size')
            for k in range(amount // 4):
                nslot += 1; self.slots[4 * nslot] = E('local', f'L{4 * nslot:X}')
            i += 1
        self.frame_size = 4 * nslot
        saved = []
        while ins[i][1] == 'push' and ins[i][2] in ('ebx', 'esi', 'edi'):
            saved.append(ins[i][2]); i += 1
        try_at = next((n for n in range(i, len(ins) - 4) if txt[n:n + 5] == ['xor eax, eax', 'push ebp', txt[n + 2], 'push dword ptr fs:[eax]', 'mov dword ptr fs:[eax], esp']
                       and txt[n + 2].startswith('push 0x')), None)
        if try_at is None:
            raise Fail('no try')
        cands_ = [n for n in range(try_at + 5, len(ins) - 5) if txt[n:n + 5] == ['xor eax, eax', 'pop edx', 'pop ecx', 'pop ecx', 'mov dword ptr fs:[eax], edx']
                  and txt[n + 5].startswith('push 0x')]
        fin_at = cands_[0] if cands_ else None
        if TRYFIN2 and len(cands_) > 1:
            # nested tries: the outer finally is the one whose handler stub this try registered
            h_ = N(txt[try_at + 2].split()[1])
            for n_ in cands_:
                r_ = next((q for q in range(n_ + 6, len(ins)) if txt[q] == 'ret'), None)
                if r_ is not None and r_ + 1 < len(ins) and ins[r_ + 1][0] == h_:
                    fin_at = n_; break
        if fin_at is None:
            raise Fail('no finally')
        ret_at = next(n for n in range(fin_at + 6, len(ins)) if txt[n] == 'ret')
        if ret_at + 3 >= len(txt):
            raise Fail('handler tail outside the entry')
        if not (txt[ret_at + 1] == 'jmp 0x404d1c' and txt[ret_at + 2].startswith('jmp 0x')):
            raise Fail('handler tail')
        fin = ' ; '.join(txt[fin_at + 6:ret_at])
        cleared = set()
        for mm in re.finditer(r'lea eax, \[ebp - (0x[0-9a-f]+|\d+)\] ; (?:mov edx, (\d+) ; )?call 0x4054(00|24)', fin):
            off, cnt = N(mm[1]), int(mm[2] or 1)
            for k in range(cnt):
                cleared.add(off - 4 * k)
        rest = re.sub(r'lea eax, \[ebp - (0x[0-9a-f]+|\d+)\] ; (?:mov edx, \d+ ; )?call 0x4054(00|24)( ; )?', '', fin).strip(' ;')
        # by-value AnsiString stack parameters: AddRef at entry, cleared in the finally
        self.sclear = {N(mm[1]) for mm in re.finditer(r'lea eax, \[ebp \+ (0x[0-9a-f]+|\d+)\] ; call 0x405400', fin)} if SPSTR else set()
        if self.sclear:
            rest = re.sub(r'lea eax, \[ebp \+ (0x[0-9a-f]+|\d+)\] ; call 0x405400( ; )?', '', rest).strip(' ;')
        if not cleared <= set(self.slots):
            raise Fail('cleared slots unknown')
        self.stringslots = cleared
        # explicit finally statements = finally instructions before the first automatic string clear
        fin_stmt_end = ret_at
        for n_ in range(fin_at + 6, ret_at):
            if re.fullmatch(r'lea eax, \[ebp [-+] (0x[0-9a-f]+|\d+)\]', txt[n_]) and any(txt[n2].startswith('call 0x4054') for n2 in range(n_ + 1, min(n_ + 3, ret_at))):
                fin_stmt_end = n_; break
        explicit = fin_stmt_end > fin_at + 6
        # epilogue after handler tail: pops (saved), pop ecx*, pop ebp, ret
        epi = txt[ret_at + 3:]
        if not epi or not epi[-1].startswith('ret'):
            raise Fail('epilogue')
        post_at = None
        if TRYCONT and self.x.get('cont_extended'):
            # code after the try statement (TRYCONT): everything between the handler stub and the
            # epilogue (pops, frame release, ret; one `mov eax, X` result load just before them)
            e0 = len(epi) - 1
            while e0 > 0 and re.fullmatch(r'pop e[a-z]{2}|mov esp, ebp', epi[e0 - 1]):
                e0 -= 1
            if e0 > 0 and epi[e0 - 1].startswith('mov eax, '):
                e0 -= 1
            if e0 > 0:
                post_at = (ret_at + 3, ret_at + 3 + e0)
                epi = epi[e0:]
        resreg = next((e_.split(', ')[1] for e_ in epi if e_.startswith('mov eax, ')), None)
        if any(e_ == 'mov esp, ebp' for e_ in epi) and not any(re.fullmatch(r'add esp, -.*', t_) for t_ in txt[:12]):
            pass
        self.frame = True
        self.nstack = N(epi[-1].split()[1]) // 4 if epi[-1] != 'ret' else 0
        self.stdcall = R in (4, 5)
        self.exit_addr = ins[fin_at][0]
        # an Exit before the try jumps straight to the epilogue after the handler tail
        self.exit_addrs = {ins[ret_at + 3][0]} if ret_at + 3 < len(ins) else set()
        self.end = ins[-1][0] + 1
        self.saved = saved
        self.plainfn = R in (8, 9)
        if self.stdcall:
            regs = {}
        elif self.plainfn:
            regs = {'eax': E('param', 0), 'edx': E('param', 1), 'ecx': E('param', 2)}
        else:
            regs = {'eax': E('self'), 'edx': E('param', 0), 'ecx': E('param', 1)}
        # setup between saved pushes and try: register copies and string-param spills/addrefs
        setup = txt[i:try_at]
        pre = []
        n = i
        while n < try_at:
            t = txt[n]
            mm = re.fullmatch(r'mov dword ptr \[ebp - (0x[0-9a-f]+|\d+)\], (e[a-z]{2})', t)
            if mm and regs.get(mm[2]) is not None and regs[mm[2]].k in ('param', 'self'):
                p = regs[mm[2]]
                self.slots[N(mm[1])] = p
                n += 1; continue
            mm = re.fullmatch(r'mov eax, dword ptr \[ebp \+ (0x[0-9a-f]+|\d+)\]', t)
            if mm and SPSTR and n + 1 < try_at and txt[n + 1] == 'call 0x4058b0' and N(mm[1]) in self.sclear:
                p = self.val(f'dword ptr [ebp + {mm[1]}]', regs); p.string = True; p.valuestring = True; n += 2; continue
            mm = re.fullmatch(r'mov eax, dword ptr \[ebp - (0x[0-9a-f]+|\d+)\]', t)
            if mm and n + 1 < try_at and txt[n + 1] == 'call 0x4058b0' and N(mm[1]) in self.slots and self.slots[N(mm[1])].k == 'param':
                p = self.slots[N(mm[1])]; p.string = True; p.valuestring = True; n += 2; continue
            mm = re.fullmatch(r'xor (e[a-z]{2}), (e[a-z]{2})', t)
            mm = mm if mm and mm[1] == mm[2] else None
            mslot = re.fullmatch(r'mov dword ptr \[ebp - (0x[0-9a-f]+|\d+)\], ' + mm[1], txt[n + 1]) if mm and n + 1 < try_at else None
            if mslot and explicit and TRYFIX and N(mslot[1]) not in cleared:
                break
            if mm and n + 1 < try_at and re.fullmatch(r'mov dword ptr \[ebp - (0x[0-9a-f]+|\d+)\], ' + mm[1], txt[n + 1]):
                n += 1
                while n < try_at and re.fullmatch(r'mov dword ptr \[ebp - (0x[0-9a-f]+|\d+)\], ' + mm[1], txt[n]):
                    n += 1
                continue
            mm = re.fullmatch(r'mov (ebx|esi|edi), (eax|edx|ecx)', t)
            if mm and regs.get(mm[2]) is not None:
                regs[mm[1]] = regs[mm[2]]; n += 1; continue
            mm = re.fullmatch(r'xor eax, eax', t)
            mz = re.fullmatch(r'mov dword ptr \[ebp - (0x[0-9a-f]+|\d+)\], eax', txt[n + 1]) if n + 1 < try_at else None
            if mm and mz and (not explicit or N(mz[1]) in cleared):
                n += 2; continue
            break
        pre = []
        if n < try_at:
            if not explicit:
                raise Fail('setup ' + txt[n])
            pre, regs = self.block(n, try_at, regs, set())
        for off in self.stringslots:
            self.slots[off].string = True
        if TRYFIX:
            regs = {r_: v_ for r_, v_ in regs.items() if r_ != 'eax'}
        body, regs2 = self.block(try_at + 5, fin_at, regs, set())
        body = self.fold_string_results(body)
        if explicit:
            keep = {r_: v_ for r_, v_ in regs.items() if r_ in ('ebx', 'esi', 'edi')}
            fin_body, _ = self.block(fin_at + 6, fin_stmt_end, dict(keep), set())
            body = self.fold_string_results(pre) + [('try', body, self.fold_string_results(fin_body))]
            regs2 = keep
        res = False
        if post_at is not None:
            keep = {r_: v_ for r_, v_ in regs2.items() if r_ in ('ebx', 'esi', 'edi')}
            post, regs3 = self.block(post_at[0], post_at[1], dict(keep), set())
            body = body + self.fold_string_results(post)
            regs2 = {**keep, **{r_: v_ for r_, v_ in regs3.items() if v_ is not None}}
            if not resreg and len(self.__dict__.get('fst', [])) == 1:  # an x87 value left on the stack is the result
                v = self.fst.pop()
                rt_ = 'Double' if getattr(v, 'double', False) else 'Single'
                if TRYRES and v.k == 'local' and self.only_stored(body, v):
                    # the frame slot read by fld after the finally is Result itself
                    self.result_slot = v
                    return self.result_stores(body), self.calls, self.pending, saved, dict(frame=True, nstack=self.nstack, stdcall=self.stdcall,
                                                                                           plain=self.plainfn, result=True, rtype=rt_)
                self.consume(v)
                body.append(('result', v)); res = True
                return body, self.calls, self.pending, saved, dict(frame=True, nstack=self.nstack, stdcall=self.stdcall, plain=self.plainfn, result=True,
                                                                     rtype='Double' if getattr(v, 'double', False) else 'Single')
        if resreg:
            v = self.val(resreg, regs2) if resreg.startswith('dword ptr [ebp') else regs2.get(resreg)
            if v is None:
                raise Fail('result register undefined')
            if TRYRES and resreg.startswith('dword ptr [ebp') and v.k == 'local' and self.only_stored(body, v):
                # the frame slot loaded into eax after the finally is Result itself (a function result
                # lives in the frame across the try): every store to it is Result := value
                self.result_slot = v
                return self.result_stores(body), self.calls, self.pending, saved, dict(frame=True, nstack=self.nstack, stdcall=self.stdcall, plain=self.plainfn, result=True)
            self.consume(v)
            body.append(('result', v)); res = True
        return body, self.calls, self.pending, saved, dict(frame=True, nstack=self.nstack, stdcall=self.stdcall, plain=self.plainfn, result=res)

    def only_stored(self, body, v):
        """v occurs only as the target of store_local statements (it is never read)."""
        found = [False]

        def f(e):
            if e is v:
                found[0] = True

        def walk(tree):
            for st in tree:
                es = gb._exprs_of_stmt(st, self.calls)
                if st[0] == 'store_local' and st[1] is v:
                    es = [st[2]]
                for e in es:
                    gb._walk_e(e, self.calls, f, set())
                for ch in gb._children(st):
                    walk(ch)
        walk(body)
        return not found[0]

    def fold_string_results(self, body):
        """`F(args, @L)` where L is a string local -> `L := F(args)` (string function result)."""
        out = []
        for st in body:
            if st[0] == 'call':
                c = self.calls[st[1]]
                if c['args'] and c['args'][-1].k == 'addr' and c['args'][-1].a[0].k == 'local' and getattr(c['args'][-1].a[0], 'string', False):
                    slot = c['args'][-1].a[0]
                    c['args'] = c['args'][:-1]
                    ret = c.get('ret_e') or E('ret', st[1])
                    ret.string = True
                    c['ret_e'] = ret
                    c['strres'] = True
                    if st[1] in self.pending:
                        self.pending.remove(st[1])
                    out.append(('store_local', slot, ret))
                    continue
            if st[0] == 'if':
                out.append(('if', st[1], self.fold_string_results(st[2]), self.fold_string_results(st[3]) if st[3] is not None else None))
                continue
            if st[0] == 'for':
                out.append(('for', st[1], st[2], self.fold_string_results(st[3])))
                continue
            out.append(st)
        return out


INLINE = __import__('os').environ.get('INLINE', '1') == '1'
TRYFIX = __import__('os').environ.get('TRYFIX', '1') == '1'


def occurrences(body, calls, target):
    seen, n = set(), [0]

    def f(e):
        if e is target:
            n[0] += 1

    def walk(t):
        for st in t:
            if st[0] == 'call':
                if st[1] in seen:
                    continue
                seen.add(st[1])
            for e in gb._exprs_of_stmt(st, calls):
                gb._walk_e(e, calls, f, seen)
            for ch in gb._children(st):
                walk(ch)
    walk(body)
    return n[0]


def inline_string_temps(body, calls):
    """A string slot written once by a call result and read once is a compiler temporary of a
    nested call: F(G(a), G(b)). Put the call back into the expression that reads it."""
    n = 0
    changed = True
    while changed:
        changed = False

        def lists(t):
            yield t
            for st in t:
                for ch in gb._children(st):
                    yield from lists(ch)
        for lst in list(lists(body)):
            for i, st in enumerate(lst):
                if st[0] != 'store_local' or st[2].k != 'ret' or not getattr(st[1], 'string', False):
                    continue
                slot, v = st[1], st[2]
                writes = sum(1 for l2 in lists(body) for s2 in l2 if s2[0] == 'store_local' and s2[1] is slot)
                reads = occurrences(body, calls, slot) - writes
                if writes != 1 or reads != 1:
                    continue
                if not any(gb._occ(s2, calls, slot) for s2 in lst[i + 1:]):
                    continue
                del lst[i]
                gb._replace(body, calls, slot, v)
                n += 1; changed = True
                break
            if changed:
                break
    return n


def emit(x, lifted):
    body_tree, calls, pending, saved, fr = lifted
    if INLINE:
        inline_string_temps(body_tree, calls)
    if gb.TEMPS or gb.RETTEMPS:
        body_tree, nt = gb.introduce_temps(body_tree, calls, pending, ('field', 'ret', 'glob') if gb.TEMPS else ('ret',))
        if gb.TEMPS and not nt:
            return None
    flat = []

    def walk(t):
        for s in t:
            if s[0] == 'if':
                walk(s[2]); walk(s[3] or [])
            elif s[0] == 'try':
                walk(s[1]); walk(s[2])
            elif s[0] == 'for':
                walk(s[3])
            elif s[0] not in ('exit_if', 'break', 'exit'):
                flat.append(s)
    walk(body_tree)
    return gm.emit(x, (flat, calls, pending, saved), 0, structured=(body_tree, gb.cond_text), frame=fr)


SPSTR = os.environ.get('SPSTR', '1') == '1'
TRYTAIL = os.environ.get('TRYTAIL', '1') == '1'
TRYRES = os.environ.get('TRYRES', '1') == '1'
TRYCONT = os.environ.get('TRYCONT', '1') == '1'
TRYFIN2 = os.environ.get('TRYFIN2', '1') == '1'
_STARTS = None


def _index_starts():
    """Every address at which the working index, the fixed index or the ledger starts something."""
    global _STARTS
    if _STARTS is None:
        root = Path(__file__).resolve().parents[2]
        s = set()
        for r in json.loads((root / 'decomp/reference/native_index_v2.json').read_bytes())['rows']:
            s.add(int(r['va']))
            for q in (r.get('ranges') or []) + (r.get('candidate_ranges') or []):
                s.add(int(q['start'] if isinstance(q, dict) else q[0]))
        for k, v in json.loads((root / 'decomp/reference/native_ranges.json').read_bytes())['ranges'].items():
            s.add(int(k))
            for c in v.get('chunks', []):
                s.add(int(c['start']))
        taken = [tuple(r) for f in json.loads((root / 'recovery/accepted.json').read_bytes())['functions'] for r in f['ranges']]
        _STARTS = (s, taken)
    return _STARTS


def extend_cont(x):
    """Ownership rule for code after a try/finally that the index entry leaves out (TRYCONT).

    The entry ends at the `ret` that leaves its finally block; the routine continues after the
    handler stub (`jmp @HandleFinally; jmp <finally>`) with the code after the try statement.
    The bytes are taken into the routine only when all of these hold:
    - the entry's own continuation (`push <addr>` before the finally block) is exactly the address
      after the handler stub, so the routine itself jumps there;
    - decoding from there reaches the routine's last `ret` with every jump target inside the
      extended routine (further try/finally stubs of the same routine included);
    - no row of the working or fixed index, and no accepted ledger range, starts or lies inside
      the added bytes.
    The exactly compiled body must then reproduce every added byte (the prover's job)."""
    import capstone
    from image import IMG, B
    if not x['asm'] or x['asm'][-1].strip() != 'ret':
        return x
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    va, end = x['va'], x['va'] + x['size']
    stub = list(md.disasm(bytes(IMG[end - B:end - B + 10]), end))[:2]
    if len(stub) != 2 or f'{stub[0].mnemonic} {stub[0].op_str}' != 'jmp 0x404d1c' or stub[1].mnemonic != 'jmp':
        return x
    cont = stub[1].address + stub[1].size
    if not any(a.strip() == f'push {hex(cont)}' for a in x['asm']):
        return x
    pushes = {cont}
    out = []
    pc, reach, limit = cont, cont, cont + 0x800
    for i in md.disasm(bytes(IMG[cont - B:limit - B]), cont):
        if i.address != pc:
            return x
        out.append(i); pc = i.address + i.size
        m, op = i.mnemonic, i.op_str
        if m == 'push' and re.fullmatch(r'0x[0-9a-f]+', op) and va < int(op, 16) < limit:
            pushes.add(int(op, 16)); reach = max(reach, int(op, 16))
        if (m.startswith('j') or m == 'call') and re.fullmatch(r'0x[0-9a-f]+', op):
            t = int(op, 16)
            if m != 'call' and t != 0x404d1c:
                if not (va <= t < limit):
                    return x  # a jump out of the routine: not this rule
                reach = max(reach, t)
        if m.startswith('j') and not re.fullmatch(r'0x[0-9a-f]+', op):
            return x  # indirect jump
        if m in ('ret', 'retn') and pc > reach:
            nxt = list(md.disasm(bytes(IMG[pc - B:pc - B + 10]), pc))[:2]
            if (len(nxt) == 2 and f'{nxt[0].mnemonic} {nxt[0].op_str}' == 'jmp 0x404d1c' and nxt[1].mnemonic == 'jmp'
                    and nxt[1].address + nxt[1].size in pushes):
                continue  # another finally block of the same routine
            break
    else:
        return x
    if not out or out[-1].mnemonic not in ('ret', 'retn') or pc <= reach:
        return x
    starts, taken = _index_starts()
    if any(end < s < pc for s in starts) or any(a < pc and end < b for a, b in taken):
        return x
    size = pc - va
    asm = x['asm'] + [f'{i.mnemonic} {i.op_str}' for i in stub]
    asm += [f'{i.mnemonic} {i.op_str}' for i in out]
    return dict(x, size=size, asm=asm, hex=x['hex'] + bytes(IMG[end - B:pc - B]).hex(),
                tail_extended=size - x['size'], cont_extended=True)


def extend_tail(x):
    """An entry that ends at the `ret` of the finally block lacks its handler tail
    (`jmp @HandleFinally; jmp <finally>; <pops>; ret`). Decode the tail from the native image and
    extend the entry over it; the prover and the ownership step then see the whole routine."""
    import capstone
    from image import IMG, B
    if not x['asm'] or x['asm'][-1].strip() != 'ret':
        return x
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    end = x['va'] + x['size']
    tail = list(md.disasm(bytes(IMG[end - B:end - B + 64]), end))
    if len(tail) < 3 or f'{tail[0].mnemonic} {tail[0].op_str}' != 'jmp 0x404d1c' or tail[1].mnemonic != 'jmp':
        return x
    n = 2
    while n < len(tail) and tail[n].mnemonic in ('pop', 'mov') and n < 12:
        n += 1
    if n >= len(tail) or tail[n].mnemonic != 'ret':
        return x
    n += 1
    size = tail[n - 1].address + tail[n - 1].size - x['va']
    x = dict(x, size=size, asm=x['asm'] + [f'{i.mnemonic} {i.op_str}' for i in tail[:n]],
             hex=x['hex'] + bytes(IMG[end - B:x['va'] + size - B]).hex(), tail_extended=size - x['size'])
    return x


if __name__ == '__main__':
    import collections
    src0 = json.loads(Path(SRCFILE).read_bytes())
    src = [extend_tail(x) for x in src0] if TRYTAIL else src0
    src = gm.prepare([extend_cont(x) if TRYCONT and not x.get('tail_extended') else x for x in src])
    out, why = [], collections.Counter()
    for x in src:
        try:
            L = TryLifter(x)
            out.append(emit(x, L.run()))
        except gb.Fail as e:
            why[str(e)[:26]] += 1
        except (AssertionError, KeyError, IndexError, StopIteration) as e:
            why['err ' + type(e).__name__] += 1
    (Path(os.environ.get('LIFT_OUT', '.')) / f'try{R}.json').write_text(json.dumps([o for o in out if o], indent=0))
    print(len(out), sum(o['size'] for o in out if o), why.most_common(10))
