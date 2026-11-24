"""Round 19: constructors whose bodies need the branch-aware lifter (frame from gen_ctor, body from gen_br)."""
import os
import json, re, sys
from pathlib import Path
HERE = Path(__file__).parent
R = int(sys.argv[1]) if len(sys.argv) > 1 else 0
SRC = sys.argv[2] if len(sys.argv) > 2 else ''
sys.argv = [sys.argv[0], str(R), SRC]
import gen_br as gb
from gen_br import Lifter, E, Fail, N
import gen_meth as gm
FRAMED = os.environ.get('FRAMED', '1') == '1'

FRAMES = [
    (r'push ebx ; push esi ; test dl, dl ; je 0x[0-9a-f]+ ; add esp, -0x10 ; call 0x4048ec ; mov ebx, edx ; mov esi, eax',
     r'mov eax, esi ; test bl, bl ; je 0x[0-9a-f]+ ; call 0x404944 ; pop dword ptr fs:\[0\] ; add esp, 0xc ; mov eax, esi ; pop esi ; pop ebx ; ret',
     dict(esi='self', ecx='param'), 8, 10),
    (r'push ebx ; push esi ; push edi ; test dl, dl ; je 0x[0-9a-f]+ ; add esp, -0x10 ; call 0x4048ec ; mov esi, ecx ; mov ebx, edx ; mov edi, eax',
     r'mov eax, edi ; test bl, bl ; je 0x[0-9a-f]+ ; call 0x404944 ; pop dword ptr fs:\[0\] ; add esp, 0xc ; mov eax, edi ; pop edi ; pop esi ; pop ebx ; ret',
     dict(edi='self', esi='param'), 10, 11),
    (r'push ebx ; push esi ; push edi ; test dl, dl ; je 0x[0-9a-f]+ ; add esp, -0x10 ; call 0x4048ec ; mov ebx, edx ; mov esi, eax',
     r'mov eax, esi ; test bl, bl ; je 0x[0-9a-f]+ ; call 0x404944 ; pop dword ptr fs:\[0\] ; add esp, 0xc ; mov eax, esi ; pop edi ; pop esi ; pop ebx ; ret',
     dict(esi='self', ecx='param'), 9, 11),
    (r'push ebx ; push esi ; push edi ; test dl, dl ; je 0x[0-9a-f]+ ; add esp, -0x10 ; call 0x4048ec ; mov ebx, edx ; mov edi, eax',
     r'mov eax, edi ; test bl, bl ; je 0x[0-9a-f]+ ; call 0x404944 ; pop dword ptr fs:\[0\] ; add esp, 0xc ; mov eax, edi ; pop edi ; pop esi ; pop ebx ; ret',
     dict(edi='self', ecx='param'), 9, 11),
]

# The flag in a stack slot: `push ebp ; mov ebp, esp ; push ecx` frame, `mov byte ptr [ebp - 1], dl`,
# the first parameter (ecx) parked in a saved register and stack parameters at [ebp + 8] (ret N)
PRO_F = (r'push ebp ; mov ebp, esp ; push ecx ; push ebx ; push esi(?P<edi> ; push edi)? ; test dl, dl ; je 0x[0-9a-f]+ ; '
         r'add esp, -0x10 ; call 0x4048ec ;(?: mov (?P<preg>esi|edi|ebx), ecx ;)? mov byte ptr \[ebp - 1\], dl ; mov (?P<self>ebx|esi|edi), eax')
EPI_F = (r'mov eax, (?P<self>ebx|esi|edi) ; cmp byte ptr \[ebp - 1\], 0 ; je 0x[0-9a-f]+ ; call 0x404944 ; pop dword ptr fs:\[0\] ; '
         r'add esp, 0xc ; mov eax, (?P=self) ;(?P<edi> pop edi ;)? pop esi ; pop ebx ; pop ecx ; pop ebp ; ret(?: (?P<ret>0x[0-9a-f]+|\d+))?')


# The flag kept in bl, the frame only for stack parameters (e.g. Single parameters): `push ebp ;
# mov ebp, esp ; push ebx ; push esi [; push edi]`, `ret N`
PRO_R = (r'push ebp ; mov ebp, esp ; push ebx ; push esi(?P<edi> ; push edi)? ; test dl, dl ; je 0x[0-9a-f]+ ; '
         r'add esp, -0x10 ; call 0x4048ec ;(?: mov (?P<preg>esi|edi), ecx ;)? mov ebx, edx ; mov (?P<self>esi|edi), eax')
EPI_R = (r'mov eax, (?P<self>esi|edi) ; test bl, bl ; je 0x[0-9a-f]+ ; call 0x404944 ; pop dword ptr fs:\[0\] ; '
         r'add esp, 0xc ; mov eax, (?P=self) ;(?P<edi> pop edi ;)? pop esi ; pop ebx ; pop ebp ; ret(?: (?P<ret>0x[0-9a-f]+|\d+))?')
FRAMEDR = os.environ.get('FRAMEDR', '1') == '1'


class CtorLifter(Lifter):
    def framed(self, s):
        mp = re.match(PRO_F + ' ;', s); me = re.search(' ; ' + EPI_F + '$', s)
        if FRAMEDR and not (mp and me):
            mp = re.match(PRO_R + ' ;', s); me = re.search(' ; ' + EPI_R + '$', s)
        if not (FRAMED and mp and me and mp['self'] == me['self'] and bool(mp['edi']) == bool(me['edi'])):
            raise Fail('frame')
        npro = mp.group(0).count(' ; ') + 1; nepi = me.group(0).count(' ; ')
        self.exit_addr = self.ins[len(self.ins) - nepi][0]
        self.end = self.ins[-1][0] + 1
        self.frame = True; self.stdcall = False; self.sp = getattr(self, 'sp', {})
        self.nstack = N(me['ret']) // 4 if me['ret'] else 0
        self.param = True
        regs = {mp['self']: E('self')}
        if mp['preg']:
            regs[mp['preg']] = E('param', 0)
        else:
            regs['ecx'] = E('param', 0)
        self.frameinfo = dict(frame=True, nstack=self.nstack, stdcall=False, minregs=1 if self.nstack else 0)
        return npro, nepi, regs

    def run(self):
        txt = [f'{m} {o}'.strip() for _, m, o in self.ins]
        s = ' ; '.join(txt)
        self.frameinfo = None
        for pro, epi, roles, npro, nepi in FRAMES:
            if re.match(pro + ' ;', s) and re.search(' ; ' + epi + '$', s):
                self.exit_addr = self.ins[len(self.ins) - nepi][0]
                self.end = self.ins[-1][0] + 1
                self.frame = False; self.nstack = 0; self.stdcall = False
                self.param = 'param' in roles.values()
                regs = {}
                for r_, role in roles.items():
                    regs[r_] = E('self') if role == 'self' else E('param', 0)
                break
        else:
            npro, nepi, regs = self.framed(s)
        body, _ = self.block(npro, len(self.ins) - nepi, regs, set())
        # first call on Self with edx = 0 -> inherited Create
        parent = None
        for n_, st in enumerate(body):
            if st[0] == 'call':
                c = self.calls[st[1]]
                if c['kind'] == 'static' and c['obj'].k == 'self' and c['args'] and c['args'][0].k == 'imm' and c['args'][0].a[0] == 0:
                    parent = c['target']
                    body[n_] = ('inherited', c['args'][1:])
                    if st[1] in self.pending:
                        self.pending.remove(st[1])
                    break
            if st[0] in ('if', 'exit_if'):
                break
        self.parent = parent
        return body, self.calls, self.pending, [], None


def emit(x, L, lifted):
    body, calls, pending, saved, _ = lifted
    if gb.TEMPS or gb.RETTEMPS:
        body, nt = gb.introduce_temps(body, calls, pending, ('field', 'ret', 'glob') if gb.TEMPS else ('ret',))
        if gb.TEMPS and not nt:
            return None
    flat = []

    def walk(t):
        for s_ in t:
            if s_[0] == 'if':
                walk(s_[2]); walk(s_[3] or [])
            elif s_[0] not in ('exit_if', 'inherited'):
                flat.append(s_)
    walk(body)
    inh = next((s_ for s_ in body if s_[0] == 'inherited'), ('inherited', []))
    k = gb.H(x['va']); TV, TP = 'TV' + k, 'TP' + k
    unit = gm.emit(x, (flat, calls, pending, saved), 0, structured=(body, gb.cond_text), frame=L.frameinfo, inherited=inh)
    if unit is None:
        return None
    t = unit['text']
    args = inh[1]
    psig = '(' + '; '.join(f'P{i}: Integer' for i in range(len(args))) + ')' if args else ''
    if L.parent is not None:
        t = t.replace(f'{TV} = class(TObject)', f'{TP} = class(TObject) constructor Create{psig}; end;' + chr(10) + f'{TV} = class({TP})', 1)
        if f'{TV} = class({TP})' not in t:
            raise Fail('no self class')
    elif f'{TV} = class(TObject)' not in t:
        raise Fail('no self class')
    head_m = re.search(rf'procedure sub_{k}(\([^)]*\))?;', t)
    sig = head_m[1] or ''
    t = t.replace(head_m[0], f'constructor Create{sig};')
    if L.parent is not None:
        t = t.replace(f'procedure {TV}.sub_{k}{sig};', f'constructor {TP}.Create{psig};' + chr(10) + 'begin end;' + chr(10) + f'constructor {TV}.Create{sig};')
        unit.update(text=t, symbol=f'GB{k}.{TV}.Create', keep=f'@{TV}.Create', binds={f'GB{k}.{TP}.Create': L.parent})
    else:
        t = t.replace(f'procedure {TV}.sub_{k}{sig};', f'constructor {TV}.Create{sig};')
        unit.update(text=t, symbol=f'GB{k}.{TV}.Create', keep=f'@{TV}.Create')
    return unit


if __name__ == '__main__':
    import collections
    src = gm.prepare(json.loads(Path(SRC).read_bytes()))
    out, why = [], collections.Counter()
    for x in src:
        try:
            L = CtorLifter(x)
            u = emit(x, L, L.run())
            if u:
                out.append(u)
        except gb.Fail as e:
            why[str(e)[:26]] += 1
        except (AssertionError, KeyError, StopIteration, TypeError) as e:
            why['err ' + type(e).__name__] += 1
    (Path(os.environ.get('LIFT_OUT', '.')) / f'ctor{R}.json').write_text(json.dumps(out, indent=0))
    print(len(out), sum(o['size'] for o in out), why.most_common(10))
