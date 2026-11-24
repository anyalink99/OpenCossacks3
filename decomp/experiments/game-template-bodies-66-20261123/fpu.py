"""x87 floating point for the lifters: a symbolic FPU stack inside gen_br.Lifter.block.

Delphi 7 evaluates Single/Double expressions on the x87 stack:
  fld X / fild I          push X (Single field, global, slot, stack parameter, constant) / Integer I
  fadd|fsub|fmul|fdiv M   top := top op M       (fsubr/fdivr: M op top; fiadd.. with Integer M)
  faddp|fsubp|fmulp|fdivp st(1)                 st1 op st0, pop (…rp: st0 op st1)
  fchs / fabs / fsqrt / fmul st(0)              -top / Abs / Sqrt / Sqr
  fstp M; wait            store and pop         (add esp, -4; fstp dword ptr [esp]: Single argument)
  fcomp M; fnstsw ax; sahf; jcc                 a float comparison (folded into ('fcmp', M) first)
A value left on the stack at the end is a Single function result. Constants are CODE dwords or
qwords after the routine; their compiled copies are bound by value in the prover.
"""
import re
import struct
from decimal import Decimal, localcontext
from fractions import Fraction

from gen_meth import E, Fail, N, kind
from image import B, IMG

import os
FRESULT = os.environ.get('FRESULT', '1') == '1'
WIDTH = {'dword': 4, 'qword': 8, 'tbyte': 10, 'xword': 10}
ARITH = {'fadd': '+', 'fsub': '-', 'fmul': '*', 'fdiv': '/', 'fiadd': '+', 'fisub': '-', 'fimul': '*', 'fidiv': '/'}
REV = {'fsubr': '-', 'fdivr': '/', 'fisubr': '-', 'fidivr': '/'}
POP = {'faddp': '+', 'fsubp': '-', 'fmulp': '*', 'fdivp': '/'}
POPR = {'fsubrp': '-', 'fdivrp': '/'}
FUNC = {'fchs': 'neg', 'fabs': 'Abs', 'fsqrt': 'Sqrt'}


def fold_compares(ins):
    """fcomp M; fnstsw ax; sahf; jcc -> ('fcmp', M); jcc (one instruction at fcomp's address)."""
    out, i = [], 0
    while i < len(ins):
        a, mn, op = ins[i]
        if mn in ('fcomp', 'fcompp', 'ficomp') and i + 3 < len(ins) and ins[i + 1][1:] == ('fnstsw', 'ax') and ins[i + 2][1] == 'sahf' \
                and ins[i + 3][1].startswith('j'):
            out.append((a, 'fcmp', f'{mn}|{op}'))
            i += 3
            continue
        out.append((a, mn, op))
        i += 1
    return out


def const(addr, width):
    if kind(addr) != 'CODE':
        return None
    raw = bytes(IMG[addr - B:addr - B + width])
    if width == 4:
        v = struct.unpack('<f', raw)[0]
    elif width == 8:
        v = struct.unpack('<d', raw)[0]
    else:
        mant, se = struct.unpack('<QH', raw)
        exp = se & 0x7fff
        if exp in (0, 0x7fff):
            return None
        v = (-1 if se & 0x8000 else 1) * Fraction(mant) * Fraction(2) ** (exp - 16383 - 63)
    e = E('fconst', v, width)
    e.single = True
    return e


def text(e):
    """Exact decimal of a binary float, so Delphi stores the same value."""
    v = e.a[0]
    if isinstance(v, Fraction):
        with localcontext() as ctx:
            ctx.prec = 200
            d = Decimal(v.numerator) / Decimal(v.denominator)
        s = format(d.normalize(), 'f')
    else:
        s = format(Decimal(v), 'f')
    if '.' not in s:
        s += '.0'
    return s if not s.startswith('-') else f'({s})'


class FPU:
    """Mixin for gen_br.Lifter: `fpu_step` executes one x87 instruction on self.fst."""

    def fmem(self, op, regs, integer=False):
        m = re.fullmatch(r'(dword|qword|tbyte|xword|word) ptr \[(.+)\]', op)
        if not m:
            raise Fail('fpu operand')
        width, inner = WIDTH.get(m[1], 2), m[2]
        if re.fullmatch(r'0x[0-9a-f]+', inner) and kind(N(inner)) == 'CODE':
            c = const(N(inner), width)
            if c is None:
                raise Fail('fpu constant')
            return c
        if inner == 'esp' and getattr(self, 'espslots', None) is not None and not getattr(self, '_pushes', None):
            inner = 'esp + 0'  # the esp local at offset 0
        if width not in (4, 8) or inner == 'esp':
            raise Fail('fpu width')
        v = self.val(f'dword ptr [{inner}]', regs)
        if v.k == 'field' and width == 8:
            v.a = (v.a[0], v.a[1], 8)
        if not integer:
            if width == 8:
                v.double = True
            else:
                v.single = True
        self.consume(v)
        return v

    def fpu_step(self, mn, ops, regs, out, pushes, ins, i, stop):
        """Execute ins[i - 1] (mn ops); returns the index of the next instruction."""
        fst = self.__dict__.setdefault('fst', [])
        if mn == 'wait':
            return i
        if mn in ('fld', 'fild'):
            if ops.startswith('st('):
                raise Fail('fld st')
            fst.append(self.fmem(ops, regs, integer=mn == 'fild'))
            return i
        if not fst and FRESULT and self.calls and self.calls[-1].get('ret_e') is not None and (len(self.calls) - 1) in self.pending:
            # a Single function result is left in st(0) by the last call
            v = self.calls[-1]['ret_e']; v.single = True; self.consume(v)
            fst.append(v)
        if not fst:
            raise Fail('fpu empty')
        if mn in ARITH and '[' in ops:
            fst[-1] = self._f(E('bin', ARITH[mn], fst[-1], self.fmem(ops, regs, integer=mn.startswith('fi'))))
            return i
        if mn in REV and '[' in ops:
            fst[-1] = self._f(E('bin', REV[mn], self.fmem(ops, regs, integer=mn.startswith('fi')), fst[-1]))
            return i
        if mn in POP or mn in POPR:
            if ops not in ('st(1)', 'st(1), st(0)') or len(fst) < 2:
                raise Fail('fpu pop form')
            b, a = fst.pop(), fst.pop()
            fst.append(self._f(E('bin', POP[mn], a, b) if mn in POP else E('bin', POPR[mn], b, a)))
            return i
        if mn == 'fmul' and ops == 'st(0)':
            fst[-1] = self._f(E('un', 'Sqr', fst[-1]))
            return i
        if mn in FUNC and not ops:
            fst[-1] = self._f(E('un', FUNC[mn], fst[-1]))
            return i
        if mn == 'fxch' and ops in ('st(1)', '') and len(fst) >= 2:
            fst[-1], fst[-2] = fst[-2], fst[-1]
            return i
        if mn == 'fstp':
            v = fst.pop()
            m = re.fullmatch(r'(dword|qword) ptr \[(.+)\]', ops)
            if m and m[2] == 'esp' and getattr(self, 'espslots', None) is not None and not getattr(self, '_pushes', None):
                m = re.fullmatch(r'(dword|qword) ptr \[(.+)\]', ops.replace('[esp]', '[esp + 0]'))  # esp local at offset 0
            if not m or m[2] == 'esp':
                raise Fail('fstp target')
            dst = self.val(f'dword ptr [{m[2]}]', regs)
            if dst.k == 'field':
                if m[1] == 'qword':
                    dst.a = (dst.a[0], dst.a[1], 8); dst.double = True
                else:
                    dst.single = True
                dst.a[0].used_as_obj = True
                out.append(('store', dst, v))
            elif dst.k == 'glob':
                dst.single = True
                out.append(('gstore', dst.a[0], v, 4 if m[1] == 'dword' else 8, 'Single' if m[1] == 'dword' else 'Double'))
            elif dst.k == 'local':
                dst.single = True
                out.append(('store_local', dst, v))
            else:
                raise Fail('fstp kind')
            return i
        raise Fail('fpu ' + mn)

    @staticmethod
    def _f(e):
        e.single = True
        return e

    def fpu_push(self, ops, ins, i, stop, pushes):
        """`add esp, -4|-8` then `fstp dword|qword ptr [esp]`: a Single/Double argument."""
        fst = self.__dict__.setdefault('fst', [])
        w = {'esp, -4': 'dword', 'esp, -8': 'qword', 'esp, -0xc': 'xword'}.get(ops)
        if (w is not None and i < stop and ins[i][1:] == ('fstp', f'{w} ptr [esp]') and not fst and FRESULT and self.calls
                and self.calls[-1].get('ret_e') is not None and (len(self.calls) - 1) in self.pending):
            # the argument is the Single result the last call left in st(0)
            r_ = self.calls[-1]['ret_e']; r_.single = True; self.consume(r_); fst.append(r_)
        if w is None or i >= stop or ins[i][1:] != ('fstp', f'{w} ptr [esp]') or not fst:
            return None
        v = fst.pop()
        if v.k != 'fconst' and not getattr(v, 'single', False) and not getattr(v, 'double', False):
            v.single = True
        v.argt = {'dword': 'Single', 'qword': 'Double', 'xword': 'Extended'}[w]
        pushes.append(v)
        return i + 1 + (1 if i + 1 < stop and ins[i + 1][1] == 'wait' else 0)
