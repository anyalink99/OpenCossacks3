"""Second template round: more shapes, several source variants each; prove.py keeps whichever proves."""
import json, re, sys
from pathlib import Path
HERE = Path(__file__).parent
C = json.loads((HERE / 'cands.json').read_bytes())
DONE = {x['key'] for x in json.loads((HERE / 'gen.json').read_bytes())}
import glob
for f in ([] if sys.argv[2:] == ['all'] else glob.glob(str(HERE / 'proved-*.json'))):
    DONE |= {x['key'] for x in json.loads(open(f).read())['results'] if x['ok']}
H = r'(0x[0-9a-f]+|\d+)'
ROUND = int(sys.argv[1])  # variant index


def n(x):
    return int(x, 16) if x.startswith('0x') else int(x)


def h(v):
    return f'{v:08X}'


class U:
    """One unit: plain types/records, optional class view, stubs and the body."""
    def __init__(self, key):
        self.key, self.types, self.decl, self.impl, self.binds = key, {}, [], [], {}

    def rec(self, off, typ='Pointer'):
        name = f'R{typ[0]}{off:X}'
        self.types[name] = (f'{name} = packed record Pad: array[0..{off - 1}] of Byte; F: {typ}; end; P{name} = ^{name};' if off
                            else f'{name} = packed record F: {typ}; end; P{name} = ^{name};')
        return name

    def at(self, expr, off, typ='Pointer'):
        return f'P{self.rec(off, typ)}({expr})^.F'

    def stub(self, head):
        self.decl.append(head)
        self.impl += [head, body_for(head)]


def body_for(head):
    if head.rstrip().endswith('stdcall;'):
        head = head.rstrip()[:-8]
    h2 = head.rstrip().rstrip(';')
    if h2.startswith('procedure') or h2.startswith('constructor'):
        return 'begin end;'
    rt = h2.rsplit(':', 1)[1].strip()
    return {'Integer': 'begin Result := 0; end;', 'Boolean': 'begin Result := False; end;',
            'Single': 'begin Result := 0; end;', 'AnsiString': "begin Result := ''; end;"}.get(rt, 'begin Result := nil; end;')


def class_decl(cls, fields, members, parent='TObject'):
    parts, pos, k = [], 4, 0
    for off in sorted(fields):
        name, typ = fields[off]
        assert off >= pos, (off, pos)
        if off > pos:
            parts.append(f'Pad{k}: array[0..{off - pos - 1}] of Byte;'); k += 1
        parts.append(f'{name}: {typ};')
        pos = off + (1 if typ in ('Boolean', 'Byte') else 4)
    return f'{cls} = class({parent}) ' + ' '.join(parts) + ' ' + ' '.join(members) + ' end;'


def unit_text(u, classes, extra_types=()):
    """classes: list of (name, fields, member heads) ; member bodies come from body_for unless given in u.impl."""
    lines = [f'unit GB{u.key};', 'interface', 'type']
    fwd = [f'{c[0]} = class;' for c in classes]
    lines += fwd + [class_decl(*c) for c in classes] + list(extra_types) + sorted(u.types.values())
    if lines[-1] == 'type':
        lines.pop()
    lines += u.decl + ['implementation'] + u.impl + ['end.', '']
    return '\n'.join(lines)


RT = ['TObject', 'Integer', 'Pointer', 'Boolean']


def gen(c):
    s = ' ; '.join(a.strip() for a in c['asm'])
    k = h(c['va'])
    u = U(k)
    cls = 'TV' + k
    w = 'TW' + k

    def meth(heads, body_head, body, fields=None, wfields=None, wheads=(), sym=None):
        members = [x for x in heads] + [body_head]
        classes = [(cls, fields or {}, members)]
        if wheads or wfields:
            classes.append((w, wfields or {}, list(wheads)))
        for x in heads:
            u.impl += [re.sub(r'^(function|procedure) ', rf'\1 {cls}.', x), body_for(x)]
        for x in wheads:
            u.impl += [re.sub(r'^(function|procedure) ', rf'\1 {w}.', x), body_for(x)]
        u.impl += [re.sub(r'^(function|procedure) ', rf'\1 {cls}.', body_head), body]
        return dict(text=unit_text(u, classes), symbol=f'GB{k}.{cls}.sub_{k}', keep=f'@{cls}.sub_{k}')

    def plain(body_head, body, extra_types=()):
        u.decl.insert(0, body_head)
        u.impl += [body_head, body]
        return dict(text=unit_text(u, [], extra_types), symbol=f'GB{k}.sub_{k}', keep=f'@sub_{k}')

    # S1: Result := Static(B)
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov edx, esi ; mov eax, ebx ; call {H} ; pop esi ; pop ebx ; ret', s)
    if m:
        t = n(m[1])
        if ROUND < 4:
            r = RT[ROUND]
            return meth([f'function dep_{h(t)}(B: Pointer): {r};'], f'function sub_{k}(B: Pointer): {r};', f'begin Result := dep_{h(t)}(B); end;')
        if ROUND == 4:
            return meth([f'function dep_{h(t)}(B: Pointer): Pointer;'], f'function sub_{k}(B: Pointer): TObject;', f'begin Result := TObject(dep_{h(t)}(B)); end;')
        return None
    # S2: Result := FField.Static(B)
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov edx, esi ; mov eax, dword ptr \[ebx(?: \+ {H})?\] ; call {H} ; pop esi ; pop ebx ; ret', s)
    if m:
        off, t = (n(m[1]) if m[1] else 0), n(m[2])
        if off < 4 or ROUND > 4:
            return None
        r = RT[ROUND] if ROUND < 4 else 'Pointer'
        body = f'begin Result := FX.dep_{h(t)}(B); end;' if ROUND < 4 else f'begin Result := TObject(FX.dep_{h(t)}(B)); end;'
        rr = 'TObject' if ROUND == 4 else r
        return meth([], f'function sub_{k}(B: Pointer): {rr};', body, fields={off: ('FX', w)}, wheads=[f'function dep_{h(t)}(B: Pointer): {r};'])
    # S3: Static1; Static2;
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; mov eax, ebx ; call {H} ; mov eax, ebx ; call {H} ; pop ebx ; ret', s)
    if m and ROUND == 0:
        a, b = n(m[1]), n(m[2])
        heads = [f'procedure dep_{h(a)};'] + ([f'procedure dep_{h(b)};'] if b != a else [])
        return meth(heads, f'procedure sub_{k};', f'begin dep_{h(a)}; dep_{h(b)}; end;')
    # S4: if A <> nil then C(A.F8)
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; mov eax, ebx ; call {H} ; test eax, eax ; je {H} ; mov eax, ebx ; call {H} ; mov eax, dword ptr \[eax \+ {H}\] ; call {H} ; pop ebx ; ret', s)
    if m and n(m[1]) == n(m[3]):
        a, off, t = n(m[1]), n(m[4]), n(m[5])
        if ROUND == 0:
            return meth([f'function dep_{h(a)}: {w};'], f'procedure sub_{k};', f'begin if dep_{h(a)} <> nil then dep_{h(a)}.FX.dep_{h(t)}; end;',
                        wfields={off: ('FX', w)}, wheads=[f'procedure dep_{h(t)};'])
        if ROUND == 1:
            u.stub(f'procedure dep_{h(t)}(P: Pointer);')
            return meth([f'function dep_{h(a)}: {w};'], f'procedure sub_{k};', f'begin if dep_{h(a)} <> nil then dep_{h(t)}(dep_{h(a)}.FX); end;',
                        wfields={off: ('FX', 'Pointer')})
        return None
    # S5: Single (stack) setter through two fields
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; mov eax, dword ptr \[eax \+ {H}\] ; mov eax, dword ptr \[eax \+ {H}\] ; mov edx, dword ptr \[ebp \+ 8\] ; mov dword ptr \[eax(?: \+ {H})?\], edx ; pop ebp ; ret 4', s)
    if m and ROUND == 0:
        a, b, cc = n(m[1]), n(m[2]), (n(m[3]) if m[3] else 0)
        return plain(f'procedure sub_{k}(A: Pointer; V: Single);', f'begin {u.at(u.at(u.at("A", a), b), cc, "Single")} := V; end;')
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; mov eax, dword ptr \[eax \+ {H}\] ; mov edx, dword ptr \[ebp \+ 8\] ; mov dword ptr \[eax(?: \+ {H})?\], edx ; pop ebp ; ret 4', s)
    if m and ROUND == 0:
        a, cc = n(m[1]), (n(m[2]) if m[2] else 0)
        return plain(f'procedure sub_{k}(A: Pointer; V: Single);', f'begin {u.at(u.at("A", a), cc, "Single")} := V; end;')
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; mov edx, dword ptr \[ebp \+ 8\] ; mov dword ptr \[eax(?: \+ {H})?\], edx ; pop ebp ; ret 4', s)
    if m and ROUND == 0:
        cc = n(m[1]) if m[1] else 0
        return plain(f'procedure sub_{k}(A: Pointer; V: Single);', f'begin {u.at("A", cc, "Single")} := V; end;')
    # S6: bounded item of an inner list (items at +8, count at +N)
    m = re.fullmatch(rf'test edx, edx ; jl {H} ; mov ecx, dword ptr \[eax \+ {H}\] ; cmp edx, dword ptr \[ecx \+ {H}\] ; jge {H} ; mov eax, dword ptr \[eax \+ {H}\] ; mov eax, dword ptr \[eax \+ {H}\] ; mov eax, dword ptr \[eax \+ edx\*4\] ; ret ; xor eax, eax ; ret', s)
    if m and n(m[2]) == n(m[5]):
        a, cnt, lst = n(m[2]), n(m[3]), n(m[6])
        T = ['TPA = array[0..$FFFFFF] of Pointer;', 'PTPA = ^TPA;']
        if ROUND == 0:
            return plain(f'function sub_{k}(A: Pointer; I: Integer): Pointer;',
                         f'begin if (I >= 0) and (I < {u.at(u.at("A", a), cnt, "Integer")}) then Result := PTPA({u.at(u.at("A", a), lst)})^[I] else Result := nil; end;', T)
        if ROUND == 1:
            return plain(f'function sub_{k}(A: Pointer; I: Integer): Pointer;',
                         f'begin if (I < 0) or (I >= {u.at(u.at("A", a), cnt, "Integer")}) then Result := nil else Result := PTPA({u.at(u.at("A", a), lst)})^[I]; end;', T)
        return None
    # S7: bounded call on an inner list
    m = re.fullmatch(rf'test edx, edx ; jl {H} ; mov ecx, dword ptr \[eax \+ {H}\] ; cmp edx, dword ptr \[ecx \+ {H}\] ; jge {H} ; mov eax, dword ptr \[eax \+ {H}\] ; call {H} ; ret', s)
    if m and n(m[2]) == n(m[5]) and ROUND == 0:
        a, cnt, t = n(m[2]), n(m[3]), n(m[6])
        u.stub(f'procedure dep_{h(t)}(A: Pointer; I: Integer);')
        return plain(f'procedure sub_{k}(A: Pointer; I: Integer);',
                     f'begin if (I >= 0) and (I < {u.at(u.at("A", a), cnt, "Integer")}) then dep_{h(t)}({u.at("A", a)}, I); end;')
    # S8: P := A.Fa; if P <> nil then Result := P.Fb else nil
    m = re.fullmatch(rf'mov edx, dword ptr \[eax \+ {H}\] ; test edx, edx ; je {H} ; mov eax, dword ptr \[edx(?: \+ {H})?\] ; ret ; xor eax, eax ; ret', s)
    if m:
        a, b = n(m[1]), (n(m[3]) if m[3] else 0)
        if ROUND == 0:
            return plain(f'function sub_{k}(A: Pointer): Pointer;', f'var P: Pointer;\nbegin P := {u.at("A", a)}; if P <> nil then Result := {u.at("P", b)} else Result := nil; end;')
        if ROUND in (1, 2) and b >= 4:
            typ = 'Pointer' if ROUND == 1 else 'Integer'
            z = 'nil' if ROUND == 1 else '0'
            return meth([], f'function sub_{k}: {typ};', f'begin if FX <> nil then Result := FX.FY else Result := {z}; end;',
                        fields={a: ('FX', w)}, wfields={b: ('FY', typ)})
        return None
    # S9: if A.Fa <> nil then T(A.Fa)  (ecx temp)
    m = re.fullmatch(rf'mov ecx, dword ptr \[eax \+ {H}\] ; test ecx, ecx ; je {H} ; mov eax, ecx ; call {H} ; ret', s)
    if m and ROUND in (2, 3) and n(m[1]) >= 4:
        a, t = n(m[1]), n(m[3])
        arg = 'B: Pointer' if ROUND == 2 else 'B: Integer'
        return meth([], f'procedure sub_{k}({arg});', f'begin if FX <> nil then FX.dep_{h(t)}(B); end;',
                    fields={a: ('FX', w)}, wheads=[f'procedure dep_{h(t)}({arg});'])
    if m and ROUND < 2:
        a, t = n(m[1]), n(m[3])
        u.stub(f'procedure dep_{h(t)}(A, B: Pointer);' if ROUND == 0 else f'procedure dep_{h(t)}(A: Pointer; B: Integer);')
        return plain(f'procedure sub_{k}(A, B: Pointer);' if ROUND == 0 else f'procedure sub_{k}(A: Pointer; B: Integer);',
                     f'var P: Pointer;\nbegin P := {u.at("A", a)}; if P <> nil then dep_{h(t)}(P, B); end;')
    # S10: Result := Static and FFlag
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; mov eax, ebx ; call {H} ; test al, al ; je {H} ; cmp byte ptr \[ebx \+ {H}\], 0 ; jne {H} ; xor eax, eax ; pop ebx ; ret ; mov al, 1 ; pop ebx ; ret', s)
    if m and ROUND == 0:
        t, off = n(m[1]), n(m[3])
        return meth([f'function dep_{h(t)}: Boolean;'], f'function sub_{k}: Boolean;', f'begin Result := dep_{h(t)} and FB; end;', fields={off: ('FB', 'Boolean')})
    # S11: T(A, B, nil)
    m = re.fullmatch(rf'xor ecx, ecx ; call {H} ; ret', s)
    if m and ROUND < 2:
        t = n(m[1])
        typ = 'Pointer' if ROUND == 0 else 'Integer'
        z = 'nil' if ROUND == 0 else '0'
        u.stub(f'procedure dep_{h(t)}(A, B: Pointer; C: {typ});')
        return plain(f'procedure sub_{k}(A, B: Pointer);', f'begin dep_{h(t)}(A, B, {z}); end;')
    # S12: function of three stack params returning 0
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; xor eax, eax ; pop ebp ; ret 0xc', s)
    if m and ROUND < 2:
        if ROUND == 0:
            return plain(f'function sub_{k}(A, B, C: Integer): Integer; stdcall;', 'begin Result := 0; end;')
        return plain(f'function sub_{k}(A, B, C, D, E, F: Integer): Integer;', 'begin Result := 0; end;')
    # S13: B(A(x))
    m = re.fullmatch(rf'call {H} ; call {H} ; ret', s)
    if m and ROUND < 2:
        a, b = n(m[1]), n(m[2])
        if ROUND == 0:
            u.stub(f'function dep_{h(a)}: Pointer;')
            if b != a:
                u.stub(f'procedure dep_{h(b)}(P: Pointer);')
            return plain(f'procedure sub_{k};', f'begin dep_{h(b)}(dep_{h(a)}); end;')
        u.stub(f'function dep_{h(a)}(P: Pointer): Pointer;')
        if b != a:
            u.stub(f'procedure dep_{h(b)}(P: Pointer);')
        return plain(f'procedure sub_{k}(P: Pointer);', f'begin dep_{h(b)}(dep_{h(a)}(P)); end;')
    # S14: A.Fa^.S := V  (string field)
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov eax, dword ptr \[ebx \+ {H}\] ; add eax, {H} ; mov edx, esi ; call 0x405454 ; pop esi ; pop ebx ; ret', s)
    if m and ROUND == 0:
        a, b = n(m[1]), n(m[2])
        return plain(f'procedure sub_{k}(A: Pointer; const S: AnsiString);', f'begin {u.at(u.at("A", a), b, "AnsiString")} := S; end;')
    # S15: I := Find(S); if I >= 0 then Select(I)
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; mov eax, ebx ; call {H} ; test eax, eax ; jl {H} ; mov edx, eax ; mov eax, ebx ; call {H} ; pop ebx ; ret', s)
    if m and ROUND < 2:
        a, b = n(m[1]), n(m[3])
        arg = 'const S: AnsiString' if ROUND == 0 else 'P: Pointer'
        v = 'S' if ROUND == 0 else 'P'
        return meth([f'function dep_{h(a)}({arg}): Integer;', f'procedure dep_{h(b)}(I: Integer);'], f'procedure sub_{k}({arg});',
                    f'var I: Integer;\nbegin I := dep_{h(a)}({v}); if I >= 0 then dep_{h(b)}(I); end;')
    # S16: FA.T(B); FB.T(B)
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov edx, esi ; mov eax, dword ptr \[ebx \+ {H}\] ; call {H} ; mov edx, esi ; mov eax, dword ptr \[ebx \+ {H}\] ; call {H} ; pop esi ; pop ebx ; ret', s)
    if m and n(m[2]) == n(m[4]) and ROUND < 2:
        a, t, b = n(m[1]), n(m[2]), n(m[3])
        arg = 'B: Pointer' if ROUND == 0 else 'B: Integer'
        return meth([], f'procedure sub_{k}({arg});', f'begin FA.dep_{h(t)}(B); FB.dep_{h(t)}(B); end;',
                    fields={a: ('FA', w), b: ('FB', w)}, wheads=[f'procedure dep_{h(t)}({arg});'])
    # S17: if not Same(S, F) then begin F := S; G := -1 end
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov edx, dword ptr \[ebx \+ {H}\] ; mov eax, esi ; call {H} ; test al, al ; jne {H} ; lea eax, \[ebx \+ {H}\] ; mov edx, esi ; call 0x405454 ; mov dword ptr \[ebx \+ {H}\], 0xffffffff ; pop esi ; pop ebx ; ret', s)
    if m and n(m[1]) == n(m[4]) and ROUND == 0:
        f, t, g = n(m[1]), n(m[2]), n(m[5])
        u.stub(f'function dep_{h(t)}(const A, B: AnsiString): Boolean;')
        return meth([], f'procedure sub_{k}(const S: AnsiString);', f'begin if not dep_{h(t)}(S, FS) then begin FS := S; FG := -1; end; end;',
                    fields={f: ('FS', 'AnsiString'), g: ('FG', 'Integer')})
    return gen3(c, s, k, u, cls, w, meth, plain)


def gen3(c, s, k, u, cls, w, meth, plain):
    R = ROUND
    # A: string getter through a nil-checked field
    m = re.fullmatch(rf'push ebx ; push esi ; push edi ; mov esi, edx ; mov ebx, eax ; mov edi, dword ptr \[ebx \+ {H}\] ; test edi, edi ; je {H} ; mov eax, esi ; mov edx, dword ptr \[edi(?: \+ {H})?\] ; call 0x405454 ; jmp {H} ; mov eax, esi ; call 0x405400 ; pop edi ; pop esi ; pop ebx ; ret', s)
    if m and R == 0 and m[3] and n(m[3]) >= 4:
        a, b = n(m[1]), n(m[3])
        return meth([], f'function sub_{k}: AnsiString;', "begin if FX <> nil then Result := FX.FS else Result := ''; end;",
                    fields={a: ('FX', w)}, wfields={b: ('FS', 'AnsiString')})
    # B/C/D: global getter nil-check, then forward a parameter
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; call {H} ; test eax, eax ; je {H} ; push dword ptr \[ebp \+ 8\] ; call {H} ; call {H} ; pop ebp ; ret 4', s)
    if m and n(m[1]) == n(m[3]) and R == 0:
        a, t = n(m[1]), n(m[4])
        u.stub(f'function dep_{h(a)}: {w};')
        return dict(**meth([], f'procedure sub_{k}(V: Single);', f'begin if dep_{h(a)} <> nil then dep_{h(a)}.dep_{h(t)}(V); end;',
                           wheads=[f'procedure dep_{h(t)}(V: Single);']))
    m = re.fullmatch(rf'push ebx ; mov ebx, edx ; call {H} ; test eax, eax ; je {H} ; call {H} ; mov edx, ebx ; call {H} ; pop ebx ; ret', s)
    if m and n(m[1]) == n(m[3]) and R < 2:
        a, t = n(m[1]), n(m[4])
        typ = ['Integer', 'Pointer'][R]
        u.stub(f'function dep_{h(a)}: {w};')
        return meth([], f'procedure sub_{k}(V: {typ});', f'begin if dep_{h(a)} <> nil then dep_{h(a)}.dep_{h(t)}(V); end;',
                    wheads=[f'procedure dep_{h(t)}(V: {typ});'])
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; call {H} ; test eax, eax ; je {H} ; call {H} ; mov edx, dword ptr \[ebp \+ 8\] ; mov dword ptr \[eax \+ {H}\], edx ; pop ebp ; ret 4', s)
    if m and n(m[1]) == n(m[3]) and R == 0:
        a, f = n(m[1]), n(m[4])
        u.stub(f'function dep_{h(a)}: {w};')
        return meth([], f'procedure sub_{k}(V: Single);', f'begin if dep_{h(a)} <> nil then dep_{h(a)}.FV := V; end;', wfields={f: ('FV', 'Single')})
    # H: if FL.IndexOf(P) = -1 then FL.Add(P)
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov edx, esi ; mov eax, dword ptr \[ebx \+ {H}\] ; call 0x89df38 ; inc eax ; jne {H} ; mov edx, esi ; mov eax, dword ptr \[ebx \+ {H}\] ; call {H} ; pop esi ; pop ebx ; ret', s)
    if m and n(m[1]) == n(m[3]) and R < 2:
        a, t = n(m[1]), n(m[4])
        call = f'FL.dep_{h(t)}(P);'
        return meth([], f'procedure sub_{k}(P: Pointer);', f'begin if FL.dep_0089DF38(P) = -1 then {call} end;' if R == 0 else
                    f'begin if FL.dep_0089DF38(P) < 0 then {call} end;',
                    fields={a: ('FL', w)}, wheads=['function dep_0089DF38(P: Pointer): Integer;', f'function dep_{h(t)}(P: Pointer): Integer;'])
    # I: Result := FL.IndexOf(P) >= 0
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov edx, esi ; mov eax, dword ptr \[ebx \+ {H}\] ; call 0x89df38 ; test eax, eax ; jl {H} ; mov al, 1 ; pop esi ; pop ebx ; ret ; xor eax, eax ; pop esi ; pop ebx ; ret', s)
    if m and R < 2:
        a = n(m[1])
        body = 'begin Result := FL.dep_0089DF38(P) >= 0; end;' if R == 0 else 'begin if FL.dep_0089DF38(P) >= 0 then Result := True else Result := False; end;'
        return meth([], f'function sub_{k}(P: Pointer): Boolean;', body, fields={a: ('FL', w)}, wheads=['function dep_0089DF38(P: Pointer): Integer;'])
    # J: Static(FL.IndexOf(P))
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov edx, esi ; mov eax, dword ptr \[ebx \+ {H}\] ; call 0x89df38 ; mov edx, eax ; mov eax, ebx ; call {H} ; pop esi ; pop ebx ; ret', s)
    if m and R < 2:
        a, t = n(m[1]), n(m[2])
        rt = ['', ': Pointer'][R]
        kind = 'procedure' if R == 0 else 'function'
        return meth([f'{kind} dep_{h(t)}(I: Integer){rt};'], f'{kind} sub_{k}(P: Pointer){rt};',
                    f'begin dep_{h(t)}(FL.dep_0089DF38(P)); end;' if R == 0 else f'begin Result := dep_{h(t)}(FL.dep_0089DF38(P)); end;',
                    fields={a: ('FL', w)}, wheads=['function dep_0089DF38(P: Pointer): Integer;'])
    # K: string through three fields
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov eax, esi ; mov edx, dword ptr \[ebx \+ {H}\] ; mov edx, dword ptr \[edx \+ {H}\] ; mov edx, dword ptr \[edx \+ {H}\] ; call 0x405454 ; pop esi ; pop ebx ; ret', s)
    if m and R == 0:
        a, b, cc = n(m[1]), n(m[2]), n(m[3])
        return plain(f'function sub_{k}(A: Pointer): AnsiString;', f'begin Result := {u.at(u.at(u.at("A", a), b), cc, "AnsiString")}; end;')
    # L: S8 with else-constant
    m = re.fullmatch(rf'mov edx, dword ptr \[eax \+ {H}\] ; test edx, edx ; je {H} ; mov eax, dword ptr \[edx \+ {H}\] ; ret ; mov eax, {H} ; ret', s)
    if m and R == 0 and n(m[3]) >= 4:
        a, b, z = n(m[1]), n(m[3]), n(m[4])
        return meth([], f'function sub_{k}: Integer;', f'begin if FX <> nil then Result := FX.FY else Result := {z}; end;',
                    fields={a: ('FX', w)}, wfields={b: ('FY', 'Integer')})
    # M: B(A)
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; mov eax, ebx ; call {H} ; mov edx, eax ; mov eax, ebx ; call {H} ; pop ebx ; ret', s)
    if m and R < 2 and n(m[1]) != n(m[2]):
        a, b = n(m[1]), n(m[2])
        typ = ['Integer', 'Pointer'][R]
        return meth([f'function dep_{h(a)}: {typ};', f'procedure dep_{h(b)}(V: {typ});'], f'procedure sub_{k};', f'begin dep_{h(b)}(dep_{h(a)}); end;')
    # N: two Single fields from stack
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; mov edx, dword ptr \[ebp \+ 0xc\] ; mov dword ptr \[eax \+ {H}\], edx ; mov edx, dword ptr \[ebp \+ 8\] ; mov dword ptr \[eax \+ {H}\], edx ; pop ebp ; ret 8', s)
    if m and R == 1 and min(n(m[1]), n(m[2])) >= 4:
        a, b = n(m[1]), n(m[2])
        return meth([], f'procedure sub_{k}(X, Y: Single);', 'begin FA := X; FB := Y; end;', fields={a: ('FA', 'Single'), b: ('FB', 'Single')})
    if m and R == 0:
        a, b = n(m[1]), n(m[2])
        return plain(f'procedure sub_{k}(A: Pointer; X, Y: Single);', f'begin {u.at("A", a, "Single")} := X; {u.at("A", b, "Single")} := Y; end;')
    # O: FX.Static; FX.FOwner := Self
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; mov eax, dword ptr \[ebx \+ {H}\] ; call {H} ; mov eax, dword ptr \[ebx \+ {H}\] ; mov dword ptr \[eax \+ {H}\], ebx ; pop ebx ; ret', s)
    if m and n(m[1]) == n(m[3]) and R == 0 and n(m[4]) >= 4:
        a, t, f = n(m[1]), n(m[2]), n(m[4])
        return meth([], f'procedure sub_{k};', f'begin FX.dep_{h(t)}; FX.FO := Self; end;', fields={a: ('FX', w)},
                    wfields={f: ('FO', 'TObject')}, wheads=[f'procedure dep_{h(t)};'])
    # P: FX.A; FX.F := nil; FX.B
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; mov eax, dword ptr \[ebx \+ {H}\] ; call {H} ; mov eax, dword ptr \[ebx \+ {H}\] ; xor edx, edx ; mov dword ptr \[eax \+ {H}\], edx ; call {H} ; pop ebx ; ret', s)
    if m and n(m[1]) == n(m[3]) and R == 0 and n(m[4]) >= 4:
        a, t1, f, t2 = n(m[1]), n(m[2]), n(m[4]), n(m[5])
        return meth([], f'procedure sub_{k};', f'begin FX.dep_{h(t1)}; FX.FO := nil; FX.dep_{h(t2)}; end;', fields={a: ('FX', w)},
                    wfields={f: ('FO', 'Pointer')}, wheads=[f'procedure dep_{h(t1)};', f'procedure dep_{h(t2)};'])
    # Q: FB := V; A; B
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; mov byte ptr \[ebx \+ {H}\], dl ; mov eax, ebx ; call {H} ; mov eax, ebx ; call {H} ; pop ebx ; ret', s)
    if m and R == 0 and n(m[2]) != n(m[3]):
        f, a, b = n(m[1]), n(m[2]), n(m[3])
        return meth([f'procedure dep_{h(a)};', f'procedure dep_{h(b)};'], f'procedure sub_{k}(V: Byte);', f'begin FB := V; dep_{h(a)}; dep_{h(b)}; end;',
                    fields={f: ('FB', 'Byte')})
    # R: Result := A(X); B(Result)
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; mov eax, ebx ; call {H} ; mov ebx, eax ; mov eax, ebx ; call {H} ; mov eax, ebx ; pop ebx ; ret', s)
    if m and R in (1, 2):
        a, b = n(m[1]), n(m[2])
        if R == 1:
            return meth([f'function dep_{h(a)}: {cls};', f'procedure dep_{h(b)};'], f'function sub_{k}: {cls};', f'begin Result := dep_{h(a)}; Result.dep_{h(b)}; end;')
        return meth([f'function dep_{h(a)}: Pointer;', f'procedure dep_{h(b)};'], f'function sub_{k}: {cls};', f'begin Result := {cls}(dep_{h(a)}); Result.dep_{h(b)}; end;')
    if m and R == 0:
        a, b = n(m[1]), n(m[2])
        u.stub(f'function dep_{h(a)}(P: Pointer): Pointer;')
        u.stub(f'procedure dep_{h(b)}(P: Pointer);')
        return plain(f'function sub_{k}(P: Pointer): Pointer;', f'begin Result := dep_{h(a)}(P); dep_{h(b)}(Result); end;')
    # S: Static(P).Free
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov edx, esi ; mov eax, ebx ; call {H} ; call 0x404574 ; pop esi ; pop ebx ; ret', s)
    if m and R == 0:
        a = n(m[1])
        return meth([f'function dep_{h(a)}(P: Pointer): TObject;'], f'procedure sub_{k}(P: Pointer);', f'begin dep_{h(a)}(P).Free; end;')
    # T: stdcall forwarder (A; B, C bytes)
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; mov cl, byte ptr \[ebp \+ 0x10\] ; mov dl, byte ptr \[ebp \+ 0xc\] ; mov eax, dword ptr \[ebp \+ 8\] ; call {H} ; pop ebp ; ret 0xc', s)
    if m and R < 2:
        t = n(m[1])
        rt = ['', ': Integer'][R]
        kind = ['procedure', 'function'][R]
        u.stub(f'{kind} dep_{h(t)}(A: Pointer; B, C: Byte){rt};')
        return plain(f'{kind} sub_{k}(A: Pointer; B, C: Byte){rt}; stdcall;',
                     f'begin dep_{h(t)}(A, B, C); end;' if R == 0 else f'begin Result := dep_{h(t)}(A, B, C); end;')
    # U: stdcall: B(A, V)
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; call {H} ; mov edx, dword ptr \[ebp \+ 8\] ; call {H} ; pop ebp ; ret 4', s)
    if m and R == 0:
        a, b = n(m[1]), n(m[2])
        u.stub(f'function dep_{h(a)}: Pointer;')
        u.stub(f'procedure dep_{h(b)}(P, V: Pointer);')
        return plain(f'procedure sub_{k}(V: Pointer); stdcall;', f'begin dep_{h(b)}(dep_{h(a)}, V); end;')
    # V: stdcall: B(A(V)); Result := True
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; mov eax, dword ptr \[ebp \+ 8\] ; push eax ; call {H} ; push eax ; call {H} ; mov al, 1 ; pop ebp ; ret 4', s)
    if m and R == 0:
        a, b = n(m[1]), n(m[2])
        u.stub(f'function dep_{h(a)}(P: Pointer): Pointer; stdcall;')
        u.stub(f'procedure dep_{h(b)}(P: Pointer); stdcall;')
        return plain(f'function sub_{k}(V: Pointer): Boolean; stdcall;', f'begin dep_{h(b)}(dep_{h(a)}(V)); Result := True; end;')
    # W/X: stdcall nil-checked call
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; mov eax, dword ptr \[ebp \+ 8\] ; test eax, eax ; je {H} ; call {H} ; jmp {H} ; xor eax, eax ; pop ebp ; ret 4', s)
    if m and R < 2:
        t = n(m[2])
        typ = ['Integer', 'Pointer'][R]
        z = ['0', 'nil'][R]
        u.stub(f'function dep_{h(t)}(P: Pointer): {typ};')
        return plain(f'function sub_{k}(V: Pointer): {typ}; stdcall;', f'begin if V <> nil then Result := dep_{h(t)}(V) else Result := {z}; end;')
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; push ebx ; mov ebx, dword ptr \[ebp \+ 8\] ; test ebx, ebx ; je {H} ; mov eax, ebx ; call {H} ; and eax, {H} ; jmp {H} ; xor eax, eax ; pop ebx ; pop ebp ; ret 4', s)
    if m and R == 0:
        t, msk = n(m[2]), n(m[3])
        u.stub(f'function dep_{h(t)}(P: Pointer): Integer;')
        return plain(f'function sub_{k}(V: Pointer): Integer; stdcall;', f'begin if V <> nil then Result := dep_{h(t)}(V) and {msk} else Result := 0; end;')
    # Y: stdcall chain
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; push dword ptr \[ebp \+ 8\] ; call {H} ; mov eax, dword ptr \[eax \+ {H}\] ; call {H} ; mov eax, dword ptr \[eax \+ {H}\] ; call {H} ; pop ebp ; ret 4', s)
    if m and R == 1:
        a, f1, b, f2, cc = n(m[1]), n(m[2]), n(m[3]), n(m[4]), n(m[5])
        u.stub(f'function dep_{h(a)}(V: Single): Pointer;')
        u.stub(f'function dep_{h(b)}(P: Pointer): Pointer;')
        u.stub(f'procedure dep_{h(cc)}(P: Pointer);')
        inner = u.at('dep_%s(V)' % h(a), f1)
        outer = u.at('dep_%s(%s)' % (h(b), inner), f2)
        return plain(f'procedure sub_{k}(V: Single);', f'begin dep_{h(cc)}({outer}); end;')
    if m and R == 0:
        a, f1, b, f2, cc = n(m[1]), n(m[2]), n(m[3]), n(m[4]), n(m[5])
        u.stub(f'function dep_{h(a)}(P: Pointer): Pointer; stdcall;')
        u.stub(f'function dep_{h(b)}(P: Pointer): Pointer;')
        u.stub(f'procedure dep_{h(cc)}(P: Pointer);')
        inner = u.at('dep_%s(V)' % h(a), f1)
        outer = u.at('dep_%s(%s)' % (h(b), inner), f2)
        return plain(f'procedure sub_{k}(V: Pointer); stdcall;', f'begin dep_{h(cc)}({outer}); end;')
    # AA: event forwarder to a nil-checked field
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; push ebx ; push esi ; mov esi, dword ptr \[eax \+ {H}\] ; test esi, esi ; je {H} ; mov bl, byte ptr \[ebp \+ 8\] ; push ebx ; mov eax, esi ; call {H} ; pop esi ; pop ebx ; pop ebp ; ret 4', s)
    if m and R == 0:
        a, t = n(m[1]), n(m[3])
        heads = f'(Sender: TObject; var Key: Word; Shift: Byte);'
        return meth([], f'procedure sub_{k}{heads}', 'begin if FX <> nil then FX.dep_' + h(t) + '(Sender, Key, Shift); end;',
                    fields={a: ('FX', w)}, wheads=[f'procedure dep_{h(t)}{heads}'])
    # AB/AC: flag-selected field
    m = re.fullmatch(rf'cmp byte ptr \[eax \+ {H}\], 0 ; je {H} ; mov eax, dword ptr \[eax \+ {H}\] ; cmp dword ptr \[eax \+ {H}\], 0 ; setne al ; ret ; cmp dword ptr \[eax \+ {H}\], 0 ; setne al ; ret', s)
    if m and R == 1:
        fb, fx, fy, fz = n(m[1]), n(m[3]), n(m[4]), n(m[5])
        return meth([], f'function sub_{k}: Boolean;', 'begin if FB then Result := FX.FY <> nil else Result := FZ <> nil; end;',
                    fields={fb: ('FB', 'Boolean'), fx: ('FX', w), fz: ('FZ', 'Pointer')}, wfields={fy: ('FY', 'Pointer')})
    if m and R == 0:
        fb, fx, fy, fz = n(m[1]), n(m[3]), n(m[4]), n(m[5])
        return plain(f'function sub_{k}(A: Pointer): Boolean;',
                     f'begin if {u.at("A", fb, "Boolean")} then Result := {u.at(u.at("A", fx), fy)} <> nil else Result := {u.at("A", fz)} <> nil; end;')
    m = re.fullmatch(rf'cmp byte ptr \[eax \+ {H}\], 0 ; je {H} ; mov eax, dword ptr \[eax \+ {H}\] ; xor edx, edx ; mov dword ptr \[eax \+ {H}\], edx ; ret ; xor edx, edx ; mov dword ptr \[eax \+ {H}\], edx ; ret', s)
    if m and R == 1:
        fb, fx, fy, fz = n(m[1]), n(m[3]), n(m[4]), n(m[5])
        return meth([], f'procedure sub_{k};', 'begin if FB then FX.FY := nil else FZ := nil; end;',
                    fields={fb: ('FB', 'Boolean'), fx: ('FX', w), fz: ('FZ', 'Pointer')}, wfields={fy: ('FY', 'Pointer')})
    if m and R == 0:
        fb, fx, fy, fz = n(m[1]), n(m[3]), n(m[4]), n(m[5])
        return plain(f'procedure sub_{k}(A: Pointer);',
                     f'begin if {u.at("A", fb, "Boolean")} then {u.at(u.at("A", fx), fy)} := nil else {u.at("A", fz)} := nil; end;')
    # AD: P := A.a.b.c; P.F := A; T(P)
    m = re.fullmatch(rf'mov edx, dword ptr \[eax \+ {H}\] ; mov edx, dword ptr \[edx \+ {H}\] ; mov edx, dword ptr \[edx \+ {H}\] ; mov dword ptr \[edx \+ {H}\], eax ; mov eax, edx ; call {H} ; ret', s)
    if m and R == 0:
        a, b, cc, f, t = (n(m[i]) for i in range(1, 6))
        u.stub(f'procedure dep_{h(t)}(P: Pointer);')
        return plain(f'procedure sub_{k}(A: Pointer);', f'var P: Pointer;\nbegin P := {u.at(u.at(u.at("A", a), b), cc)}; {u.at("P", f)} := A; dep_{h(t)}(P); end;')
    # AF: bounded FL.X(I) with a static count
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; test esi, esi ; jl {H} ; mov eax, ebx ; call {H} ; cmp esi, eax ; jge {H} ; mov edx, esi ; mov eax, dword ptr \[ebx \+ {H}\] ; call {H} ; pop esi ; pop ebx ; ret', s)
    if m and R == 0:
        cnt, a, t = n(m[2]), n(m[4]), n(m[5])
        return meth([f'function dep_{h(cnt)}: Integer;'], f'procedure sub_{k}(I: Integer);',
                    f'begin if (I >= 0) and (I < dep_{h(cnt)}) then FL.dep_{h(t)}(I); end;', fields={a: ('FL', w)}, wheads=[f'procedure dep_{h(t)}(I: Integer);'])
    return None


out = []
for c in C:
    key = h(c['va'])
    if key in DONE:
        continue
    r = gen(c)
    if r:
        out.append(dict(va=c['va'], key=key, size=c['size'], name=c['name'], unit='GB' + key, **r))
print(len(out), sum(o['size'] for o in out))
(HERE / f'r{ROUND}.json').write_text(json.dumps(out, indent=0))
