"""Round 10b: unit Finalization routines with explicit finalization statements."""
import json, re, sys
from pathlib import Path
POOL = json.loads(Path('C:/cossacks-deep/.local/run-8h/reloc-pool.json').read_bytes()) + json.loads(Path(__file__).resolve().parents[1].joinpath('g4/cands.json').read_bytes())
LED = {f['va'] for f in json.loads(Path('C:/cossacks-deep/recovery/accepted.json').read_bytes())['functions']}
HEAD = r'push ebp ; mov ebp, esp ; xor eax, eax ; push ebp ; push 0x[0-9a-f]+ ; push dword ptr fs:\[eax\] ; mov dword ptr fs:\[eax\], esp ; inc dword ptr \[0x[0-9a-f]+\] ; jne 0x[0-9a-f]+ ; (.*?)'
TAIL = r' ?xor eax, eax ; pop edx ; pop ecx ; pop ecx ; mov dword ptr fs:\[eax\], edx ; push 0x[0-9a-f]+ ; ret ; jmp 0x404d1c ; jmp 0x[0-9a-f]+ ; pop ebp ; ret'
H = lambda v: '%08X' % v
out = []
seen = set()
for x in POOL:
    if x['va'] in seen or x['va'] in LED or not x['name'].endswith('.Finalization'):
        continue
    seen.add(x['va'])
    s = ' ; '.join(a.strip() for a in x['asm']); k = H(x['va'])
    m = re.fullmatch(HEAD + TAIL, s)
    if not m:
        continue
    body = m[1].strip().rstrip(';').strip()
    stmts, stubs, globs, strings = [], [], {}, []
    rest = body
    ok = True
    while rest:
        rest = rest.strip(' ;')
        if not rest:
            break
        mm = re.match(r'mov eax, dword ptr \[(0x[0-9a-f]+)\] ; call 0x404574 ; xor eax, eax ; mov dword ptr \[(0x[0-9a-f]+)\], eax', rest)
        if mm and mm[1] == mm[2]:
            g = H(int(mm[1], 16)); globs[g] = 'TObject'; stmts.append(f'dep_{g}.Free; dep_{g} := nil;'); rest = rest[mm.end():]; continue
        mm = re.match(r'mov eax, dword ptr \[(0x[0-9a-f]+)\] ; call (0x[0-9a-f]+)', rest)
        if mm and mm[2] not in ('0x404574', '0x405400'):
            g, t = H(int(mm[1], 16)), H(int(mm[2], 16)); globs.setdefault(g, 'Pointer')
            stubs.append(f'procedure dep_{t}(P: Pointer);'); stmts.append(f'dep_{t}(dep_{g});'); rest = rest[mm.end():]; continue
        mm = re.match(r'call (0x[0-9a-f]+)', rest)
        if mm and mm[1] not in ('0x404574', '0x405400'):
            t = H(int(mm[1], 16)); stubs.append(f'procedure dep_{t};'); stmts.append(f'dep_{t};'); rest = rest[mm.end():]; continue
        mm = re.match(r'mov eax, (0x[0-9a-f]+) ; call 0x405400', rest)
        if mm:
            strings.append(int(mm[1], 16)); rest = rest[mm.end():]; continue
        ok = False
        break
    if not ok or not stmts or strings != sorted(strings, reverse=True):
        continue
    decls = [f'var dep_{g}: {t};' for g, t in sorted(globs.items())]
    if strings:
        decls.append('var ' + ', '.join('dep_%08X' % g for g in sorted(strings)) + ': AnsiString;')
    stubs = list(dict.fromkeys(stubs))
    impl = [x for st in stubs for x in (st, 'begin end;')]
    text = '\n'.join([f'unit GB{k};', 'interface', *decls, *stubs, f'procedure sub_{k};', 'implementation', *impl,
                      f'procedure sub_{k};', 'begin end;', 'initialization', 'finalization', '  ' + ' '.join(stmts), 'end.', ''])
    out.append(dict(va=x['va'], key=k, size=x['size'], name=x['name'], unit='GB' + k, text=text, symbol=f'GB{k}.Finalization', keep=f'@sub_{k}'))
Path(__file__).with_name('fin2.json').write_text(json.dumps(out, indent=0))
print(len(out), sum(o['size'] for o in out))
