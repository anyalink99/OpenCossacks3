"""Frame lifter: routines with a stack frame (push ebp; mov ebp, esp) and no try/finally.

    python gen_frame.py VARIANT POOL.json        (writes frame<VARIANT>.json into LIFT_OUT)

Delphi gives a routine a frame when it keeps locals on the stack (`add esp, -N` or `push ecx`),
when it has stack parameters, or when Result lives in a slot. The prologue's allocation becomes
the slots L<offset>; register parameters stored into a slot before the body are those parameters
(the compiler homes them there); a slot loaded into eax just before the epilogue is Result, and
stores to it become `Result := ...`. Exits jump to that load (or to the epilogue).

VARIANT: bit 0 = function (Result), VARIANT // 2 = convention: 0 method (eax = Self, edx/ecx
params), 1 plain routine (eax/edx/ecx params), 2 stdcall (stack parameters only).
Slots are reused from gen_try.TryLifter; everything else is gen_br.Lifter.
"""
import json
import os
import re
import sys
from pathlib import Path

R = int(sys.argv[1]) if len(sys.argv) > 1 else 0
SRCFILE = sys.argv[2] if len(sys.argv) > 2 else ''
sys.argv = [sys.argv[0], '0', SRCFILE]
import gen_br as gb
import gen_meth as gm
import gen_try as gt
from gen_br import E, Fail, N

FUNC = bool(R & 1)
FBOOLRES = os.environ.get('FBOOLRES', '1') == '1'
CONV = R // 2
VALREC = os.environ.get('VALREC', '1') == '1'


class FrameLifter(gt.TryLifter):
    def run(self):
        ins = self.ins
        txt = [f'{m} {o}'.strip() for _, m, o in ins]
        self.isfunc = FUNC
        if txt[:2] != ['push ebp', 'mov ebp, esp']:
            raise Fail('no frame')
        if any('fs:' in t for t in txt) and not (gb.TRYEXC and txt.count('mov dword ptr fs:[eax], esp') == txt.count('jmp 0x404a68')
                                                 and 'jmp 0x404d1c' not in txt):
            raise Fail('try frame')
        i, nslot = 2, 0
        self.slots, self.stringslots = {}, set()
        while txt[i] == 'push ecx':
            nslot += 1; self.slots[4 * nslot] = E('local', f'L{4 * nslot:X}'); i += 1
        m = re.fullmatch(r'add esp, (-?)(0x[0-9a-f]+|\d+)', txt[i])
        if m:
            amount = N(m[2]) if m[1] else (1 << 32) - N(m[2])
            if amount <= 0 or amount > 0x1000 or amount % 4:
                raise Fail('stack size')
            for _ in range(amount // 4):
                nslot += 1; self.slots[4 * nslot] = E('local', f'L{4 * nslot:X}')
            i += 1
        self.frame_size = 4 * nslot
        saved = []
        while ins[i][1] == 'push' and ins[i][2] in ('ebx', 'esi', 'edi'):
            saved.append(ins[i][2]); i += 1
        # epilogue: [mov eax, Result slot] pops(saved) (mov esp, ebp | pop ecx*) pop ebp ret[N]
        j = len(ins) - 1
        if not txt[j].startswith('ret') or txt[j - 1] != 'pop ebp':
            raise Fail('frame epilogue')
        self.nstack = N(txt[j].split()[1]) // 4 if txt[j] != 'ret' else 0
        k = j - 2
        if txt[k] == 'mov esp, ebp':
            k -= 1
        else:
            while k > i and txt[k] == 'pop ecx':
                k -= 1
        pops = []
        while k > i and re.fullmatch(r'pop (ebx|esi|edi)', txt[k]):
            pops.append(txt[k][4:]); k -= 1
        if pops != saved:  # walking back from ret, the first pop met undoes the first push
            raise Fail('frame pops')
        epi = k + 1
        mres = re.fullmatch(r'mov eax, dword ptr \[ebp - (0x[0-9a-f]+|\d+)\]', txt[k])
        if FUNC and mres:
            self.result_slot = N(mres[1]); body_end = k
        elif FUNC:
            self.result_slot = None; body_end = epi
        else:
            if mres:
                raise Fail('result slot in procedure')
            body_end = epi
        self.frame = True
        self.stdcall = CONV == 2
        self.plainfn = CONV == 1
        if CONV == 2 and not self.nstack:
            raise Fail('stdcall without stack params')
        self.exit_addr = ins[body_end][0]
        self.end = ins[-1][0] + 1
        self.saved = saved
        regs = {} if CONV == 2 else ({'eax': E('param', 0), 'edx': E('param', 1), 'ecx': E('param', 2)} if CONV == 1
                                     else {'eax': E('self'), 'edx': E('param', 0), 'ecx': E('param', 1)})
        if gb.BYTEP:
            # a register parameter parked in ebx is a byte parameter (variant, as in gen_br)
            for t_ in txt[i:min(body_end, i + 8)]:
                mp_ = re.fullmatch(r'mov ebx, (edx|ecx)', t_)
                if mp_ and regs.get(mp_[1]) is not None and regs[mp_[1]].k == 'param':
                    regs[mp_[1]].byteparam = True
                    break
        # parameters homed into slots, and register copies, before the body
        n = i
        while n < body_end:
            mm = re.fullmatch(r'mov dword ptr \[ebp - (0x[0-9a-f]+|\d+)\], (eax|edx|ecx)', txt[n])
            if mm and regs.get(mm[2]) is not None and regs[mm[2]].k in ('param', 'self') and N(mm[1]) in self.slots \
                    and self.slots[N(mm[1])].k == 'local' and N(mm[1]) != getattr(self, 'result_slot', None):
                self.slots[N(mm[1])] = regs[mm[2]]; n += 1; continue
            break
        # a record parameter passed by value: the callee copies it into its frame (VALREC):
        # mov esi, P ; lea edi, [ebp - M] ; movsd * k -- P is a record of 4k bytes, [ebp - M + b] its field b
        while VALREC and n + 2 < body_end:
            mv = re.fullmatch(r'mov esi, (dword ptr \[ebp \+ (?:0x[0-9a-f]+|\d+)\]|eax|edx|ecx)', txt[n])
            ml = re.fullmatch(r'lea edi, \[ebp - (0x[0-9a-f]+|\d+)\]', txt[n + 1])
            if not mv or not ml or 'esi' not in saved or 'edi' not in saved:
                break
            k_ = 0
            while n + 2 + k_ < body_end and txt[n + 2 + k_] == 'movsd dword ptr es:[edi], dword ptr [esi]':
                k_ += 1
            if not 2 <= k_ <= 8:
                break
            p_ = self.val(mv[1], regs) if mv[1].startswith('dword') else regs.get(mv[1])
            m_ = N(ml[1])
            if p_ is None or p_.k not in ('param', 'sparam') or any(o_ in self.slots and self.slots[o_].k != 'local' for o_ in range(m_ - 4 * k_ + 4, m_ + 1, 4)):
                raise Fail('value record')
            p_.valrec = 4 * k_; p_.used_as_obj = True
            for b_ in range(0, 4 * k_, 4):
                self.slots[m_ - b_] = E('field', p_, b_, 4)
            n += 2 + k_
        if getattr(self, 'result_slot', None) is not None:
            self.slots.setdefault(self.result_slot, E('local', 'RES'))
            self.result_e = self.slots[self.result_slot]
            self.result_e.k = 'local'
        body, regs2 = self.block(n, body_end, regs, set())
        # an address-taken slot is a record or array reaching up to the next slot used (or ebp)
        used = sorted(o for o, e in self.slots.items() if e.k == 'local' and (getattr(e, 'addrtaken', False) or o in self.touched()))
        for o in used:
            e = self.slots[o]
            if getattr(e, 'addrtaken', False):
                size = o - max([u for u in used if u < o], default=0)
                if size > 4:
                    e.arrsize = size
        res, rtype = False, 'Integer'
        if FUNC:
            if getattr(self, 'result_slot', None) is not None:
                body = self.result_stores(body)
                res = True
            elif regs2.get('eax') is None and len(self.__dict__.get('fst', [])) == 1:
                v = self.fst.pop(); self.consume(v); body.append(('result', v)); res = True
                rtype = 'Double' if getattr(v, 'double', False) else 'Single'
            else:
                v = regs2.get('eax')
                li = getattr(self, 'last_if', None)
                if v is None and body and li and body[-1] is li[0] and li[2] is not None and li[1].get('eax') is not None                         and li[2].get('eax') is not None and not any(st[0] == 'exit_if' for st in body):
                    # if C then Result := X else Result := Y (both branches leave the value in eax)
                    for branch, rr in ((li[0][2], li[1]), (li[0][3], li[2])):
                        self.consume(rr['eax']); branch.append(('result', rr['eax']))
                else:
                    if v is None or any(st[0] == 'exit_if' for st in body):
                        raise Fail('no result')
                    self.consume(v); body.append(('result', v))
                res = True
            if FBOOLRES and rtype == 'Integer':
                # results that are all 0/1 with at least one written as al: a Boolean function
                rs_ = []

                def walk_(t_):
                    for s_ in t_:
                        if s_[0] == 'result':
                            rs_.append(s_[1])
                        for ch_ in gb._children(s_):
                            walk_(ch_)
                walk_(body)
                if rs_ and all(v_.k == 'imm' and v_.a[0] in (0, 1) for v_ in rs_) and any(getattr(v_, 'byte', False) for v_ in rs_):
                    for v_ in rs_:
                        v_.boolres = True
                    rtype = 'Boolean'
        if self.__dict__.get('fst'):
            raise Fail('fpu left')
        return body, self.calls, self.pending, saved, dict(frame=True, nstack=self.nstack, stdcall=self.stdcall, plain=self.plainfn, result=res, rtype=rtype)

    def touched(self):
        """Slot offsets that the body reads or writes directly."""
        out = set()
        for _, mn, op in self.ins:
            for m in re.finditer(r'\[ebp - (0x[0-9a-f]+|\d+)\]', op):
                out.add(N(m[1]))
        return out

    def result_stores(self, body):
        """Stores to the Result slot are `Result := v`; any other use of the slot fails."""
        out = []
        for st in body:
            if st[0] == 'store_local' and st[1] is self.result_e:
                out.append(('result', st[2])); continue
            if st[0] == 'if':
                out.append(('if', st[1], self.result_stores(st[2]), self.result_stores(st[3]) if st[3] is not None else None)); continue
            if st[0] == 'for':
                out.append(('for', st[1], st[2], self.result_stores(st[3]))); continue
            out.append(st)
        return out


if __name__ == '__main__':
    import collections
    src = gm.prepare(json.loads(Path(SRCFILE).read_bytes()))
    out, why = [], collections.Counter()
    for x in src:
        try:
            out.append(gt.emit(x, FrameLifter(x).run()))
        except Fail as e:
            why[str(e)[:26]] += 1
        except (AssertionError, KeyError, IndexError, StopIteration, TypeError) as e:
            why['err ' + type(e).__name__] += 1
    (Path(os.environ.get('LIFT_OUT', '.')) / f'frame{R}.json').write_text(json.dumps([o for o in out if o], indent=0))
    print(len([o for o in out if o]), sum(o['size'] for o in out if o), why.most_common(10))
