"""Round 13 (part): destructor lifter. `BeforeDestruction; <statements>; inherited Destroy; ClassDestroy`."""
import json, re, sys
from pathlib import Path
HERE = Path(__file__).parent
DTORS = json.loads(Path('C:/cossacks-deep/.local/run-8h/dtors.json').read_bytes())
H = lambda v: '%08X' % v
X = r'(0x[0-9a-f]+|\d+)'
N = lambda t: int(t, 16) if t.startswith('0x') else int(t)
FRAME = (r'push ebx ; push esi ; call 0x404954 ; mov ebx, edx ; mov esi, eax ; (.*?) ?mov edx, ebx ; and dl, 0xfc ; mov eax, esi ; '
         r'call (0x[0-9a-f]+) ; test bl, bl ; jle 0x[0-9a-f]+ ; mov eax, esi ; call 0x40493c ; pop esi ; pop ebx ; ret')


def lift(x):
    s = ' ; '.join(a.strip() for a in x['asm'])
    m = re.fullmatch(FRAME, s)
    if not m:
        return None
    rest, stmts, fields, meths, wm, extra = m[1], [], {}, [], [], []
    while rest:
        rest = rest.strip(' ;').strip()
        if not rest:
            break
        def take(p):
            nonlocal rest
            mm = re.match(p + r'(?: ;|$)', rest)
            if mm:
                rest = rest[mm.end():]
            return mm
        mm = take(rf'mov eax, dword ptr \[esi \+ {X}\] ; call 0x404574')
        if mm:
            fields[N(mm[1])] = 'TObject'; stmts.append(f'F{N(mm[1]):X}.Free;'); continue
        mm = take(rf'lea eax, \[esi \+ {X}\] ; call 0x412b18')
        if mm:
            fields[N(mm[1])] = 'TObject'; extra.append('procedure dep_00412B18(var Obj);'); stmts.append(f'dep_00412B18(F{N(mm[1]):X});'); continue
        mm = take(rf'mov eax, esi ; call {X}')
        if mm:
            t = H(N(mm[1])); meths.append(f'procedure dep_{t};'); stmts.append(f'dep_{t};'); continue
        mm = take(rf'mov eax, dword ptr \[esi \+ {X}\] ; call {X}')
        if mm:
            off, t = N(mm[1]), H(N(mm[2]))
            if fields.get(off, 'TW') != 'TW':
                return None
            fields[off] = 'TW'; wm.append(f'procedure dep_{t};'); stmts.append(f'F{off:X}.dep_{t};'); continue
        mm = take(rf'xor eax, eax ; mov dword ptr \[esi \+ {X}\], eax')
        if mm:
            fields.setdefault(N(mm[1]), 'Pointer'); stmts.append(f'F{N(mm[1]):X} := nil;'); continue
        return None
    return dict(stmts=stmts, fields=fields, meths=list(dict.fromkeys(meths)), wm=list(dict.fromkeys(wm)), extra=list(dict.fromkeys(extra)), parent=N(m[2]))


out = []
for x in DTORS:
    L = lift(x)
    if not L:
        continue
    k = H(x['va']); TV, TP = 'TV' + k, 'TP' + k
    parts, pos, i = [], 4, 0
    ok = True
    for off in sorted(L['fields']):
        if off < pos:
            ok = False; break
        if off > pos:
            parts.append(f'Pad{i}: array[0..{off - pos - 1}] of Byte;'); i += 1
        parts.append(f"F{off:X}: {L['fields'][off]};"); pos = off + 4
    if not ok:
        continue
    types = [f'TW = class(TObject) ' + ' '.join(L['wm']) + ' end;'] if L['wm'] else []
    iface = ['type', *types, f'{TP} = class(TObject) destructor Destroy; override; end;',
             f'{TV} = class({TP}) ' + ' '.join(parts) + ' ' + ' '.join(L['meths']) + ' destructor Destroy; override; end;', *L['extra']]
    impl = [x2 for e in L['extra'] for x2 in (e, 'begin end;')]
    impl += [x2 for w in L['wm'] for x2 in (w.replace('procedure ', 'procedure TW.'), 'begin end;')]
    impl += [f'destructor {TP}.Destroy;', 'begin end;']
    impl += [x2 for mth in L['meths'] for x2 in (mth.replace('procedure ', f'procedure {TV}.'), 'begin end;')]
    impl += [f'destructor {TV}.Destroy;', 'begin ' + ' '.join(L['stmts'] + ['inherited Destroy;']) + ' end;']
    text = '\n'.join([f'unit GB{k};', 'interface', *iface, 'implementation', *impl, 'end.', ''])
    out.append(dict(va=x['va'], key=k, size=x['size'], name=x['name'], unit='GB' + k, text=text, symbol=f'GB{k}.{TV}.Destroy',
                    keep=f'@{TV}.Destroy', binds={f'GB{k}.{TP}.Destroy': L['parent']}))
(HERE / 'dtors0.json').write_text(json.dumps(out, indent=0))
print(len(out), sum(o['size'] for o in out))
