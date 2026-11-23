"""Round 12: constructor lifter. Turns `ClassCreate; <statements on Self>; AfterConstruction` into Pascal."""
import json, re, struct, sys
from pathlib import Path
HERE = Path(__file__).parent
R = int(sys.argv[1]) if len(sys.argv) > 1 else 0
CTORS = json.loads(Path('C:/cossacks-deep/.local/run-8h/ctors2.json').read_bytes())
ORACLE = json.loads(Path('C:/cossacks-deep/.local/run-8h/class-oracle.json').read_bytes())
BYNAME = {r['name']: r for r in ORACLE.values()}
from gen10 import kind
from lits import lit, pas
H = lambda v: '%08X' % v
X = r'(0x[0-9a-f]+|\d+)'
N = lambda t: int(t, 16) if t.startswith('0x') else int(t)

PRO1 = r'push ebx ; push esi ; test dl, dl ; je 0x[0-9a-f]+ ; add esp, -0x10 ; call 0x4048ec ; mov ebx, edx ; mov esi, eax ; '
EPI1 = r'mov eax, esi ; test bl, bl ; je 0x[0-9a-f]+ ; call 0x404944 ; pop dword ptr fs:\[0\] ; add esp, 0xc ; mov eax, esi ; pop esi ; pop ebx ; ret'
PRO2 = r'push ebx ; push esi ; push edi ; test dl, dl ; je 0x[0-9a-f]+ ; add esp, -0x10 ; call 0x4048ec ; mov esi, ecx ; mov ebx, edx ; mov edi, eax ; '
PRO3 = r'push ebx ; push esi ; push edi ; test dl, dl ; je 0x[0-9a-f]+ ; add esp, -0x10 ; call 0x4048ec ; mov ebx, edx ; mov esi, eax ; '
EPI3 = r'mov eax, esi ; test bl, bl ; je 0x[0-9a-f]+ ; call 0x404944 ; pop dword ptr fs:\[0\] ; add esp, 0xc ; mov eax, esi ; pop edi ; pop esi ; pop ebx ; ret'
EPI2 = r'mov eax, edi ; test bl, bl ; je 0x[0-9a-f]+ ; call 0x404944 ; pop dword ptr fs:\[0\] ; add esp, 0xc ; mov eax, edi ; pop edi ; pop esi ; pop ebx ; ret'


def fval(v, typ):
    if typ == 'Single':
        f = struct.unpack('<f', v.to_bytes(4, 'little'))[0]
        return repr(f)
    return str(v - (1 << 32) if v & 0x80000000 else v)


def lift(x, oracle_fields):
    s = ' ; '.join(a.strip() for a in x['asm']) + ' '
    m3 = re.fullmatch(PRO3 + r'(.*?)' + EPI3 + ' ', s)
    m = re.fullmatch(PRO1 + r'(.*?)' + EPI1 + ' ', s) or re.fullmatch(PRO2 + r'(.*?)' + EPI2 + ' ', s) or m3
    if not m:
        return None
    two = s.startswith('push ebx ; push esi ; push edi') and not m3
    S, P = ('edi', 'esi') if two else ('esi', None)
    body = m[1].strip()
    stmts, fields, deps, decls, binds, ctors, parent = [], {}, [], [], {}, {}, None
    third = []
    parent_sig = ''

    def field(off, typ):
        known = oracle_fields.get(off)
        if known and known.get('kind') in ('Float',) and typ == 'Integer':
            typ = 'Single'
        if known and known.get('kind') == 'AnsiString':
            typ = 'AnsiString'
        old = fields.get(off)
        if old and old != typ:
            raise ValueError('field type conflict')
        fields[off] = typ
        return f'F{off:X}'

    rest = body
    while rest:
        rest = rest.strip(' ;').strip()
        if not rest:
            break
        def take(pattern):
            nonlocal rest
            mm = re.match(pattern + r'(?: ;|$)', rest)
            if mm:
                rest = rest[mm.end():]
            return mm
        if parent is None:
            mm = take(rf'xor edx, edx ; mov eax, {S} ; call {X}')
            if mm:
                parent = N(mm[1]); stmts.append('inherited Create;'); continue
            if P:
                mm = take(rf'mov ecx, {P} ; xor edx, edx ; mov eax, {S} ; call {X}')
                if mm:
                    parent = N(mm[1]); parent_sig = '(A: TObject)'; stmts.append('inherited Create(A);'); continue
            mm = take(rf'mov ecx, dword ptr \[{X}\] ; xor edx, edx ; mov eax, {S} ; call {X}')
            if mm and kind(N(mm[1])) == 'CLS':
                c = H(N(mm[1])); parent = N(mm[2]); parent_sig = '(C: TClass)'
                decls.append(f'var dep_{c}: TClass;'); stmts.append(f'inherited Create(dep_{c});'); continue
        mm = take(rf'mov dword ptr \[{S} \+ {X}\], {X}')
        if mm:
            off = N(mm[1])
            if mm[2] == '0xffffffff' or not mm[2].startswith('0x'):
                stmts.append(f'{field(off, "Integer")} := {fval(N(mm[2]), "Integer")};'); continue
            v = N(mm[2])
            typ = 'Single' if (oracle_fields.get(off, {}).get('kind') == 'Float' or (v > 0x30000000 and v & 0xffff == 0)) else 'Integer'
            stmts.append(f'{field(off, typ)} := {fval(v, typ)};'); continue
        mm = take(rf'mov (byte|word) ptr \[{S} \+ {X}\], {X}')
        if mm:
            typ = 'Byte' if mm[1] == 'byte' else 'Word'
            stmts.append(f'{field(N(mm[2]), typ)} := {N(mm[3])};'); continue
        mm = take(rf'xor eax, eax ;((?: mov dword ptr \[{S} \+ (?:0x[0-9a-f]+|\d+)\], eax(?: ;(?= mov dword ptr \[{S}))?)+)')
        if mm:
            for off in re.findall(r'\+ (0x[0-9a-f]+|\d+)\]', mm[1]):
                stmts.append(f'{field(N(off), "Integer")} := 0;')
            continue
        if P:
            mm = take(rf'mov dword ptr \[{S} \+ {X}\], {P}')
            if mm:
                stmts.append(f'{field(N(mm[1]), "Pointer")} := A;'); continue
        mm = take(rf'(mov ecx, {S} ; )?mov dl, 1 ; mov eax, dword ptr \[{X}\] ; call {X} ; mov dword ptr \[{S} \+ {X}\], eax')
        if mm and kind(N(mm[2])) == 'CLS':
            c, ctor, off = H(N(mm[2])), H(N(mm[3])), N(mm[4])
            arg = '(Self)' if mm[1] else ''
            ctors[ctor] = '(A: TObject)' if mm[1] else ''
            decls.append(f'var dep_{c}: TD{ctor}C;')
            stmts.append(f'{field(off, "TD" + ctor)} := dep_{c}.dep_{ctor}{arg};'); continue
        mm = take(rf'lea eax, \[{S} \+ {X}\] ; mov edx, {X} ; call 0x405454')
        if mm and kind(N(mm[2])) == 'LIT':
            stmts.append(f'{field(N(mm[1]), "AnsiString")} := {pas(lit(N(mm[2])))};'); continue
        mm = take(rf'lea eax, \[{S} \+ {X}\] ; call 0x405400')
        if mm:
            stmts.append(f"{field(N(mm[1]), 'AnsiString')} := '';"); continue
        mm = take(rf'(xor ecx, ecx|mov ecx, {S}) ; mov dl, 1 ; mov eax, dword ptr \[{X}\] ; call {X} ; mov dword ptr \[{S} \+ {X}\], eax')
        if mm and kind(N(mm[2])) == 'CLS':
            c, ctor, off = H(N(mm[2])), H(N(mm[3])), N(mm[4])
            ctors[ctor] = '(A: TObject)'
            decls.append(f'var dep_{c}: TD{ctor}C;')
            stmts.append(f"{field(off, 'TD' + ctor)} := dep_{c}.dep_{ctor}({'nil' if mm[1].startswith('xor') else 'Self'});"); continue
        if not P:
            mm = take(rf'mov dword ptr \[{S} \+ {X}\], ecx')
            if mm:
                third.append(1); stmts.append(f"{field(N(mm[1]), 'Pointer')} := A;"); continue
        mm = take(rf'mov eax, dword ptr \[{X}\] ; mov edx, dword ptr \[eax\] ; mov dword ptr \[{S} \+ {X}\], edx')
        if mm and kind(N(mm[1])) == 'G':
            g = H(N(mm[1])); decls.append(f'var dep_{g}: ^Pointer;')
            stmts.append(f"{field(N(mm[2]), 'Pointer')} := dep_{g}^;"); continue
        mm = take(rf'mov eax, {S} ; call {X}')
        if mm:
            t = H(N(mm[1])); deps.append(f'procedure dep_{t};'); stmts.append(f'dep_{t};'); continue
        mm = take(rf'mov edx, {X} ; mov eax, {S} ; call {X}')
        if mm:
            t = H(N(mm[2])); deps.append(f'procedure dep_{t}(V: Integer);'); stmts.append(f'dep_{t}({fval(N(mm[1]), "Integer")});'); continue
        mm = take(rf'mov eax, dword ptr \[{S} \+ {X}\] ; call {X}')
        if mm:
            off, t = N(mm[1]), H(N(mm[2]))
            stmts.append(f'TW(F{off:X}).dep_{t};'); fields.setdefault(off, 'Pointer'); deps.append(('W', f'procedure dep_{t};')); continue
        FAIL.append(rest[:110])
        return None
    if parent is None:
        return None
    return dict(stmts=stmts, fields=fields, deps=deps, decls=list(dict.fromkeys(decls)), ctors=ctors, parent=parent,
                parent_sig=parent_sig, two=two or bool(third))


def render(x, L):
    k = H(x['va']); TV, TP = 'TV' + k, 'TP' + k
    sig = '(A: TObject)' if L['two'] else ''
    parts, pos, i = [], 4, 0
    width = {'Byte': 1, 'Word': 2}
    for off in sorted(L['fields']):
        typ = L['fields'][off]
        if off < pos:
            return None
        if off > pos:
            parts.append(f'Pad{i}: array[0..{off - pos - 1}] of Byte;'); i += 1
        parts.append(f'F{off:X}: {typ};'); pos = off + width.get(typ, 4)
    tw = [d[1] for d in L['deps'] if isinstance(d, tuple)]
    meths = list(dict.fromkeys(d for d in L['deps'] if isinstance(d, str)))
    types = []
    for ctor, csig in L['ctors'].items():
        types += [f'TD{ctor} = class(TObject) constructor dep_{ctor}{csig}; end;', f'TD{ctor}C = class of TD{ctor};']
    if tw:
        types.append(f'TW = class(TObject) ' + ' '.join(dict.fromkeys(tw)) + ' end;')
    iface = ['type', *types, f'{TP} = class(TObject) constructor Create{L["parent_sig"]}; end;',
             f'{TV} = class({TP}) ' + ' '.join(parts) + ' ' + ' '.join(meths) + f' constructor Create{sig}; end;', *L['decls']]
    impl = []
    for ctor, csig in L['ctors'].items():
        impl += [f'constructor TD{ctor}.dep_{ctor}{csig};', 'begin end;']
    for t in dict.fromkeys(tw):
        impl += [t.replace('procedure ', 'procedure TW.'), 'begin end;']
    impl += [f'constructor {TP}.Create{L["parent_sig"]};', 'begin end;']
    for mth in meths:
        impl += [mth.replace('procedure ', f'procedure {TV}.'), 'begin end;']
    impl += [f'constructor {TV}.Create{sig};', 'begin ' + ' '.join(L['stmts']) + ' end;']
    text = '\n'.join([f'unit GB{k};', 'interface', *iface, 'implementation', *impl, 'end.', ''])
    return dict(va=x['va'], key=k, size=x['size'], name=x['name'], unit='GB' + k, text=text, symbol=f'GB{k}.{TV}.Create',
                keep=f'@{TV}.Create', binds={f'GB{k}.{TP}.Create': L['parent']})


FAIL = []
out, miss = [], 0
for x in CTORS:
    cls = x['name'].rsplit('.', 2)[-2] if x['name'].count('.') >= 2 else None
    of = {int(k, 16): v for k, v in BYNAME.get(cls, {}).get('fields', {}).items()}
    try:
        L = lift(x, of)
    except (ValueError, AssertionError):
        L = None
    r = render(x, L) if L else None
    if r:
        out.append(r)
    else:
        miss += 1
(HERE / 'ctors0.json').write_text(json.dumps(out, indent=0))
print(len(out), sum(o['size'] for o in out), 'miss', miss)
import collections
for k, v in collections.Counter(re.sub(r'0x[0-9a-f]+', 'N', f)[:70] for f in FAIL).most_common(15): print(v, k)
