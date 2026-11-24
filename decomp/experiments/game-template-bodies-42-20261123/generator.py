"""Unit initialization and finalization sections with user code.

Initialization: `<Unit>.<Unit>` routines of the shape
    sub dword ptr [InitCount], 1 ; jae @done ; <body> ; @done: ret
The body is lifted by the branch lifter as a plain procedure (variant 10) and moved into the unit's
`initialization` section; the compiled counter is bound to the native one (counter_binding, as for
finalizations). A body that needs local variables is left out: an initialization section has none.

Finalizations with user code (`finalization FList.Free;`): the compiler's frame
    <try frame> ; inc dword ptr [InitCount] ; jne @done ; <body> ; <AnsiString clears> ; <finally tail>
gets the body from the branch lifter in the `finalization` section; AnsiString globals cleared after
it are declared as in gen_fin.py. Plain finalizations without a body are gen_fin.py's.

    python tools/d7_lifter/gen_init.py VARIANT POOL.json
"""
import json, os, re, sys
from pathlib import Path
V = sys.argv[1] if len(sys.argv) > 1 else '0'
SRC = sys.argv[2] if len(sys.argv) > 2 else ''
sys.argv = [sys.argv[0], '10', SRC]
import gen_br as gb
import gen_meth as gm

NL = chr(10)
FPRO = (r'push ebp ; mov ebp, esp ; xor eax, eax ; push ebp ; push 0x[0-9a-f]+ ; push dword ptr fs:\[eax\] ; '
        r'mov dword ptr fs:\[eax\], esp ; inc dword ptr \[0x[0-9a-f]+\] ; jne 0x[0-9a-f]+')
FEPI = (r'xor eax, eax ; pop edx ; pop ecx ; pop ecx ; mov dword ptr fs:\[eax\], edx ; push 0x[0-9a-f]+ ; ret ; '
        r'jmp 0x404d1c ; jmp 0x[0-9a-f]+ ; pop ebp ; ret')
CLEAR = r'mov eax, (0x[0-9a-f]+) ; (?:call 0x405400|mov ecx, (0x[0-9a-f]+|\d+) ; mov edx, dword ptr \[0x401118\] ; call 0x406270)'
BODY = r'\nprocedure sub_{sk};\n(var [^\n]*\n)?begin\n(.*)\nend;\nend\.\n?$'


def body_of(x, ins, a, b):
    """Lift ins[a:b] (followed by a synthetic ret) as a plain procedure body: (unit head, body, key)."""
    y = dict(x, va=ins[a][0], ins=ins[a:b] + [(ins[b][0], 'ret', '')])
    y.pop('hex', None)
    unit = gb.emit(y, gb.Lifter(y).run())
    if unit is None:
        raise gb.Fail('emit')
    t = unit['text']; sk = '%08X' % ins[a][0]
    m = re.search(BODY.replace('{sk}', sk), t, re.S)
    if not m:
        raise gb.Fail('body')
    if m[1]:
        raise gb.Fail('locals')
    return t[:m.start()], m[2], sk


def rename(head, sk, k):
    return head.replace(f'GB{sk}', f'GB{k}').replace(f'sub_{sk}', f'sub_{k}').replace(f'TV{sk}', f'TV{k}')


def lift_fin(x):
    k = '%08X' % x['va']
    ins = [(i.address, i.mnemonic, i.op_str) for i in gb.MD.disasm(bytes.fromhex(x['hex']), x['va'])]
    s = ' ; '.join(f'{m} {o}'.strip() for _, m, o in ins)
    if len(ins) < 22 or not (re.match(FPRO + ' ; ', s) and re.search(' ; ' + FEPI + '$', s)):
        raise gb.Fail('shape')
    a, b = 9, len(ins) - 11
    if gb.N(ins[8][2]) != ins[b][0]:
        raise gb.Fail('skip target')
    # trailing AnsiString clears (descending addresses) belong to the compiler, not the body
    items, e = [], b
    while True:
        for n_ in (2, 4):
            if e - n_ < a:
                continue
            seg = ' ; '.join(f'{m} {o}'.strip() for _, m, o in ins[e - n_:e])
            mm = re.fullmatch(CLEAR, seg)
            if mm:
                items.append((int(mm[1], 16), int(mm[2], 0) if mm[2] else 0)); e -= n_
                break
        else:
            break
    if e == a:
        raise gb.Fail('no body')
    gs = [g for g, _ in items]
    if gs != sorted(gs):  # collected backwards: the code clears in descending address order
        raise gb.Fail('order')
    head, body, sk = body_of(x, ins, a, e)
    decl = ''.join(f'var dep_{g:08X}: ' + (f'array[0..{n - 1}] of AnsiString;' if n else 'AnsiString;') + NL for g, n in sorted(items))
    head = rename(head, sk, k).replace(NL + 'interface' + NL, NL + 'interface' + NL + decl, 1)
    text = head + NL + f'procedure sub_{k};' + NL + 'begin end;' + NL + 'initialization' + NL + 'finalization' + NL + body + NL + 'end.' + NL
    unit = dict(va=x['va'], key=k, size=x['size'], name=x['name'], unit='GB' + k, text=text, symbol=f'GB{k}.Finalization', keep=f'@sub_{k}')
    if any(n for _, n in items):
        unit['binds'] = {'System.@FinalizeArray': 0x406270}  # as ds-debug-bridges-20261117 binds it
    return unit


def lift(x):
    k = '%08X' % x['va']
    ins = [(i.address, i.mnemonic, i.op_str) for i in gb.MD.disasm(bytes.fromhex(x['hex']), x['va'])]
    if not (len(ins) >= 2 and ins[0][1] == 'sub' and re.fullmatch(r'dword ptr \[0x[0-9a-f]+\], 1', ins[0][2]) and ins[-1][1:] == ('ret', '')):
        raise gb.Fail('shape')
    if len(ins) == 2:
        text = NL.join([f'unit GB{k};', 'interface', f'procedure sub_{k};', 'implementation', f'procedure sub_{k};', 'begin end;', 'initialization', 'end.', ''])
    else:
        if not (ins[1][1] == 'jae' and gb.N(ins[1][2]) == ins[-1][0]):
            raise gb.Fail('shape')
        head, body, sk = body_of(x, ins, 2, len(ins) - 1)
        text = rename(head, sk, k) + NL + f'procedure sub_{k};' + NL + 'begin end;' + NL + 'initialization' + NL + body + NL + 'end.' + NL
    return dict(va=x['va'], key=k, size=x['size'], name=x['name'], unit='GB' + k, text=text, symbol=f'GB{k}.GB{k}', keep=f'@sub_{k}')


if __name__ == '__main__':
    import collections
    src = gm.prepare(json.loads(Path(SRC).read_bytes()))
    out, why = [], collections.Counter()
    for x in src:
        if not x['name'].endswith(('.Initialization', '.Finalization')):
            continue
        try:
            out.append(lift(x) if x['name'].endswith('.Initialization') else lift_fin(x))
        except gb.Fail as e:
            why[str(e)[:26]] += 1
        except (AssertionError, KeyError, StopIteration, TypeError, IndexError) as e:
            why['err ' + type(e).__name__] += 1
    (Path(os.environ.get('LIFT_OUT', '.')) / f'init{V}.json').write_text(json.dumps(out, indent=0))
    print(len(out), sum(o['size'] for o in out), why.most_common(10))
