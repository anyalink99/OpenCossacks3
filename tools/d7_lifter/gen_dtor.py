"""Destructors: `destructor Destroy; override; begin <body>; inherited; end;` (frame matched here,
body from the branch lifter, as gen_ctor2.py does for constructors).

Delphi 7 compiles an overriding destructor as
    [push ebx ; push esi (; push edi)] ; call @BeforeDestruction ; mov ebx, edx ; mov <self>, eax
    <body>
    mov edx, ebx ; and dl, 0FCh ; mov eax, <self> ; call <parent>.Destroy
    test bl, bl ; jle @1 ; mov eax, <self> ; call @ClassDestroy ; @1: pops ; ret
The parent is a stub class `TP<va>` whose Destroy is bound to the native call target (`binds`), or
TObject itself when the target is TObject.Destroy (bound by the System names). A jump to the
inherited call is the end of the body; a jump past it is Exit. A destructor without `inherited`
has no parent call before the test of the outermost flag.
"""
import os
import json, re, sys
from pathlib import Path
R = int(sys.argv[1]) if len(sys.argv) > 1 else 0
SRC = sys.argv[2] if len(sys.argv) > 2 else ''
sys.argv = [sys.argv[0], str(R), SRC]
import gen_br as gb
from gen_br import Lifter, E, Fail, N
import gen_meth as gm

TOBJECT_DESTROY = 0x404564
PRO = r'push ebx ; push esi(?P<edi> ; push edi)? ; call 0x404954 ; mov ebx, edx ; mov (?P<self>esi|edi), eax'
EPI = (r'(?P<inh>mov edx, ebx ; and dl, 0xfc ; mov eax, (?P=self) ; call (?P<parent>0x[0-9a-f]+) ; )?test bl, bl ; jle 0x[0-9a-f]+ ; '
       r'mov eax, (?P=self) ; call 0x40493c ;(?P<pops> pop edi ;)? pop esi ; pop ebx ; ret')


class DtorLifter(Lifter):
    def run(self):
        txt = [f'{m} {o}'.strip() for _, m, o in self.ins]
        s = ' ; '.join(txt)
        m = re.fullmatch(PRO + ' ; (?:.*? ; )??' + EPI, s)
        if not m or bool(m['edi']) != bool(m['pops']):
            raise Fail('frame')
        npro, nepi = 5 + bool(m['edi']), 7 + 4 * bool(m['inh']) + bool(m['pops'])
        stop = len(self.ins) - nepi
        self.exit_addr = self.ins[stop + (4 if m['inh'] else 0)][0]   # test bl, bl: past the inherited call
        self.end = self.ins[-1][0] + 1
        self.frame = False; self.nstack = 0; self.stdcall = False; self.param = False; self.isfunc = False
        regs = {m['self']: E('self')}
        body, _ = self.block(npro, stop, regs, set())
        self.parent = N(m['parent']) if m['inh'] else None  # None: no inherited call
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
    inh = ('inherited', [])
    if L.parent is not None:
        body = list(body) + [inh]
    k = gb.H(x['va']); TV, TP = 'TV' + k, 'TP' + k
    unit = gm.emit(x, (flat, calls, pending, saved), 0, structured=(body, gb.cond_text), frame=None, inherited=inh)
    if unit is None:
        return None
    t = unit['text'].replace('inherited Create;', 'inherited Destroy;')
    own = L.parent not in (TOBJECT_DESTROY, None)
    if own:
        t = t.replace(f'{TV} = class(TObject)', f'{TP} = class(TObject) destructor Destroy; override; end;' + chr(10) + f'{TV} = class({TP})', 1)
        if f'{TV} = class({TP})' not in t:
            raise Fail('no self class')
    elif f'{TV} = class(TObject)' not in t:
        raise Fail('no self class')
    head_m = re.search(rf'procedure sub_{k};', t)
    if not head_m:
        raise Fail('signature')
    t = t.replace(head_m[0], 'destructor Destroy; override;')
    if own:
        t = t.replace(f'procedure {TV}.sub_{k};', f'destructor {TP}.Destroy;' + chr(10) + 'begin end;' + chr(10) + f'destructor {TV}.Destroy;')
        unit.update(text=t, symbol=f'GB{k}.{TV}.Destroy', keep=f'@{TV}.Destroy', binds={f'GB{k}.{TP}.Destroy': L.parent})
    else:
        t = t.replace(f'procedure {TV}.sub_{k};', f'destructor {TV}.Destroy;')
        unit.update(text=t, symbol=f'GB{k}.{TV}.Destroy', keep=f'@{TV}.Destroy')
    return unit


if __name__ == '__main__':
    import collections
    src = gm.prepare(json.loads(Path(SRC).read_bytes()))
    out, why = [], collections.Counter()
    for x in src:
        try:
            L = DtorLifter(x)
            u = emit(x, L, L.run())
            if u:
                out.append(u)
        except gb.Fail as e:
            why[str(e)[:26]] += 1
        except (AssertionError, KeyError, StopIteration, TypeError) as e:
            why['err ' + type(e).__name__] += 1
    (Path(os.environ.get('LIFT_OUT', '.')) / f'dtor{R}.json').write_text(json.dumps(out, indent=0))
    print(len(out), sum(o['size'] for o in out), why.most_common(10))
