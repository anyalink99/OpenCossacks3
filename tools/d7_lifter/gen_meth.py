"""Round 14: symbolic lifter for straight-line methods (no branches): calls, virtual calls, field stores.

Registers hold symbolic values (Self, parameters A/B, field chains, globals, constants, call results).
Calls become statements or nested expressions; stores become assignments. Types are inferred from use.
"""
import json, os, re, sys
from pathlib import Path
HERE = Path(__file__).parent
R = int(sys.argv[1]) if len(sys.argv) > 1 else 0
SRC = json.loads(Path(sys.argv[2]).read_bytes()) if len(sys.argv) > 2 and __name__ == '__main__' else []
OUT = Path(os.environ.get('LIFT_OUT', '.'))
sys.argv = sys.argv[:2]
from image import kind, lit, pas
H = lambda v: '%08X' % v
N = lambda t: int(t, 16) if t.startswith('0x') else int(t)
REG32 = {'eax', 'ebx', 'ecx', 'edx', 'esi', 'edi', 'ebp'}
LOW = {'al': 'eax', 'bl': 'ebx', 'cl': 'ecx', 'dl': 'edx'}
BASIC = {'Integer', 'Cardinal', 'Byte', 'Word', 'SmallInt', 'ShortInt', 'Boolean', 'Single', 'AnsiString', 'Pointer'}


import os
ALIAS = os.environ.get('ALIAS', '1') == '1'
TWOPASS = os.environ.get('TWOPASS', '1') == '1'
CMPFIX = os.environ.get('CMPFIX', '1') == '1'
# objectness belongs to an object path: if one use of a path (field chain, results of one call
# target, a parameter) is an object, every use of it is (one declaration, one view)
PATHOBJ = os.environ.get('PATHOBJ', '1') == '1'
CLSMETH = os.environ.get('CLSMETH', '1') == '1'
MPTR = os.environ.get('MPTR', '1') == '1'
STOREBOOL = os.environ.get('STOREBOOL', '1') == '1'
VIEWCAST = os.environ.get('VIEWCAST', '1') == '1'
USIGBYTE = os.environ.get('USIGBYTE', '1') == '1'
# a local holding a constructed object whose fields are used takes the object path's view (the
# constructor's class has no fields); the constructor result is cast to it
CTORVIEW = os.environ.get('CTORVIEW', '1') == '1'
BOOLFIX = os.environ.get('BOOLFIX', '1') == '1'
OBJVER = [0]
ORC = os.environ.get('ORC', '1') == '1'
if ORC:
    import class_resolver as CR
CELLS = os.environ.get('CELLS', '1') == '1'
RECVIEW = os.environ.get('RECVIEW', '1') == '1'
CLSVAL = os.environ.get('CLSVAL', '1') == '1'


UNIFY = __import__('os').environ.get('UNIFY', '1') == '1'


ISOP = __import__('os').environ.get('ISOP', '1') == '1'
STORETYPE = __import__('os').environ.get('STORETYPE', '1') == '1'
BYTEBOOL = __import__('os').environ.get('BYTEBOOL', '1') == '1'
DBLFIELD = __import__('os').environ.get('DBLFIELD', '1') == '1'
ASSIGNED = __import__('os').environ.get('ASSIGNED', '0') == '1'
VARINT = __import__('os').environ.get('VARINT', '1') == '1'
LSTRFIELD = __import__('os').environ.get('LSTRFIELD', '1') == '1'
SINGLEWIN = __import__('os').environ.get('SINGLEWIN', '1') == '1'
BOOLWIN = __import__('os').environ.get('BOOLWIN', '1') == '1'
EMPTYTHEN = __import__('os').environ.get('EMPTYTHEN', '1') == '1'
OBJPLUS = __import__('os').environ.get('OBJPLUS', '1') == '1'
OBJRES = __import__('os').environ.get('OBJRES', '1') == '1'
ADDRSIZE = __import__('os').environ.get('ADDRSIZE', '1') == '1'
NOPAD = __import__('os').environ.get('NOPAD', '1') == '1'
RECGLOB = __import__('os').environ.get('RECGLOB', '1') == '1'
BYTESET = __import__('os').environ.get('BYTESET', '1') == '1'
ASOP = __import__('os').environ.get('ASOP', '1') == '1'
ESPMEM = __import__('os').environ.get('ESPMEM', '0') == '1'
USIG = __import__('os').environ.get('USIG', '1') == '1'
_DECL = re.compile(r'(function|procedure) (dep_[0-9A-F]{8})(\(.*?\))?(: [\w.]+)?;(.*)$')


def merge_decls(pl):
    """Keep one declaration per plain routine when its declarations differ only in being a
    procedure or a function (Delphi calls a function as a statement) or in an Integer result
    against a typed one."""
    groups = {}
    for p in pl:
        m = _DECL.fullmatch(p)
        if m:
            groups.setdefault(m[2], []).append((p, m))
    drop = set()
    for name, ds in groups.items():
        if len(ds) < 2 or len({(m[3] or '', m[5]) for _, m in ds}) != 1:
            continue
        fn = [(p, m) for p, m in ds if m[1] == 'function']
        if not fn:
            continue
        typed = [(p, m) for p, m in fn if m[4] != ': Integer']
        if len({m[4] for _, m in typed}) > 1:
            continue
        keep = (typed or fn)[0][0]
        drop |= {p for p, _ in ds if p != keep}
    return [p for p in pl if p not in drop]


def prepare(src):
    """Fold imported-data cells ({$G+}) when CELLS=1; see cells.py."""
    if CELLS:
        import cells
        cells.prepare(src)
    return src


prepare(SRC)


class Fail(Exception):
    pass


class E:
    """Symbolic value."""
    def __init__(self, kind_, *a):
        self.k, self.a = kind_, a
        self._uao = False

    @property
    def used_as_obj(self):
        return self._uao

    @used_as_obj.setter
    def used_as_obj(self, v):
        if v and not self._uao:
            OBJVER[0] += 1
        self._uao = v
        al = self.__dict__.get('alias')
        if v and al is not None and ALIAS:
            al.used_as_obj = True

    def key(self):
        if self.k == 'field':
            return ('field', self.a[0].key(), self.a[1])
        return (self.k,) + tuple(x.key() if isinstance(x, E) else x for x in self.a)


def lift(x, variant):
    asm = [a.strip() for a in x['asm']]
    regs = {'eax': E('self'), 'edx': E('param', 0), 'ecx': E('param', 1)}
    stmts, calls, objs = [], [], {}
    events = []
    saved = []
    i = 0
    # prologue pushes
    while i < len(asm) and re.fullmatch(r'push (ebx|esi|edi|ebp)', asm[i]):
        saved.append(asm[i].split()[1]); i += 1
    if 'ebp' in saved:
        raise Fail('frame')
    loaded = set()
    pushes = []
    pending = []  # call results not yet consumed: index into calls

    def val(op):
        op = op.strip()
        if op in REG32:
            v = regs.get(op)
            if v is None:
                raise Fail('undefined ' + op)
            return v
        if op in LOW:
            v = regs.get(LOW[op])
            if v is None:
                raise Fail('undefined ' + op)
            return v
        m = re.fullmatch(r'(?:dword|byte|word) ptr \[(e[a-z]{2})(?: \+ (0x[0-9a-f]+|\d+))?\]', op)
        if m:
            base = regs.get(m[1])
            if base is None:
                raise Fail('undefined base')
            base.used_as_obj = True
            w = 1 if op.startswith('byte') else 2 if op.startswith('word') else 4
            return E('field', base, N(m[2]) if m[2] else 0, w)
        m = re.fullmatch(r'dword ptr \[(0x[0-9a-f]+)\]', op)
        if m and kind(N(m[1])) == 'G':
            return E('glob', N(m[1]))
        m = re.fullmatch(r'(0x[0-9a-f]+|-?\d+)', op)
        if m:
            v = N(m[1]) if not m[1].startswith('-') else int(m[1])
            if v > 0x400000 and kind(v) == 'LIT':
                return E('lit', v)
            if v > 0x400000 and kind(v) in ('CLS', 'CODE'):
                raise Fail('address immediate')
            return E('imm', v)
        raise Fail('operand ' + op)

    def consume(v):
        if v.k == 'ret' and v.a[0] in pending:
            pending.remove(v.a[0])
        if v.k == 'field':
            consume(v.a[0])
        if v.k == 'addr':
            consume(v.a[0])

    end = len(asm)
    # epilogue pops then ret
    j = end - 1
    if asm[j] != 'ret':
        raise Fail('ret')
    j -= 1
    pops = []
    while j >= i and re.fullmatch(r'pop (ebx|esi|edi)', asm[j]):
        pops.append(asm[j].split()[1]); j -= 1
    if list(reversed(pops)) != saved[::-1][::-1][::-1] and pops != saved[::-1] and sorted(pops) != sorted(saved):
        raise Fail('pops')
    result = None
    while i <= j:
        ins = asm[i]; i += 1
        mn, _, ops = ins.partition(' ')
        if mn == 'mov':
            dst, src = [o.strip() for o in ops.split(',', 1)]
            if dst in REG32 or dst in LOW:
                r32 = LOW.get(dst, dst)
                # virtual call: mov edx,[eax] ; call dword ptr [edx + N]
                if src == 'dword ptr [eax]' and i <= j and re.fullmatch(r'call dword ptr \[' + dst + r'(?: \+ (0x[0-9a-f]+|\d+))?\]', asm[i]):
                    mm = re.fullmatch(r'call dword ptr \[' + dst + r'(?: \+ (0x[0-9a-f]+|\d+))?\]', asm[i]); i += 1
                    slot = N(mm[1]) if mm[1] else 0
                    obj = regs['eax']; obj.used_as_obj = True
                    args = [regs.get(r) for r in ('edx', 'ecx') if r in loaded and r != r32]
                    for a in [obj] + args:
                        consume(a)
                    calls.append(dict(kind='virtual', obj=obj, slot=slot, args=args)); events.append(('call', len(calls) - 1))
                    pending.append(len(calls) - 1)
                    regs = {k: v for k, v in regs.items() if k not in ('eax', 'ecx', 'edx')}
                    regs['eax'] = E('ret', len(calls) - 1); loaded = set()
                    continue
                v = val(src)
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
                v = val(src)
                consume(v)
                w = {'dword': 4, 'byte': 1, 'word': 2}[m[1]]
                stmts.append(('store', E('field', base, N(m[3]) if m[3] else 0, w), v)); events.append(stmts[-1])
                continue
            m = re.fullmatch(r'(dword|byte) ptr \[(0x[0-9a-f]+)\]', dst)
            if m and kind(N(m[2])) == 'G':
                v = val(src); consume(v)
                stmts.append(('gstore', N(m[2]), v, {'dword': 4, 'byte': 1}[m[1]])); events.append(stmts[-1])
                continue
            raise Fail('mov ' + ins)
        if mn == 'xor':
            a, b = [o.strip() for o in ops.split(',')]
            if a == b and a in REG32:
                regs[a] = E('imm', 0)
                if a in ('eax', 'edx', 'ecx'):
                    loaded.add(a)
                continue
            if a == b and a in LOW:
                regs[LOW[a]] = E('imm', 0); loaded.add(LOW[a]); continue
            raise Fail('xor')
        if mn == 'lea':
            dst, src = [o.strip() for o in ops.split(',', 1)]
            m = re.fullmatch(r'\[(e[a-z]{2})(?: \+ (0x[0-9a-f]+|\d+))?\]', src)
            if not m or dst not in REG32 or regs.get(m[1]) is None:
                raise Fail('lea')
            base = regs[m[1]]; base.used_as_obj = True
            regs[dst] = E('addr', E('field', base, N(m[2]) if m[2] else 0, 4))
            if dst in ('eax', 'edx', 'ecx'):
                loaded.add(dst)
            continue
        if mn == 'add':
            dst, src = [o.strip() for o in ops.split(',', 1)]
            v0 = regs.get(dst)
            if dst in REG32 and v0 is not None and v0.k in ('self', 'field', 'param') and re.fullmatch(r'0x[0-9a-f]+|\d+', src):
                v0.used_as_obj = True
                regs[dst] = E('addr', E('field', v0, N(src), 4))
                continue
            raise Fail('add')
        if mn == 'push':
            pushes.append(val(ops.strip()))
            continue
        if mn == 'call' and ops in ('0x405454', '0x405400'):
            a = regs.get('eax')
            if a is None or a.k != 'addr' or a.a[0].k != 'field':
                raise Fail('string target')
            f = a.a[0]; f.string = True
            if ops == '0x405454':
                v = regs.get('edx')
                if v is None or 'edx' not in loaded:
                    raise Fail('string value')
                v.string = True; consume(v)
            else:
                v = E('empty')
            consume(a.a[0].a[0])
            stmts.append(('store', f, v)); events.append(stmts[-1])
            regs = {k: v for k, v in regs.items() if k not in ('eax', 'ecx', 'edx')}; loaded = set()
            continue
        if mn == 'call' and ops in REG32 and regs.get(ops) is not None and regs[ops].k == 'glob' and regs[ops].a[0] in set(x.get('imported', ())):
            if any(r in loaded for r in ('eax', 'edx', 'ecx') if r != ops):
                raise Fail('pvar register args')
            tup = [(None,) + tuple(s.partition(' ')[::2]) for s in asm]
            args, i, conv = pvar_convention(list(reversed(pushes)), tup, i, j + 1)
            for a in args:
                consume(a)
            calls.append(dict(kind='pvar', target=regs[ops].a[0], obj=None, args=args, conv=conv)); events.append(('call', len(calls) - 1))
            pending.append(len(calls) - 1)
            regs = {k: v for k, v in regs.items() if k not in ('eax', 'ecx', 'edx')}
            regs['eax'] = E('ret', len(calls) - 1); loaded = set(); pushes.clear()
            continue
        if mn == 'call':
            m = re.fullmatch(r'0x[0-9a-f]+', ops)
            if not m:
                raise Fail('indirect call')
            t = N(ops)
            if t in (0x405454, 0x405400, 0x404574, 0x40493c, 0x404954, 0x4048ec, 0x404944):
                raise Fail('runtime call')
            if pushes and not loaded:
                args = list(reversed(pushes))
                for a in args:
                    consume(a)
                calls.append(dict(kind='stdcall', target=t, obj=None, args=args)); events.append(('call', len(calls) - 1))
                pending.append(len(calls) - 1)
                regs = {k: v for k, v in regs.items() if k not in ('eax', 'ecx', 'edx')}
                regs['eax'] = E('ret', len(calls) - 1); loaded = set(); pushes.clear()
                continue
            obj = regs.get('eax') if 'eax' in loaded or regs.get('eax') is not None else None
            if obj is None:
                raise Fail('no eax')
            args = [regs[r] for r in ('edx', 'ecx') if r in loaded and regs.get(r) is not None]
            if pushes:
                if len(args) != 2:
                    raise Fail('push without register args')
                args = args + pushes
            for a in [obj] + args:
                consume(a)
            calls.append(dict(kind='static', target=t, obj=obj, args=args)); events.append(('call', len(calls) - 1))
            pending.append(len(calls) - 1)
            regs = {k: v for k, v in regs.items() if k not in ('eax', 'ecx', 'edx')}
            regs['eax'] = E('ret', len(calls) - 1); loaded = set(); pushes.clear()
            continue
        raise Fail('insn ' + mn)
    return events, calls, pending, saved


def pvar_convention(args, ins, i, stop):
    """Calling convention of a procedure-variable call from what follows it: the caller pops
    the pushed arguments (add esp, 4n or pop ecx) -> cdecl; pushes left to the callee -> stdcall;
    no arguments -> register. Returns (args, index after the call sequence, directive)."""
    if not args:
        return args, i, ''
    if i < stop and ins[i][1] == 'add' and ins[i][2].startswith('esp, ') and N(ins[i][2][5:]) == 4 * len(args):
        return args, i + 1, 'cdecl'
    if i < stop and len(args) == 1 and ins[i][1] == 'pop' and ins[i][2] == 'ecx':
        return args, i + 1, 'cdecl'
    return args, i, 'stdcall'


INVOP = {'=': '<>', '<>': '=', '<': '>=', '>=': '<', '>': '<=', '<=': '>'}


def invc(c):
    """The negation of a lifted condition."""
    if c[0] == 'cmp':
        return ('cmp', c[1], INVOP[c[2]], c[3], c[4])
    if c[0] == 'bool':
        return ('bool', c[1], not c[2])
    if c[0] == 'bit':
        return ('bit', c[1], c[2], not c[3])
    if c[0] in ('or', 'and'):
        return ('and' if c[0] == 'or' else 'or', [invc(x) for x in c[1]])
    raise Fail('invert ' + c[0])


def stubbody(d):
    d = d.replace(' stdcall;', '').rstrip().rstrip(';')
    if d.startswith('procedure'):
        return 'begin end;'
    rt = d.rsplit(':', 1)[1].strip()
    if rt.startswith(('TW', 'TV', 'TD', 'TObject')):
        return 'begin Result := nil; end;'
    return {'Boolean': 'begin Result := False; end;', 'AnsiString': "begin Result := ''; end;"}.get(rt, 'begin Result := 0; end;')


def emit(x, lifted, variant, structured=None, frame=None, inherited=None):
    stmts, calls, pending, saved = lifted
    pvars = {c['target'] for c in calls if c.get('kind') == 'pvar'}
    k = H(x['va']); TV = 'TV' + k
    RCLS = CR.routine_class(x) if ORC else None
    # classes: one view per object path
    classes = {}   # key -> dict(name, fields{off:(name,type)}, meths{name:decl}, slots)
    plain = {}

    def ukey(e):
        # results of calls to one static target share one view: the routine has one result type
        if getattr(e, 'alias', None) is not None and ALIAS:
            return ukey(e.alias)
        if UNIFY and e.k == 'ret' and calls[e.a[0]].get('kind') in ('static', 'plain0', 'stdcall'):
            c = calls[e.a[0]]
            return ('rett', c['target'], c['kind'])  # one routine, one result type, whatever the receiver
        if UNIFY and e.k == 'field':
            return ('field', ukey(e.a[0]), e.a[1])
        return e.key()

    def cls_of(e):
        if getattr(e, 'alias', None) is not None and ALIAS:
            return cls_of(e.alias)
        key = ukey(e)
        if key not in classes:
            classes[key] = dict(name=TV if e.k == 'self' else f'TW{k}_{len(classes)}', fields={}, meths={}, slots=0)
        return classes[key]

    def typ_of(e):
        if getattr(e, 'alias', None) is not None and ALIAS and (e.used_as_obj or isobj(e.alias)):
            if e.alias.k == 'ret' and calls[e.alias.a[0]]['obj'] is not None and calls[e.alias.a[0]]['obj'].k == 'cls':
                if CTORVIEW and e.k == 'local' and (cls_of(e)['fields'] or cls_of(e)['slots']):
                    return cls_of(e)['name']
                return typ_of(e.alias)
            return cls_of(e)['name']
        if e.k == 'ret' and calls[e.a[0]]['obj'] is not None and calls[e.a[0]]['obj'].k == 'cls':
            return 'TD' + H(calls[e.a[0]]['target'])
        if e.used_as_obj or any(c['obj'] is not None and c['obj'].key() == e.key() for c in calls):
            return cls_of(e)['name']
        w = getattr(e, 'a', (None, None, 4))
        return {1: 'Byte', 2: 'Word'}.get(w[2] if e.k == 'field' else 4, 'Integer')

    params = {}
    addr_only, inaddr = {}, [0]   # fields used only by address (untyped var arguments)
    recglobs = {int(V): ks for V, ks in (x.get('imported_records') or {}).items()}
    recfields = {}
    strings = [ev[1] for ev in stmts if ev[0] == 'store' and getattr(ev[1], 'string', False)]

    def expr(e):
        if e.k == 'self':
            cls_of(e); return 'Self'
        if e.k == 'param':
            params[e.a[0]] = e
            return 'ABC'[e.a[0]]
        if e.k == 'imm':
            if getattr(e, 'single', False):
                import struct as _st
                return repr(_st.unpack('<f', (e.a[0] & 0xffffffff).to_bytes(4, 'little'))[0])
            return str(e.a[0] - (1 << 32) if e.a[0] >= 0 and e.a[0] & 0x80000000 else e.a[0])
        if e.k == 'glob' and RECGLOB and recglobs:
            a_ = e.a[0]
            rv_ = next((V for V, ks in recglobs.items() if V <= a_ <= V + max(ks)), None)
            if rv_ is not None:
                # a field of an imported record variable (one cell, field offsets): dep_V.F<k>
                off_ = a_ - rv_
                t_ = ('AnsiString' if getattr(e, 'string', False) else 'Byte' if getattr(e, 'gw', 4) == 1
                      else 'Single' if getattr(e, 'single', False) else 'Integer')
                old_ = recfields.setdefault(rv_, {}).get(off_)
                if old_ and old_ != t_:
                    if {old_, t_} == {'Single', 'Integer'}:
                        t_ = 'Single'
                    else:
                        raise Fail('record field type ' + old_ + '/' + t_)
                recfields[rv_][off_] = t_
                return f'dep_{H(rv_)}.F{off_:X}'
        if e.k == 'glob' and e.a[0] in pvars:
            return f'Integer(@dep_{H(e.a[0])})'
        if e.k == 'glob':
            gt_ = 'AnsiString' if (DBLFIELD and getattr(e, 'string', False) and getattr(e, 'gw', 4) == 4) else typ_of(e) if (CMPFIX and isobj(e)) else 'Byte' if getattr(e, 'gw', 4) == 1 else 'Single' if getattr(e, 'single', False) else 'Integer'
            for k_ in [k_ for k_ in plain if k_.startswith(f'var dep_{H(e.a[0])}:')]:
                if gt_ == 'Integer':
                    gt_ = k_.split(': ', 1)[1].rstrip(';')
                del plain[k_]
            plain[f'var dep_{H(e.a[0])}: {gt_};'] = 1
            return f'dep_{H(e.a[0])}'
        if e.k == 'field' and varint and isinstance(e.a[0], E) and e.a[0].k in ('param', 'sparam') and (e.a[0].k, e.a[0].a[0]) in varint:
            nm_ = expr(e.a[0])  # registers the parameter
            cls_of(e.a[0])['fields'][0] = ('F0', varint[(e.a[0].k, e.a[0].a[0])])
            return nm_
        if e.k == 'field':
            base, off, w = e.a
            if not inaddr[0]:
                addr_only[(ukey(base), off)] = False
            c = cls_of(base)
            t = typ_of(e) if (e.used_as_obj or any(cc['obj'] is not None and cc['obj'].key() == e.key() for cc in calls)) else {1: 'Byte', 2: 'Word'}.get(w, 'Integer')
            if w == 8 and DBLFIELD and getattr(e, 'double', False) and t == 'Integer':
                t = 'Double'  # an 8-byte field the FPU reads as a qword
            elif w == 8 and getattr(e, 'int64', False) and t == 'Integer':
                t = 'Int64'  # two immediate zero dwords: Int64 := 0
            elif w == 8 and getattr(e, 'zero8', False) and t == 'Integer':
                t = 'Double'  # cleared through one zeroed register: an 8-byte float (Double := 0)
            elif w > 4:
                # a record copied as a whole (RECCOPY): its own record type of that size
                t = f'TR{w}'
                plain[f'type TR{w} = record ' + ' '.join(f'D{j_}: Integer;' for j_ in range(w // 4)) + ' end;'] = 1
            if getattr(e, 'string', False) or any(getattr(f2, 'string', False) and f2.key() == e.key() for f2 in strings):
                t = 'AnsiString'
            if e.key() in boolkeys:
                t = 'Boolean'
            if getattr(e, 'single', False) and t == 'Integer':
                t = 'Single'
            if getattr(e, 'double', False) and t == 'Integer':
                t = 'Double'
            if ORC and base.k == 'self' and t in ('Integer', 'Byte', 'Word'):
                ot = CR.field_type(RCLS, off, w)
                if ot:
                    if ot == 'Boolean':
                        boolkeys.add(e.key())
                    t = ot
            old = c['fields'].get(off)
            if old and old[1] != t:
                if {old[1], t} == {'Int64', 'Double'}:
                    t = 'Double'
                elif BOOLWIN and {old[1], t} == {'Boolean', 'Byte'}:
                    t = 'Boolean'  # a Boolean field also read or written as a byte
                    boolkeys.add(e.key())
                elif SINGLEWIN and {old[1], t} == {'Single', 'Integer'} and not e.used_as_obj:
                    t = 'Single'  # a Single field also written with dword moves (0, constants, copies)
                elif LSTRFIELD and {old[1], t} == {'AnsiString', 'Integer'}:
                    t = 'AnsiString'  # a string field read elsewhere as a plain dword (Length, argument)
                elif {old[1], t} <= {'Integer', 'Pointer'} or old[1].startswith('TW') or t.startswith('TW'):
                    t = old[1] if old[1].startswith('TW') else t
                elif CMPFIX and old[1].startswith(('TD', 'TV')) and t in ('Integer', 'Pointer'):
                    t = old[1]
                else:
                    raise Fail('field type ' + old[1] + '/' + t)
            c['fields'][off] = (f'F{off:X}', t)
            b = expr(base)
            return f'F{off:X}' if b == 'Self' else f'{b}.F{off:X}'
        if e.k == 'ret':
            return call_expr(e.a[0], True)
        if e.k == 'index':
            # P^[I] through a pointer-to-array cast: compiles to [base + index*w]
            b_, i_, w_ = e.a[:3]
            et = {4: 'Integer', 2: 'Word', 1: 'Byte'}[w_]
            bx = 'Self' if b_.k == 'self' else expr(b_)
            ix = expr(i_)
            if isobj(i_) or getattr(i_, 'string', False):
                raise Fail('index type')
            if len(e.a) > 3:
                # static array field: one element declared (the layout keeps the following fields)
                d_ = e.a[3]; c_ = cls_of(b_); ft_ = f'array[0..0] of {et}'
                old_ = c_['fields'].get(d_)
                if old_ and old_[1] != ft_:
                    raise Fail('array field type')
                c_['fields'][d_] = (f'F{d_:X}', ft_)
                raw = (f'F{d_:X}' if bx == 'Self' else f'{bx}.F{d_:X}') + f'[{ix}]'
            else:
                plain[f'type TA{w_} = array[0..{0x7fffffff // w_ // 4}] of {et}; PA{w_} = ^TA{w_};'] = 1
                raw = f'PA{w_}({bx})^[{ix}]'
            return f'{typ_of(e)}({raw})' if isobj(e) else raw
        if e.k == 'sparam':
            sparams[e.a[0]] = e
            return f'S{e.a[0]}'
        if e.k == 'bin':
            if BYTESET and e.a[0] in ('or', 'and') and e.a[2].k == 'tconst' and e.a[2].a[1] == 1:
                # a set union/intersection with a typed set constant (FOptions + [..]): loads the left operand first
                plain['type TS8 = set of 0..7;'] = 1
                return f"Byte(TS8({expr(e.a[1])}) {'+' if e.a[0] == 'or' else '*'} TS8({expr(e.a[2])}))"
            if OBJPLUS and e.a[0] in ('+', '-') and e.a[2].k == 'imm' and (isobj(e.a[1]) or e.a[1].k == 'self'):
                return f'(Integer({expr(e.a[1])}) {e.a[0]} {expr(e.a[2])})'  # an address inside the object
            return f'({expr(e.a[1])} {e.a[0]} {expr(e.a[2])})'
        if e.k == 'un':
            if e.a[0] in ('Sqr', 'Sqrt', 'Abs'):
                return f'{e.a[0]}({expr(e.a[1])})'
            return f'(-{expr(e.a[1])})' if e.a[0] == 'neg' else f'(not {expr(e.a[1])})'
        if e.k == 'fconst':
            import fpu
            return fpu.text(e)
        if e.k == 'local':
            locs[e.a[0]] = e
            if ESPMEM and getattr(e, 'espmem', False) and not getattr(e, 'arrsize', 0):
                return e.a[0] + '[0]'  # a one-element array: the compiler keeps it in its stack slot
            return e.a[0]
        if e.k == 'lit':
            return pas(lit(e.a[0]))
        if e.k == 'empty':
            return "''"
        if e.k == 'addr':
            if e.a[0].k == 'field':
                addr_only.setdefault((ukey(e.a[0].a[0]), e.a[0].a[1]), True)
                inaddr[0] += 1
                try:
                    return expr(e.a[0])
                finally:
                    inaddr[0] -= 1
            return expr(e.a[0])
        if e.k == 'cond':
            return '(' + ctext(e.a[0], expr) + ')'  # a Boolean expression computed by setCC
        if e.k == 'resv':
            return 'Result'  # the function result read back (Result := X; if Result = nil ...)
        if e.k == 'procaddr':
            # the address of a routine: a stub bound to the native entry by its name
            plain[f'procedure dep_{H(e.a[0])};'] = 1
            return f'@dep_{H(e.a[0])}'
        if e.k == 'tconst':
            # a typed constant with the native value (bound to the native constant by equal bytes)
            a_, w_, val_ = e.a
            t_ = 'Byte' if w_ == 1 else 'Integer'
            v_ = val_ if w_ == 1 else (val_ - (1 << 32) if val_ & 0x80000000 else val_)
            plain[f'const dep_{H(a_)}: {t_} = {v_};'] = 1
            return f'dep_{H(a_)}'
        if e.k == 'cls' and CLSVAL:
            # a class reference as a value: the VMT pointer slot, as for constructor calls
            if not any(k_.startswith(f'var dep_{H(e.a[0])}:') for k_ in plain):
                plain[f'var dep_{H(e.a[0])}: TClass;'] = 1
            return f'dep_{H(e.a[0])}'
        raise Fail('expr')

    def argtype(a):
        if a.k == 'addr':
            return None
        if a.k == 'procaddr':
            return 'Pointer'
        if a.k == 'cond':
            return 'Boolean'
        if getattr(a, 'argt', None):
            return a.argt
        if a.k == 'cls' and CLSVAL:
            return 'TClass'
        if getattr(a, 'single', False) and not (CMPFIX and isobj(a)):
            return 'Single'
        if a.k == 'lit' or getattr(a, 'string', False):
            return 'AnsiString'
        if a.k == 'imm' and getattr(a, 'byte', False):
            return 'Byte'
        if a.k == 'imm' and getattr(a, 'word', False):
            return 'Word'
        if CMPFIX and a.k in ('param', 'sparam') and getattr(a, 'byteparam', False) and not isobj(a):
            return 'Byte'
        if a.k in ('bin', 'un', 'imm'):
            return 'Integer'
        if CMPFIX and a.k == 'ret' and not (a.used_as_obj or pathobj(a)) and not (calls[a.a[0]]['obj'] is not None and calls[a.a[0]]['obj'].k == 'cls') and not calls[a.a[0]].get('strres'):
            return 'Integer'
        dt_ = decl_type(a) if a.k == 'field' else (decl_type(a.alias) if a.k == 'local' and getattr(a, 'alias', None) is not None and a.alias.k == 'field' and not a.used_as_obj else None)
        if dt_:
            return 'TObject' if classy(dt_) else ('Integer' if dt_ in ('Integer', 'Pointer') else dt_)
        if a.k in ('self',) or a.used_as_obj or pathobj(a) or any(cc['obj'] is not None and cc['obj'].key() == a.key() for cc in calls):
            return 'TObject'
        if PATHOBJ and a.k == 'local' and (isobj(a) or (srcs.get(a.a[0]) is not None and objish(srcs[a.a[0]]))):
            return 'TObject'  # a local declared as an object (its source is one)
        if STORETYPE and a.k == 'local' and getattr(a, 'alias', None) is not None and a.alias.k == 'ret'                 and calls[a.alias.a[0]]['obj'] is not None and calls[a.alias.a[0]]['obj'].k == 'cls':
            return 'TObject'  # a local holding a constructed object
        return 'Integer'

    def pdecl(i, a):
        t = argtype(a)
        if t is None:
            return f'var P{i}'
        return f'const P{i}: {t}' if t == 'AnsiString' else f'P{i}: {t}'

    _us = {}

    def usig(t_, kind_, with_obj):
        """One parameter list for every call of a plain routine: the routine has one signature.
        A column whose calls disagree between ordinals and objects becomes Integer (the callers
        cast); any other disagreement leaves the calls alone."""
        key = (t_, kind_, with_obj)
        if key not in _us:
            rows = [[argtype(a) for a in ([cc['obj']] if with_obj else []) + list(cc['args'])]
                    for cc in calls if cc.get('target') == t_ and cc['kind'] == kind_ and (cc['obj'] is None or cc['obj'].k != 'cls')]
            res = None
            if USIG and len(rows) > 1 and len({len(r) for r in rows}) == 1:
                res = []
                for col in zip(*rows):
                    s_ = set(col)
                    if len(s_) == 1:
                        res.append(col[0])
                    elif s_ <= {'Integer', 'TObject', 'Byte', 'Boolean', 'TClass'} and not ({'Byte', 'Boolean'} & s_ and s_ - {'Byte', 'Boolean'}):
                        res.append('Integer' if s_ & {'Integer', 'TObject', 'TClass'} else 'Byte')
                    elif USIGBYTE and s_ == {'Integer', 'Byte'}:
                        res.append('Byte')  # a byte parameter: the callee reads only the low byte; Integer callers cast
                    else:
                        res = None
                        break
            _us[key] = res
        return _us[key]

    def usig_render(allargs, us):
        ps = '(' + '; '.join(f'var P{i}' if t is None else f'const P{i}: {t}' if t == 'AnsiString' else f'P{i}: {t}' for i, t in enumerate(us)) + ')' if us else ''
        txt = []
        for a, t in zip(allargs, us):
            x_ = 'Self' if a.k == 'self' else expr(a)
            txt.append(x_ if argtype(a) == t else f'{t}({x_})')
        return ps, txt

    def call_expr(ci, as_value):
        c = calls[ci]
        args = c['args']
        if ISOP and c.get('target') == 0x40470C and c['kind'] == 'static' and c['obj'] is not None and c['obj'].k != 'cls'                 and len(args) == 1 and args[0].k == 'cls' and as_value:
            # `X is T`: T is a class of our own named after the native VMT self-pointer slot it
            # stands for; probe.py and build.py bind the two self-pointers (both checked)
            obj = c['obj']; obj.used_as_obj = True
            base = cls_of(obj)['name']
            cn = f'TC{H(args[0].a[0])}'
            if isclasses.setdefault(cn, base) != base:
                raise Fail('is against two views')
            return f'({expr(obj)} is {cn})'
        if c['kind'] == 'strlen':
            if not as_value:
                raise Fail('Length as statement')
            return f'Length({expr(args[0])})'
        if ASOP and c.get('target') == 0x404730 and c['kind'] == 'static' and c['obj'] is not None and c['obj'].k != 'cls'                 and len(args) == 1 and args[0].k == 'cls' and as_value:
            # `X as T` (System.@AsClass), T bound to the native class like `is`; the result is read
            # through its own view (a cast without code)
            obj = c['obj']; obj.used_as_obj = True
            base = cls_of(obj)['name']
            cn = f'TC{H(args[0].a[0])}'
            if isclasses.setdefault(cn, base) != base:
                raise Fail('as against two views')
            r_ = c.get('ret_e')
            rt_ = typ_of(r_) if r_ is not None else 'TObject'
            return f'{rt_}({expr(obj)} as {cn})' if classy(rt_) else f'TObject({expr(obj)} as {cn})'
        argtxt = ', '.join(expr(a) if a.k != 'self' else 'Self' for a in args)
        sig = '(' + '; '.join(pdecl(i, a) for i, a in enumerate(args)) + ')' if args else ''
        if c['kind'] in ('stdcall', 'plain0') and usig(c['target'], c['kind'], False):
            sig, txt_ = usig_render(args, usig(c['target'], c['kind'], False)); argtxt = ', '.join(txt_)
        re_ = c.get('ret_e')
        rt = (': AnsiString' if c.get('strres') else ': Word' if c.get('wordres') else ': Single' if re_ is not None and getattr(re_, 'single', False) and re_.k == 'ret' else ': Boolean' if re_ is not None and getattr(re_, 'boolean', False) else (': ' + cls_of(re_)['name']) if re_ is not None and (re_.used_as_obj or pathobj(re_)) and ALIAS and not (c['obj'] is not None and c['obj'].k == 'cls') else ': Integer') if as_value else ''
        kw = 'function' if as_value else 'procedure'
        obj = c['obj']
        if obj is not None and obj.k == 'cls':
            t = H(c['target']); cl_ = H(obj.a[0])
            rest = list(args)
            if rest and rest[0].k == 'imm' and rest[0].a[0] == 1:
                rest = rest[1:]
            elif CLSMETH:
                # a class method called on a class reference (no allocation flag): TX.M(...)
                msig = '(' + '; '.join(pdecl(i, a) for i, a in enumerate(args)) + ')' if args else ''
                mk = 'class function' if as_value else 'class procedure'
                rt_ = rt if as_value else ''
                if rt_ not in ('', ': Integer', ': Boolean', ': AnsiString'):
                    raise Fail('class method result')
                plain[f'type TM{t} = class(TObject) {mk} dep_{t}{msig}{rt_}; end; TM{t}C = class of TM{t};'] = 1
                plain[f'var dep_{cl_}: TM{t}C;'] = 1
                cmeth_impls[t] = (mk, msig, rt_)
                return f'dep_{cl_}.dep_{t}' + ('(' + ', '.join(expr(a) for a in args) + ')' if args else '')
            else:
                raise Fail('class call without alloc flag')
            csig = '(' + '; '.join(pdecl(i, a) for i, a in enumerate(rest)) + ')' if rest else ''
            plain[f'type TD{t} = class(TObject) constructor dep_{t}{csig}; end; TD{t}C = class of TD{t};'] = 1
            plain[f'var dep_{cl_}: TD{t}C;'] = 1
            ctor_impls[t] = csig
            return f'dep_{cl_}.dep_{t}' + ('(' + ', '.join(expr(a) for a in rest) + ')' if rest else '')
        call_args = f'({argtxt})' if args else ''
        if c['kind'] == 'stdcall':
            t = H(c['target'])
            plain[f'{kw} dep_{t}{sig}{rt}; stdcall;'] = 1
            return f'dep_{t}{call_args}'
        if c['kind'] == 'pvar':
            t = H(c['target']); ps_ = []
            for i_, a in enumerate(args):
                d_ = pdecl(i_, a)
                if d_.startswith('var '):
                    raise Fail('pvar var param')
                nm_, _, ty_ = d_.rpartition(': ')
                ps_.append(f'{nm_}: {ty_ if ty_ in BASIC else "Pointer"}')
            if rt not in ('', ': Integer', ': Boolean', ': AnsiString'):
                raise Fail('pvar result')
            sig_ = '(' + '; '.join(ps_) + ')' if ps_ else ''
            plain[f'var dep_{t}: {kw}{sig_}{rt}' + (f'; {c["conv"]}' if c['conv'] else '') + ';'] = 1
            return f'dep_{t}({argtxt})'
        if c['kind'] == 'plain0':
            t = H(c['target'])
            plain[f'{kw} dep_{t}{sig}{rt};'] = 1
            return f'dep_{t}{call_args}'
        if c['kind'] == 'mcall':
            # a method pointer field (procedure of object): code at the field, data at +4
            off_ = c['target']; cl_ = cls_of(obj)
            tn_ = f'TMP{k}_{off_:X}'
            plain[f'type {tn_} = {kw}{sig}{rt} of object;'] = 1
            old_ = cl_['fields'].get(off_)
            if old_ and old_[1] != tn_:
                raise Fail('method pointer field')
            cl_['fields'][off_] = (f'F{off_:X}', tn_)
            b_ = expr(obj)
            return (f'F{off_:X}' if b_ == 'Self' else f'{b_}.F{off_:X}') + call_args
        if c['kind'] == 'free':
            cls_of(obj)
            return f'{expr(obj)}.Free'
        if c['kind'] == 'destroy':
            cls_of(obj)
            return f'{expr(obj)}.Destroy'
        if c['kind'] == 'virtual':
            cl = cls_of(obj)
            n = c['slot'] // 4
            cl['slots'] = max(cl['slots'], n + 1)
            nm = f'V{n}'
            cl['meths'][nm] = (f'{kw} {nm}{sig}{rt}; virtual;', n)
            base = expr(obj)
            return (f'{nm}{call_args}' if base == 'Self' else f'{base}.{nm}{call_args}')
        t = H(c['target'])
        stringy = CMPFIX and (getattr(obj, 'string', False) or obj.k == 'lit' or decl_type(obj) == 'AnsiString')
        if not stringy and obj.k in ('self', 'field', 'param', 'ret') and (obj.k != 'param' or obj.used_as_obj or True):
            if obj.k == 'self' or obj.k == 'field' or (obj.k == 'param' and variant == 0):
                cl = cls_of(obj)
                old_ = cl['meths'].get(f'dep_{t}')
                # a call that drops the result must not turn a function into a procedure
                if not (old_ and old_[0].startswith('function') and kw == 'procedure'):
                    cl['meths'][f'dep_{t}'] = (f'{kw} dep_{t}{sig}{rt};', None)
                base = expr(obj)
                return f'dep_{t}{call_args}' if base == 'Self' else f'{base}.dep_{t}{call_args}'
        # plain routine taking eax value as first argument
        a0 = expr(obj)
        allargs = [obj] + list(args)
        psig = '(' + '; '.join(pdecl(i, a) for i, a in enumerate(allargs)) + ')'
        us_ = usig(c['target'], c['kind'], True)
        if us_:
            psig, txt_ = usig_render(allargs, us_)
            plain[f'{kw} dep_{t}{psig}{rt};'] = 1
            return f'dep_{t}(' + ', '.join(txt_) + ')'
        plain[f'{kw} dep_{t}{psig}{rt};'] = 1
        return f'dep_{t}(' + ', '.join([a0] + [expr(a) for a in args]) + ')'

    INV = {'=': '<>', '<>': '=', '<': '>=', '>=': '<', '>': '<=', '<=': '>'}

    boolkeys = set()
    isclasses = {}
    ctor_impls = {}
    cmeth_impls = {}
    locs, srcs = {}, {}
    sparams = {}
    varint = {}
    if VARINT and structured is not None:
        # a parameter read and written only at offset 0 as a dword is a var parameter (out values)
        cand_, disq_ = {}, set()

        def vw_(x, under_addr=False):
            if isinstance(x, E):
                if x.k == 'field' and isinstance(x.a[0], E) and x.a[0].k in ('param', 'sparam'):
                    kk_ = (x.a[0].k, x.a[0].a[0])
                    if (x.a[1] == 0 and x.a[2] == 4 and not under_addr and not x.used_as_obj and not getattr(x, 'string', False)
                            and not getattr(x, 'double', False) and not getattr(x.a[0], 'string', False)):
                        cand_.setdefault(kk_, []).append(x)
                    else:
                        disq_.add(kk_)
                    return
                if x.k in ('param', 'sparam'):
                    disq_.add((x.k, x.a[0])); return
                for y_ in x.a:
                    vw_(y_, under_addr or x.k == 'addr')
            elif isinstance(x, (list, tuple)):
                for y_ in x:
                    vw_(y_, under_addr)
            elif isinstance(x, dict):
                for y_ in x.values():
                    vw_(y_, under_addr)
        vw_(structured[0]); vw_(calls)
        for kk_, fs_ in cand_.items():
            if kk_ not in disq_:
                varint[kk_] = 'Single' if any(getattr(f_, 'single', False) for f_ in fs_) else 'Integer'

    def decl_type(e):
        if e.k == 'field' and getattr(e.a[0], 'k', None) is not None:
            c_ = cls_of(e.a[0])
            f_ = c_['fields'].get(e.a[1])
            return f_[1] if f_ else None
        return None

    def classy(t):
        return bool(t) and t.startswith(('TW', 'TV', 'TD', 'TObject'))

    def objish(e):
        return isobj(e) or classy(decl_type(e))

    def rtype(e):
        if e.k == 'imm':
            return 'Integer'
        if e.k == 'field':
            return decl_type(e) or (typ_of(e) if isobj(e) else 'Integer')
        if e.k == 'local' and getattr(e, 'alias', None) is not None and ALIAS and e.alias.k == 'field' and decl_type(e.alias) and not e.used_as_obj:
            return decl_type(e.alias)
        if e.k in ('local', 'param', 'sparam', 'self', 'ret'):
            return typ_of(e) if isobj(e) else 'Integer'
        return None

    def unify(a, b):
        ca, cb = cls_of(a), cls_of(b)
        if ca is cb or ca['name'] == TV or cb['name'] == TV:
            return ca is cb
        for off, f in cb['fields'].items():
            if off in ca['fields'] and ca['fields'][off][1] != f[1]:
                return False
        ca['fields'].update(cb['fields'])
        for nm_, m_ in cb['meths'].items():
            ca['meths'].setdefault(nm_, m_)
        ca['slots'] = max(ca['slots'], cb['slots'])
        for k_ in list(classes):
            if classes[k_] is cb:
                classes[k_] = ca
        for c_ in classes.values():
            for off_, (fn_, ft_) in list(c_['fields'].items()):
                if ft_ == cb['name']:
                    c_['fields'][off_] = (fn_, ca['name'])
        return True

    MIRROR = {'=': '=', '<>': '<>', '<': '>', '>': '<', '<=': '>=', '>=': '<='}

    def ctext(c, ex):
        if c[0] in ('or', 'and'):
            return f' {c[0]} '.join(f'({ctext(x, ex)})' for x in c[1])
        if c[0] == 'cmp' and MPTR and c[1].k == 'field' and c[1].a[2] == 2 and c[3].k == 'imm' and c[3].a[0] == 0 and c[2] in ('=', '<>'):
            fb_, fo_ = c[1].a[0], c[1].a[1] - 2
            if any(cc.get('kind') == 'mcall' and cc['target'] == fo_ and ukey(cc['obj']) == ukey(fb_) for cc in calls):
                # Assigned(FOnX): Delphi tests the high word of the code pointer
                nm_ = f'F{fo_:X}' if fb_.k == 'self' else f'{ex(fb_)}.F{fo_:X}'
                return f'Assigned({nm_})' if c[2] == '<>' else f'not Assigned({nm_})'
        if c[0] == 'cmp' and CMPFIX:
            _, l, op, r, uns = c
            tl, tr = rtype(l), rtype(r)
            if r.k == 'imm' and r.a[0] == 0 and classy(tl) and op in ('=', '<>'):
                if ASSIGNED and l.k == 'field':
                    return f'Assigned({ex(l)})' if op == '<>' else f'not Assigned({ex(l)})'
                return f'{ex(l)} {op} nil'
            if classy(tl) and classy(tr) and op in ('=', '<>') and l.k != 'self' and r.k != 'self' and unify(l, r):
                return f'{ex(r)} {MIRROR[op]} {ex(l)}'
            if (classy(tl) or l.k == 'self') and (classy(tr) or r.k == 'self') and op in ('=', '<>'):
                to = lambda e_: 'Self' if e_.k == 'self' else f'TObject({ex(e_)})'
                return f'{to(r)} {MIRROR[op]} {to(l)}'
        if c[0] == 'cmp' and BOOLFIX and c[2] in ('=', '<>'):
            _, l, op, r, uns = c
            lx, rx = ex(l), ex(r)
            tl, tr = stype(l), stype(r)
            if r.k == 'imm' and r.a[0] == 0 and tl == 'AnsiString':
                return f"{lx} {op} ''"  # the string's pointer against nil
            if {tl, tr} == {'Boolean', 'Byte'}:
                # one byte compared with another: the Byte side read as Boolean (no code)
                return (f'Boolean({lx}) {op} {rx}' if tl == 'Byte' else f'{lx} {op} Boolean({rx})')
            if BYTEBOOL and tl == 'Boolean' and r.k == 'ret' and not isobj(r) and not getattr(r, 'string', False):
                r.boolean = True  # a call result compared with a Boolean: the function returns Boolean
                return f'{lx} {op} {ex(r)}'
            if BYTEBOOL and tl == 'Boolean' and r.k == 'glob' and getattr(r, 'gw', 4) == 1:
                return f'{lx} {op} Boolean({rx})'  # a byte global compared with a Boolean
            if BYTEBOOL and tr == 'Boolean' and l.k == 'glob' and getattr(l, 'gw', 4) == 1:
                return f'Boolean({lx}) {op} {rx}'
        if c[0] == 'cmp':
            _, l, op, r, uns = c
            if objish(l) or objish(r):
                lt = 'nil' if l.k == 'imm' and l.a[0] == 0 else f'Pointer({ex(l)})'
                rt_ = 'nil' if r.k == 'imm' and r.a[0] == 0 else f'Pointer({ex(r)})'
                return f'{lt} {op} {rt_}'
            return f'{ex(l)} {op} {ex(r)}'
        if c[0] == 'bool':
            if BOOLFIX:
                # a truth test of a value declared other than Boolean is a comparison with zero
                x_ = ex(c[1]); t_ = vtype(c[1])
                if t_ and t_ != 'Boolean':
                    z_ = 'nil' if classy(t_) else '0'
                    return f'{x_} = {z_}' if c[2] else f'{x_} <> {z_}'
                return f'not {x_}' if c[2] else x_
            return f'not {ex(c[1])}' if c[2] else ex(c[1])
        if c[0] == 'bit':
            _, v, bit, jz = c
            return f'({ex(v)} and {1 << bit}) <> 0' if jz else f'({ex(v)} and {1 << bit}) = 0'
        raise Fail('cond')

    def stype(e):
        if e.k in ('param', 'sparam'):
            return 'Boolean' if getattr(e, 'boolean', False) else 'Byte' if getattr(e, 'byteparam', False) else None
        if getattr(e, 'string', False):
            return 'AnsiString'
        return vtype(e)

    def vtype(e):
        """The declared type of a field or global, when known."""
        if e.k == 'field':
            return decl_type(e)
        if e.k == 'glob':
            return next((k_.split(': ', 1)[1].rstrip(';') for k_ in plain if k_.startswith(f'var dep_{H(e.a[0])}:')), None)
        return None

    def objcmp(c):
        if CMPFIX and c[0] == 'cmp' and c[1].k != 'imm' and c[3].k != 'imm' and c[2] in ('=', '<>'):
            if isobj(c[1]) or isobj(c[3]):
                for e_ in (c[1], c[3]):
                    if e_.k not in ('self',) and not e_.used_as_obj:
                        e_.used_as_obj = True

    def mark(tree):
        for st in tree:
            if st[0] == 'exit_if':
                objcmp(st[1])
            if st[0] == 'if':
                for c_ in st[1]:
                    objcmp(c_)
            if st[0] == 'try':
                mark(st[1]); mark(st[2]); continue
            if st[0] == 'for':
                mark(st[3]); continue
            if st[0] == 'case':
                for _, a_ in st[2]:
                    mark(a_)
                mark(st[3] or []); continue
            if st[0] in ('if',):
                for c in st[1]:
                    if c[0] == 'bool' and c[1].k == 'field':
                        boolkeys.add(c[1].key())
                mark(st[2]); mark(st[3] or [])
            elif st[0] == 'exit_if' and st[1][0] == 'bool' and st[1][1].k == 'field':
                boolkeys.add(st[1][1].key())

    def isobj(e):
        if getattr(e, 'loopvar', False):
            return False
        if CMPFIX and (getattr(e, 'string', False) or e.k == 'lit'):
            return False
        if e.k == 'ret' and calls[e.a[0]]['obj'] is not None and calls[e.a[0]]['obj'].k == 'cls':
            return True
        if e.k in ('self',) or e.used_as_obj or any(cc['obj'] is not None and cc['obj'].key() == e.key() for cc in calls):
            return True
        return pathobj(e)

    def pathobj(e):
        return (PATHOBJ and pathlike(e) and not getattr(e, 'single', False) and not getattr(e, 'double', False)
                and not getattr(e, 'string', False) and ukey(e) in objpaths())

    def pathlike(e):
        # a local without an alias is a register reused for unrelated values: not a path
        return e.k in PATHKINDS and (e.k != 'local' or (e.__dict__.get('alias') is not None and ALIAS))

    # every symbolic value of the routine, for path objectness
    PATHKINDS = ('field', 'ret', 'glob', 'param', 'sparam', 'local')
    allE, _seen = [], set()

    def _walk(o):
        if isinstance(o, E):
            if id(o) in _seen:
                return
            _seen.add(id(o)); allE.append(o)
            for y in o.a:
                _walk(y)
            if o.__dict__.get('alias') is not None:
                _walk(o.__dict__['alias'])
        elif isinstance(o, (list, tuple)):
            for y in o:
                _walk(y)
        elif isinstance(o, dict):
            for y in o.values():
                _walk(y)
    _walk((stmts, calls, structured, pending))
    _paths = {}

    def objpaths():
        if _paths.get('ver') != OBJVER[0]:
            # only values really used as objects (dereferenced, or the receiver of a method call);
            # the eax argument of a plain routine is not evidence
            _paths['set'] = {ukey(x) for x in allE if pathlike(x) and not getattr(x, 'loopvar', False)
                             and not getattr(x, 'string', False) and x.used_as_obj}
            _paths['ver'] = OBJVER[0]
        return _paths['set']

    def render(tree, cond_text):
        lines = []
        for st in tree:
            if st[0] == 'call':
                if st[1] in pending:
                    lines.append(call_expr(st[1], False) + ';')
            elif st[0] == 'store':
                lhs = expr(st[1]); v = st[2]
                if SINGLEWIN and st[1].k == 'field' and v.k == 'imm' and decl_type(st[1]) == 'Single':
                    v.single = True  # the dword constant is the Single's bits
                if (STOREBOOL and st[1].k == 'field' and v.k == 'ret' and decl_type(st[1]) == 'Boolean'
                        and not isobj(v) and not getattr(v, 'string', False)):
                    v.boolean = True  # a call result stored into a Boolean field: the function returns Boolean
                if st[1].key() in boolkeys and v.k == 'imm':
                    rhs = 'True' if v.a[0] else 'False'
                elif objish(st[1]) and v.k == 'imm' and v.a[0] == 0:
                    rhs = 'nil'
                elif classy(decl_type(st[1])) and not objish(v) and v.k in ('param', 'sparam', 'local', 'field', 'glob', 'ret'):
                    rhs = f'{decl_type(st[1])}({expr(v)})'
                elif isobj(st[1]) and isobj(v) and (decl_type(st[1]) or typ_of(st[1])) != (rtype(v) if CMPFIX else typ_of(v)):
                    rhs = f'{decl_type(st[1]) or typ_of(st[1])}({expr(v)})'
                elif (VIEWCAST and classy(decl_type(st[1])) and (objish(v) or v.k == 'self')
                      and decl_type(st[1]) != (TV if v.k == 'self' else rtype(v) or typ_of(v))):
                    rhs = f'{decl_type(st[1])}({expr(v)})'  # an object stored into a field of another view type
                else:
                    rhs = expr(v)
                    isstr = getattr(v, 'string', False) or v.k == 'lit' or (v.k == 'ret' and calls[v.a[0]].get('strres'))
                    if st[1].k == 'field':
                        fc = cls_of(st[1].a[0])['fields']; nm_, t_ = fc[st[1].a[1]]
                        if isstr and t_ != 'AnsiString':
                            fc[st[1].a[1]] = (nm_, 'AnsiString')
                        elif (isobj(v) or (v.k == 'ret' and calls[v.a[0]]['obj'] is not None and calls[v.a[0]]['obj'].k == 'cls')) and not t_.startswith(('TW', 'TV', 'TD')):
                            fc[st[1].a[1]] = (nm_, typ_of(v))
                        elif t_ == 'Integer' and v.k == 'procaddr':
                            fc[st[1].a[1]] = (nm_, 'Pointer')  # the code half of a method pointer assigned field by field
                        elif STORETYPE and t_ == 'Integer' and getattr(v, 'single', False) and not getattr(v, 'double', False):
                            fc[st[1].a[1]] = (nm_, 'Single')  # a Single stored into the field types it
                        elif STORETYPE and t_ == 'Byte' and getattr(v, 'boolean', False):
                            fc[st[1].a[1]] = (nm_, 'Boolean')
                        elif STORETYPE and t_ == 'Boolean' and v.k == 'field' and v.a[2] == 1:
                            vf = cls_of(v.a[0])['fields']  # a Byte field copied into a Boolean one is Boolean
                            if vf.get(v.a[1], (None, None))[1] == 'Byte':
                                vf[v.a[1]] = (vf[v.a[1]][0], 'Boolean')
                        if BYTEBOOL:
                            t2_ = fc[st[1].a[1]][1]; sv_ = 'Boolean' if v.k == 'cond' else stype(v)
                            if t2_ == 'Boolean' and sv_ == 'Byte':
                                rhs = f'Boolean({rhs})'  # a byte value stored into a Boolean field (no code)
                            elif t2_ == 'Byte' and sv_ == 'Boolean':
                                rhs = f'Byte({rhs})'
                    elif BYTEBOOL and v.k == 'cond' and st[1].k != 'field' and stype(st[1]) != 'Boolean':
                        rhs = f'Byte({rhs})'  # a setCC truth value stored into a byte variable
                lines.append(f'{lhs} := {rhs};')
            elif st[0] == 'gstore':
                if not any(k_.startswith(f'var dep_{H(st[1])}:') for k_ in plain):
                    plain[f'var dep_{H(st[1])}: {st[4] if len(st) > 4 else "Byte" if len(st) > 3 and st[3] == 1 else "Integer"};'] = 1
                gv_ = expr(st[2])
                gd_ = next((k_.split(': ', 1)[1].rstrip(';') for k_ in plain if k_.startswith(f'var dep_{H(st[1])}:')), 'Integer')
                if CMPFIX and classy(gd_) and rtype(st[2]) != gd_:
                    gv_ = f'{gd_}({gv_})'
                elif CMPFIX and gd_ == 'Integer' and (objish(st[2]) or st[2].k == 'self'):
                    gv_ = f'Integer({gv_})'
                lines.append(f'dep_{H(st[1])} := {gv_};')
            elif st[0] == 'inherited' and inherited is not None and inherited is st:
                lines.append('inherited Create' + ('(' + ', '.join(expr(a) for a in st[1]) + ')' if st[1] else '') + ';')
            elif st[0] == 'try' and len(st) > 3 and st[3] == 'except':
                lines.append('try' + chr(10) + chr(10).join(render(st[1], cond_text)) + chr(10) + 'except' + chr(10) + chr(10).join(render(st[2], cond_text)) + chr(10) + 'end;')
            elif st[0] == 'try':
                lines.append('try' + chr(10) + chr(10).join(render(st[1], cond_text)) + chr(10) + 'finally' + chr(10) + chr(10).join(render(st[2], cond_text)) + chr(10) + 'end;')
            elif st[0] == 'result':
                v = st[1]
                if getattr(v, 'boolres', False):
                    lines.append(f'Result := {"True" if v.a[0] else "False"};')
                    continue
                cast_ = isobj(v) or (OBJRES and v.k in ('local', 'ret') and classy(typ_of(v)))
                lines.append(f'Result := {"Integer(" + expr(v) + ")" if cast_ else expr(v)};')
            elif st[0] == 'store_local':
                if PATHOBJ and CMPFIX and not isobj(st[1]) and st[2].k in ('ret', 'field', 'glob') and pathobj(st[2]) and not getattr(st[1], 'loopvar', False):
                    st[1].used_as_obj = True  # it holds an object path's value (its declaration follows the source)
                if CMPFIX and (getattr(st[1], 'reused', False) or getattr(st[1], 'alias', None) is None) and isobj(st[1]) and st[2].k in ('field', 'ret', 'glob'):
                    if not st[1].used_as_obj:
                        st[1].used_as_obj = True
                    if not st[2].used_as_obj:
                        st[2].used_as_obj = True
                    if not unify(st[1], st[2]):
                        raise Fail('reused local types')
                if CMPFIX and isobj(st[1]) and st[2].k == 'imm' and st[2].a[0] == 0:
                    lines.append(f'{expr(st[1])} := nil;')
                elif CMPFIX and isobj(st[1]) and st[2].k in ('ret', 'field', 'glob', 'param', 'sparam') and not objish(st[2]) and not getattr(st[2], 'string', False):
                    lines.append(f'{expr(st[1])} := {typ_of(st[1])}({expr(st[2])});')
                elif (CTORVIEW and st[2].k == 'ret' and calls[st[2].a[0]]['obj'] is not None and calls[st[2].a[0]]['obj'].k == 'cls'
                      and isobj(st[1]) and typ_of(st[1]) != typ_of(st[2])):
                    lines.append(f'{expr(st[1])} := {typ_of(st[1])}({expr(st[2])});')
                elif (VIEWCAST and isobj(st[1]) and (objish(st[2]) or st[2].k == 'self')
                      and typ_of(st[1]) != (TV if st[2].k == 'self' else rtype(st[2]) or typ_of(st[2]))):
                    lines.append(f'{expr(st[1])} := {typ_of(st[1])}({expr(st[2])});')  # a local of another view type
                else:
                    lines.append(f'{expr(st[1])} := {expr(st[2])};')
                srcs[st[1].a[0]] = st[2]
            elif st[0] == 'for':
                if getattr(st[1], 'downto', False):
                    lines.append(f'for {expr(st[1])} := {expr(st[2])} downto 0 do begin' + chr(10) + chr(10).join(render(st[3], cond_text)) + chr(10) + 'end;')
                else:
                    lines.append(f'for {expr(st[1])} := 0 to {expr(st[2])} do begin' + chr(10) + chr(10).join(render(st[3], cond_text)) + chr(10) + 'end;')
            elif st[0] == 'case':
                # case V of l1, l2: begin .. end; ... else begin .. end end
                parts_ = [f'case {expr(st[1])} of']
                for labels_, arm_ in st[2]:
                    parts_.append(', '.join(str(x) for x in labels_) + ': begin' + chr(10) + chr(10).join(render(arm_, cond_text)) + chr(10) + 'end;')
                if st[3] is not None:
                    parts_.append('else begin' + chr(10) + chr(10).join(render(st[3], cond_text)) + chr(10) + 'end;')
                lines.append(chr(10).join(parts_) + chr(10) + 'end;')
            elif st[0] == 'break':
                lines.append('Break;')
            elif st[0] == 'exit':
                lines.append('Exit;')
            elif st[0] == 'exit_if':
                c = invc(st[1])
                lines.append(f'if {cond_text(c, expr)} then Exit;')
            elif st[0] == 'if':
                cond = ' and '.join((f'({cond_text(c, expr)})' if len(st[1]) > 1 else cond_text(c, expr)) for c in st[1])
                th = render(st[2], cond_text)
                el = render(st[3], cond_text) if st[3] is not None else None
                if not th and el and EMPTYTHEN and len(st[1]) == 1:
                    # nothing to do when the condition holds: the else arm under the inverted condition
                    lines.append(f'if {cond_text(invc(st[1][0]), expr)} then begin' + chr(10) + chr(10).join(el) + chr(10) + 'end;')
                    continue
                if not th:
                    raise Fail('empty then')
                txt = f'if {cond} then begin' + chr(10) + chr(10).join(th) + chr(10) + 'end'
                if el:
                    txt += ' else begin' + chr(10) + chr(10).join(el) + chr(10) + 'end'
                lines.append(txt + ';')
        return lines

    body = []
    if structured is not None:
        mark(structured[0])
        if TWOPASS:
            render(structured[0], lambda c, ex: ctext(c, ex))
            srcs.clear(); plain.clear()
            for c_ in classes.values():
                c_['meths'].clear()
        body = render(structured[0], lambda c, ex: ctext(c, ex))
        stmts = []
    for ev in stmts:
        if ev[0] == 'call':
            if ev[1] in pending:
                body.append(call_expr(ev[1], False) + ';')
        elif ev[0] == 'store':
            lhs = expr(ev[1]); rhs = expr(ev[2])
            body.append(f'{lhs} := {rhs};')
        else:
            plain[f'var dep_{H(ev[1])}: Integer;'] = 1
            body.append(f'dep_{H(ev[1])} := {expr(ev[2])};')
    if not body:
        raise Fail('empty')
    lv = []
    for nm, e in locs.items():
        sv = srcs.get(nm)
        if sv is not None and (getattr(sv, 'string', False) or sv.k == 'lit' or (sv.k == 'ret' and calls[sv.a[0]].get('strres'))):
            e.string = True
        if sv is not None and isobj(sv) and not isobj(e):
            e.used_as_obj = True
            classes[e.key()] = cls_of(sv)
        al_ = getattr(e, 'alias', None)
        if al_ is not None and ALIAS and al_.k == 'field' and decl_type(al_) and not e.used_as_obj:
            lv.append(f'{nm}: {decl_type(al_)};')
            continue
        if getattr(e, 'arrsize', 0):
            lv.append(f'{nm}: array[0..{e.arrsize - 1}] of Byte;')
            continue
        t = 'AnsiString' if getattr(e, 'string', False) else (typ_of(e) if isobj(e) else ('Byte' if getattr(e, 'byteparam', False) else ('Boolean' if getattr(e, 'boolean', False) else ('Single' if getattr(e, 'single', False) else 'Integer'))))
        if ESPMEM and getattr(e, 'espmem', False) and t != 'AnsiString':
            lv.append(f'{nm}: array[0..0] of {t};')
            continue
        lv.append(f'{nm}: {t};')
    if STORETYPE:
        # a local declared ordinal but assigned a class cast in the body takes that class
        btxt = chr(10).join(body)
        for j_, d_ in enumerate(lv):
            nm_, _, t_ = d_[:-1].partition(': ')
            if t_ in ('Integer', 'Pointer'):
                casts = set(re.findall(r'(?m)^\s*' + re.escape(nm_) + r' := (T[WVD][0-9A-F]{8}(?:_\d+)?)\(', btxt))
                if len(casts) == 1:
                    lv[j_] = f'{nm_}: {casts.pop()};'
    ps = []
    for i_ in range(max(params) + 1 if params else 0):
        if i_ > 2:
            raise Fail('param index')
        e = params.get(i_)
        if e is not None and ('param', i_) in varint:
            ps.append(f"var {'ABC'[i_]}: {varint[('param', i_)]}")
        elif e is not None and getattr(e, 'varstring', False):
            ps.append(f"var {'ABC'[i_]}: AnsiString")
        elif e is not None and getattr(e, 'valuestring', False):
            ps.append(f"{'ABC'[i_]}: AnsiString")
        elif e is not None and getattr(e, 'string', False):
            ps.append(f"const {'ABC'[i_]}: AnsiString")
        elif CMPFIX and e is not None and getattr(e, 'boolean', False) and not isobj(e):
            ps.append(f"{'ABC'[i_]}: Boolean")
        elif e is not None and getattr(e, 'byteparam', False) and not isobj(e):
            ps.append(f"{'ABC'[i_]}: Byte")
        else:
            ps.append(f"{'ABC'[i_]}: {typ_of(e) if e is not None else 'Integer'}")
    if frame and frame.get('frame'):
        n = frame['nstack']
        if frame.get('stdcall'):
            ps = []
        elif frame.get('plain') or 'minregs' in frame:
            while len(ps) < frame.get('minregs', 0):  # register parameters the routine declares but does not read
                ps.append(f"{'ABC'[len(ps)]}: Integer")
        else:
            while len(ps) < 2 and (n > 0 or not NOPAD):  # register parameters before stack parameters
                ps.append(f"{'AB'[len(ps)]}: Integer")
        for j_ in range(n):
            e = sparams.get(j_)
            t = typ_of(e) if e is not None and isobj(e) else ('Byte' if e is not None and getattr(e, 'byteparam', False) else 'Integer')
            if CMPFIX and e is not None and getattr(e, 'single', False) and t == 'Integer':
                t = 'Single'
            if e is not None and ('sparam', j_) in varint:
                ps.append(f"var S{j_}: {varint[('sparam', j_)]}"); continue
            if e is not None and getattr(e, 'varstring', False):
                ps.append(f'var S{j_}: AnsiString'); continue
            if e is not None and getattr(e, 'valuestring', False):
                t = 'AnsiString'
            elif e is not None and getattr(e, 'string', False) and t == 'Integer':
                ps.append(f'const S{j_}: AnsiString'); continue
            ps.append(f'S{j_}: {t}')
    head = f'procedure sub_{k}' + (f"({'; '.join(ps)})" if ps else '') + ';'
    if frame and frame.get('result'):
        rtype_ = frame.get('rtype', 'Integer')
        if rtype_ == 'Byte' and structured is not None:
            # a Byte result whose every value is a field declared Boolean is a Boolean function
            rv_ = []

            def rwalk(tree):
                for st_ in tree:
                    if st_[0] == 'result':
                        rv_.append(st_[1])
                    for ch_ in ([st_[2], st_[3] or []] if st_[0] == 'if' else [st_[3]] if st_[0] == 'for' else [st_[1], st_[2]] if st_[0] == 'try' else
                                [a_ for _, a_ in st_[2]] + [st_[3] or []] if st_[0] == 'case' else []):
                        rwalk(ch_)
            rwalk(structured[0])
            if rv_ and all(v_.k == 'field' and decl_type(v_) == 'Boolean' for v_ in rv_):
                rtype_ = 'Boolean'
        head = 'function' + head[len('procedure'):-1] + ': ' + rtype_ + ';'
    if frame and frame.get('stdcall'):
        head = head[:-1] + '; stdcall;'
    uniq = []
    for c_ in classes.values():
        if not any(c_ is u_ for u_ in uniq):
            uniq.append(c_)
    names = [c['name'] for c in uniq]
    # a view read at offset 0..3 that has no methods is a pointer to a record, not an object
    recs = {c['name'] for c in uniq if RECVIEW and c['name'] != TV and c['slots'] == 0 and not c['meths'] and any(o < 4 for o in c['fields'])}
    # a record parameter passed by value (VALREC): the view is a plain record of the parameter's size
    valrecs = {}
    for e_ in allE:
        if getattr(e_, 'valrec', 0):
            valrecs[cls_of(e_)['name']] = e_.valrec
    recs -= set(valrecs)
    decl = ['type'] + [f'{n} = ^{n}R;' if n in recs else f'{n} = class;' for n in names if n not in valrecs]
    impl = []
    for c in uniq:
        parts, pos, pi = [], (0 if c['name'] in recs or c['name'] in valrecs else 4), 0
        akey_ = next((k_ for k_, c_ in classes.items() if c_ is c), None)
        prev_ = None
        for off in sorted(c['fields']):
            nm, t = c['fields'][off]
            if off < pos and ADDRSIZE and prev_ is not None and addr_only.get((akey_, prev_[0])) and t in ('Integer', 'Byte', 'Word', 'Boolean', 'Single')                     and prev_[2] == 'Integer' and off > prev_[0]:
                # the previous field is only passed by address: it is as long as the gap to this one
                gap_ = off - prev_[0]
                parts[-1] = f"{prev_[1]}: {({1: 'Byte', 2: 'Word'}.get(gap_) or f'array[0..{gap_ - 1}] of Byte')};"
                pos = off
            if off < pos:
                raise Fail('field overlap')
            prev_ = (off, nm, t)
            if off > pos:
                parts.append(f'Pad{pi}: array[0..{off - pos - 1}] of Byte;'); pi += 1
            parts.append(f'{nm}: {t};')
            mr_ = re.fullmatch(r'TR([0-9]+)', t)
            pos = off + (8 if t.startswith('TMP') else int(mr_[1]) if mr_ else {'Byte': 1, 'Word': 2, 'Boolean': 1, 'Double': 8, 'Int64': 8}.get(t, 4))
        meths = []
        for i_ in range(c['slots']):
            found = [d for d, sl in c['meths'].values() if sl == i_]
            meths.append(found[0] if found else f'procedure V{i_}; virtual;')
        meths += [d for d, sl in c['meths'].values() if sl is None]
        if c['name'] == TV and not (frame and (frame.get('stdcall') or frame.get('plain'))):
            meths.append(head)
        if c['name'] in recs:
            decl.append(f"{c['name']}R = record" + chr(10) + chr(10).join('  ' + p for p in parts) + chr(10) + 'end;')
            continue
        if c['name'] in valrecs:
            size_ = valrecs[c['name']]
            if pos > size_ or meths:
                raise Fail('value record layout')
            if size_ > pos:
                parts.append(f'Pad{pi}: array[0..{size_ - pos - 1}] of Byte;')
            decl.insert(1, f"{c['name']} = record" + chr(10) + chr(10).join('  ' + p for p in parts) + chr(10) + 'end;')
            continue
        decl.append(f"{c['name']} = class(TObject)" + chr(10) + chr(10).join('  ' + p for p in parts + meths) + chr(10) + 'end;')
        for d in meths:
            if d == head:
                continue
            dd = d.replace(' virtual;', '')
            impl += [re.sub(r'^(procedure|function) ', lambda mm: mm[1] + ' ' + c['name'] + '.', dd), stubbody(dd)]
    stdc = bool(frame and (frame.get('stdcall') or frame.get('plain')))
    if TV not in names and not stdc:
        decl += [f'{TV} = class(TObject) {head} end;']
    for cn_, base_ in isclasses.items():
        if base_ in recs:
            raise Fail('is on a record view')
        decl.append(f'{cn_} = class({base_}) end;')
    tys = [p for p in plain if p.startswith('type ')]
    pl = [p for p in plain if not p.startswith(('var ', 'type ', 'const '))]
    if USIG:
        pl = merge_decls(pl)
    vs = [p for p in plain if p.startswith(('var ', 'const '))]
    for t_, csig in ctor_impls.items():
        impl[:0] = [f'constructor TD{t_}.dep_{t_}{csig};', 'begin end;']
    for t_, (mk_, msig_, rt_) in cmeth_impls.items():
        impl[:0] = [f'{mk_} TM{t_}.dep_{t_}{msig_}{rt_};', 'begin end;' if not rt_ else stubbody(f'function x{rt_};')]
    for p in pl:
        impl += [p, stubbody(p)]
    pl = [p for p in pl]
    impl += [head if stdc else re.sub(r'^(procedure|function) ', lambda mm: mm[1] + ' ' + TV + '.', head)] + (['var ' + ' '.join(lv)] if lv else []) + ['begin', *('  ' + b for b in body), 'end;']
    if len(decl) == 1:
        decl = []
    # Imported-data cells: a variable read through a cell lives in the companion unit GC<k>;
    # a class-typed view of it is an absolute alias in this unit (still compiled through the cell).
    imported, gc, alias = set(x.get('imported', ())), [], []
    for rv_, fs_ in sorted(recfields.items()):
        # an imported record variable: a record view aliased over the companion unit's variable
        parts_, pos_, pi_ = [], 0, 0
        for off_ in sorted(fs_):
            if off_ < pos_:
                raise Fail('record field overlap')
            if off_ > pos_:
                parts_.append(f'Pad{pi_}: array[0..{off_ - pos_ - 1}] of Byte;'); pi_ += 1
            parts_.append(f'F{off_:X}: {fs_[off_]};')
            pos_ = off_ + {'Byte': 1}.get(fs_[off_], 4)
        tys.append(f'type TG{H(rv_)} = record ' + ' '.join(parts_) + ' end;')
        gc.append(f'  dep_{H(rv_)}: Pointer;')
        alias.append(f'  dep_{H(rv_)}: TG{H(rv_)} absolute GC{k}.dep_{H(rv_)};')
        vs[:] = [p_ for p_ in vs if not p_.startswith(f'var dep_{H(rv_)}:')]
    for p in list(vs):
        mv = re.fullmatch(r'var dep_([0-9A-F]{8}): (.+);', p)
        if mv and int(mv[1], 16) in imported:
            vs.remove(p)
            if mv[2] in BASIC or mv[2].startswith(('function', 'procedure')):
                gc.append(f'  dep_{mv[1]}: {mv[2]};')
            else:
                gc.append(f'  dep_{mv[1]}: Pointer;')
                alias.append(f'  dep_{mv[1]}: {mv[2]} absolute GC{k}.dep_{mv[1]};')
    if any(re.fullmatch(r'var dep_([0-9A-F]{8}): .+;', p) and int(p[8:16], 16) in imported for p in vs):
        raise Fail('cell var left')
    uses_ = [f'uses GC{k};'] if gc else []
    head_ = ['{$G+}'] if gc else []
    text = chr(10).join([f'unit GB{k};', *head_, 'interface', *uses_, *tys, *decl, *vs, *pl, *([head] if stdc else []), 'implementation',
                         *(['var', *alias] if alias else []), *impl, 'end.', ''])
    extra = {f'GC{k}': chr(10).join([f'unit GC{k};', 'interface', 'var', *gc, 'implementation', 'end.', ''])} if gc else {}
    kc = dict(keep_classes=sorted(isclasses)) if isclasses else {}
    if stdc:
        return dict(va=x['va'], key=k, size=x['size'], name=x['name'], unit='GB' + k, text=text, extra=extra, symbol=f'GB{k}.sub_{k}', keep=f'@sub_{k}', **kc)
    return dict(va=x['va'], key=k, size=x['size'], name=x['name'], unit='GB' + k, text=text, extra=extra, symbol=f'GB{k}.{TV}.sub_{k}', keep=f'@{TV}.sub_{k}', **kc)


if __name__ == '__main__':
    out = []
    import collections
    why = collections.Counter()
    for x in SRC:
        try:
            out.append(emit(x, lift(x, R), R))
        except AssertionError:
            why['literal'] += 1
        except Fail as e:
            why[str(e)[:30]] += 1
    (OUT / f'meth{R}.json').write_text(json.dumps(out, indent=0))
    print(len(out), sum(o['size'] for o in out), why.most_common(8))
    raise SystemExit
    ok = fail = 0
    import collections
    why = collections.Counter()
    for x in SRC:
        try:
            lift(x, 0); ok += 1
        except Fail as e:
            fail += 1; why[str(e)[:30]] += 1
    print(ok, fail, why.most_common(12))
