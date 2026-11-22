"""Generate pilot-style Pascal for common game-routine shapes; each body is proved afterwards."""
import json, re
from pathlib import Path
HERE = Path(__file__).parent
C = json.loads((HERE / 'cands.json').read_bytes())
H = r'(0x[0-9a-f]+|\d+)'


def n(x):
    return int(x, 16) if x.startswith('0x') else int(x)


TYPES = set()


def rec(off, typ='Pointer'):
    name = f'R{typ[0]}{off:X}'
    TYPES.add(f'{name} = packed record Pad: array[0..{max(off,1)-1}] of Byte; F: {typ}; end; P{name} = ^{name};' if off else
              f'{name} = packed record F: {typ}; end; P{name} = ^{name};')
    return name


def at(expr, off, typ='Pointer'):
    """Pascal field access at expr+off (record field, as the original code used)."""
    return f'P{rec(off, typ)}({expr})^.F'


def method(fields, head, body, stubs, deps, methods=()):
    """A borrowed class view: fields at their native offsets (the VMT pointer occupies 0..3).
    ``methods`` are static-method stubs of the view that stand for native call targets."""
    return ('method', fields, head, body, stubs, deps, list(methods))


def class_decl(cls, fields, head, methods=()):
    parts, pos, k = [], 4, 0
    for off in sorted(fields):
        name, typ = fields[off]
        assert off >= pos, (off, pos)
        if off > pos:
            parts.append(f'Pad{k}: array[0..{off - pos - 1}] of Byte;'); k += 1
        parts.append(f'{name}: {typ};')
        pos = off + 4
    return f'{cls} = class(TObject) ' + ' '.join(parts) + ' ' + ' '.join(methods) + f' {head} end;'


def match(asm):
    s = ' ; '.join(a.strip() for a in asm)
    # List getter through static Count/Get methods of the same class.
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; (cmp esi, -1 ; jle|test esi, esi ; jl) {H} ; mov eax, ebx ; call {H} ; cmp esi, eax ; jge {H} ; mov edx, esi ; mov eax, ebx ; call {H} ; pop esi ; pop ebx ; ret ; xor eax, eax ; pop esi ; pop ebx ; ret', s)
    if m:
        low = '(I > -1)' if m[1].startswith('cmp') else '(I >= 0)'
        tc, tg = n(m[3]), n(m[5])
        return method({}, 'function sub_X(I: Integer): TObject;',
                      f'begin if {low} and (I < dep_{tc:08X}) then Result := TObject(dep_{tg:08X}(I)) else Result := nil; end;',
                      [], [tc, tg], [f'function dep_{tc:08X}: Integer;', f'function dep_{tg:08X}(I: Integer): Pointer;'])
    # Result := static method of the same class.
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; mov eax, ebx ; call {H} ; pop ebx ; ret', s)
    if m:
        t = n(m[1])
        return method({}, 'function sub_X: TObject;', f'begin Result := TObject(dep_{t:08X}); end;', [], [t],
                      [f'function dep_{t:08X}: Pointer;'])
    # M2(M1(B)) through static methods.
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov edx, esi ; mov eax, ebx ; call {H} ; mov edx, eax ; mov eax, ebx ; call {H} ; pop esi ; pop ebx ; ret', s)
    if m:
        t1, t2 = n(m[1]), n(m[2])
        meth = [f'function dep_{t1:08X}(B: TObject): TObject;'] + ([f'procedure dep_{t2:08X}(B: TObject);'] if t2 != t1 else [])
        return method({}, 'procedure sub_X(B: TObject);', f'begin dep_{t2:08X}(dep_{t1:08X}(B)); end;', [], [t1, t2], meth)
    # Constructor: inherited Create, optionally clearing one field.
    m = re.fullmatch(rf'push ebx ; push esi ; test dl, dl ; je {H} ; add esp, -0x10 ; call {H} ; mov ebx, edx ; mov esi, eax ; xor edx, edx ; mov eax, esi ; call {H} ;(?: xor eax, eax ; mov dword ptr \[esi \+ {H}\], eax ;)? mov eax, esi ; test bl, bl ; je {H} ; call {H} ; pop dword ptr fs:\[0\] ; add esp, 0xc ; mov eax, esi ; pop esi ; pop ebx ; ret', s)
    if m:
        parent, field = n(m[3]), (n(m[4]) if m[4] else None)
        body = 'begin inherited Create;' + (f' F{field:X} := nil;' if field is not None else '') + ' end;'
        return ('ctor', parent, field, body)
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; cmp esi, -1 ; jle {H} ; cmp esi, dword ptr \[ebx \+ {H}\] ; jge {H} ; mov edx, esi ; mov eax, ebx ; call {H} ; pop esi ; pop ebx ; ret ; xor eax, eax ; pop esi ; pop ebx ; ret', s)
    if m:
        cnt, t = n(m[2]), n(m[4])
        return method({cnt: ('FCount', 'Integer')}, f'function sub_X(I: Integer): TObject;',
                      f'begin if (I > -1) and (I < FCount) then Result := TObject(dep_{t:08X}(I)) else Result := nil; end;',
                      [], [t], [f'function dep_{t:08X}(I: Integer): Pointer;'])
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; cmp dword ptr \[ebx \+ {H}\], 0 ; je {H} ; cmp dword ptr \[ebx \+ {H}\], 0 ; je {H} ; mov edx, dword ptr \[ebx \+ {H}\] ; mov eax, dword ptr \[ebx \+ {H}\] ; call {H} ; mov eax, ebx ; call {H} ; pop ebx ; ret', s)
    if m and {n(m[1]), n(m[3])} == {n(m[5]), n(m[6])} and n(m[1]) != n(m[3]):
        x, y, dx, ax, t1, t2 = n(m[1]), n(m[3]), n(m[5]), n(m[6]), n(m[7]), n(m[8])
        fx, fy, fdx, fax = (f'F{v:X}' for v in (x, y, dx, ax))
        return method({x: (fx, 'Pointer'), y: (fy, 'Pointer')}, 'procedure sub_X;',
                      f'begin if Assigned({fx}) and Assigned({fy}) then begin dep_{t1:08X}({fax}, {fdx}); dep_{t2:08X}(Self); end; end;',
                      [f'procedure dep_{t1:08X}(A, B: Pointer);'] + ([f'procedure dep_{t2:08X}(A: Pointer);'] if t2 != t1 else []), [t1, t2])
    m = re.fullmatch(rf'mov edx, dword ptr \[eax \+ {H}\] ; test edx, edx ; je {H} ; mov eax, edx ; call {H} ; ret ; xor eax, eax ; ret', s)
    if m:
        a, t = n(m[1]), n(m[3])
        return method({a: ('FItem', 'Pointer')}, 'function sub_X: Pointer;',
                      f'begin if FItem <> nil then Result := dep_{t:08X}(FItem) else Result := nil; end;',
                      [f'function dep_{t:08X}(A: Pointer): Pointer;'], [t])
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; cmp esi, -1 ; jle {H} ; cmp esi, dword ptr \[ebx \+ {H}\] ; jge {H} ; mov edx, esi ; mov eax, ebx ; call {H} ; pop esi ; pop ebx ; ret ; xor eax, eax ; pop esi ; pop ebx ; ret', s)
    if m:
        cnt, t = n(m[2]), n(m[4])
        return [t], 'function sub_X(A: Pointer; I: Integer): Pointer;', \
            f'begin Result := nil; if (I > -1) and (I < {at("A", cnt, "Integer")}) then Result := dep_{t:08X}(A, I); end;', \
            [f'function dep_{t:08X}(A: Pointer; I: Integer): Pointer;']
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; cmp dword ptr \[ebx \+ {H}\], 0 ; je {H} ; cmp dword ptr \[ebx \+ {H}\], 0 ; je {H} ; mov edx, dword ptr \[ebx \+ {H}\] ; mov eax, dword ptr \[ebx \+ {H}\] ; call {H} ; mov eax, ebx ; call {H} ; pop ebx ; ret', s)
    if m:
        x, y, dx, ax, t1, t2 = n(m[1]), n(m[3]), n(m[5]), n(m[6]), n(m[7]), n(m[8])
        return [t1, t2], 'procedure sub_X(A: Pointer);', \
            f'begin if ({at("A", x)} <> nil) and ({at("A", y)} <> nil) then begin dep_{t1:08X}({at("A", ax)}, {at("A", dx)}); dep_{t2:08X}(A); end; end;', \
            [f'procedure dep_{t1:08X}(A, B: Pointer);'] + ([f'procedure dep_{t2:08X}(A: Pointer);'] if t2 != t1 else [])
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov eax, esi ; mov edx, dword ptr \[ebx \+ {H}\] ; mov edx, dword ptr \[edx \+ {H}\] ; call {H} ; pop esi ; pop ebx ; ret', s)
    if m:
        a, b = n(m[1]), n(m[2])
        return [], 'function sub_X(A: Pointer): AnsiString;', f'begin Result := {at(at("A", a), b, "AnsiString")}; end;', []
    m = re.fullmatch(rf'mov edx, dword ptr \[eax \+ {H}\] ; test edx, edx ; je {H} ; mov eax, edx ; call {H} ; ret ; xor eax, eax ; ret', s)
    if m:
        a, t = n(m[1]), n(m[3])
        return [t], 'function sub_X(A: Pointer): Pointer;', \
            f'var P: Pointer;\nbegin P := {at("A", a)}; if P = nil then Result := nil else Result := dep_{t:08X}(P); end;', \
            [f'function dep_{t:08X}(A: Pointer): Pointer;']
    m = re.fullmatch(rf'mov eax, dword ptr \[eax(?: \+ {H})?\] ; call {H} ; ret', s)
    if m:
        off, t = n(m[1]) if m[1] else 0, n(m[2])
        return [t], f'procedure sub_X(A: Pointer);', f'begin dep_{t:08X}({at("A", off)}); end;', [f'procedure dep_{t:08X}(A: Pointer);']
    m = re.fullmatch(rf'lea edx, \[eax \+ {H}\] ; call {H} ; ret', s)
    if m:
        off, t = n(m[1]), n(m[2])
        return [t], 'procedure sub_X(A: Pointer);', f'begin dep_{t:08X}(A, @{at("A", off)}); end;', [f'procedure dep_{t:08X}(A, B: Pointer);']
    m = re.fullmatch(rf'mov edx, eax ; call {H} ; ret', s)
    if m:
        t = n(m[1])
        return [t], 'procedure sub_X(A: Pointer);', f'begin dep_{t:08X}(A, A); end;', [f'procedure dep_{t:08X}(A, B: Pointer);']
    m = re.fullmatch(rf'mov eax, dword ptr \[eax \+ {H}\] ; mov eax, dword ptr \[eax \+ {H}\] ; mov (byte|dword) ptr \[eax(?: \+ {H})?\], (dl|edx) ; ret', s)
    if m:
        a, b, w, c = n(m[1]), n(m[2]), m[3], n(m[4]) if m[4] else 0
        typ = 'Byte' if w == 'byte' else 'Cardinal'
        return [], f'procedure sub_X(A: Pointer; V: {typ});', f'begin {at(at(at("A", a), b), c, typ)} := V; end;', []
    m = re.fullmatch(rf'mov eax, dword ptr \[eax \+ {H}\] ; mov (byte|dword) ptr \[eax(?: \+ {H})?\], (dl|edx) ; ret', s)
    if m:
        a, w, c = n(m[1]), m[2], n(m[3]) if m[3] else 0
        typ = 'Byte' if w == 'byte' else 'Cardinal'
        return [], f'procedure sub_X(A: Pointer; V: {typ});', f'begin {at(at("A", a), c, typ)} := V; end;', []
    m = re.fullmatch(rf'mov eax, dword ptr \[eax \+ {H}\] ; mov eax, dword ptr \[eax \+ {H}\] ; ret', s)
    if m:
        a, b = n(m[1]), n(m[2])
        return [], 'function sub_X(A: Pointer): Pointer;', f'begin Result := {at(at("A", a), b)}; end;', []
    m = re.fullmatch(rf'mov edx, dword ptr \[eax \+ {H}\] ; test edx, edx ; je {H} ; mov eax, edx ; call {H} ; ret ; xor eax, eax ; ret', s)
    if m:
        a, t = n(m[1]), n(m[3])
        return [t], 'function sub_X(A: Pointer): Pointer;', \
            f'var P: Pointer;\nbegin P := {at("A", a)}; if P <> nil then Result := dep_{t:08X}(P) else Result := nil; end;', \
            [f'function dep_{t:08X}(A: Pointer): Pointer;']
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov edx, esi ; mov eax, ebx ; call {H} ; pop esi ; pop ebx ; ret', s)
    if m:
        return None
    m = re.fullmatch(rf'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov edx, esi ; mov eax, dword ptr \[ebx(?: \+ {H})?\] ; call {H} ; pop esi ; pop ebx ; ret', s)
    if m:
        return None
    m = re.fullmatch(rf'mov eax, dword ptr \[eax \+ {H}\] ; ret', s)
    if m:
        return [], 'function sub_X(A: Pointer): Pointer;', f'begin Result := {at("A", n(m[1]))}; end;', []
    return None


out = []
for c in C:
    TYPES.clear()
    r = match(c['asm'])
    if not r:
        continue
    key = '%08X' % c['va']
    if r[0] == 'ctor':
        _, parent, field, body = r
        cls, par = 'TV' + key, 'TP' + key
        fields = f' Pad0: array[0..{field - 5}] of Byte; F{field:X}: Pointer;' if field is not None and field > 4 else \
            (f' F{field:X}: Pointer;' if field is not None else '')
        lines = [f'unit GB{key};', 'interface', 'type', f'{par} = class(TObject) constructor Create; end;',
                 f'{cls} = class({par}){fields} constructor Create; end;', 'implementation',
                 f'constructor {par}.Create; begin end;', f'constructor {cls}.Create;', body, 'end.', '']
        out.append(dict(va=c['va'], key=key, size=c['size'], name=c['name'], unit='GB' + key,
                        symbol=f'GB{key}.{cls}.Create', keep=f'@{cls}.Create', binds={f'GB{key}.{par}.Create': parent},
                        text='\n'.join(lines)))
        continue
    if r[0] == 'method':
        _, fields, head, body, stubs, deps, methods = r
        cls = 'TV' + key
        head = head.replace('sub_X', 'sub_' + key)
        impl = re.sub(r'^(function|procedure) ', rf'\1 {cls}.', head)
        lines = [f'unit GB{key};', 'interface', 'type', class_decl(cls, fields, head, methods), *stubs, 'implementation']
        for st in stubs:
            lines += [st, 'begin end;' if st.startswith('procedure') else 'begin Result := nil; end;']
        for st in methods:
            lines += [re.sub(r'^(function|procedure) ', rf'\1 {cls}.', st),
                      'begin end;' if st.startswith('procedure') else
                      ('begin Result := 0; end;' if st.endswith(': Integer;') else 'begin Result := nil; end;')]
        lines += [impl, body, 'end.', '']
        out.append(dict(va=c['va'], key=key, size=c['size'], name=c['name'], unit='GB' + key,
                        symbol=f'GB{key}.{cls}.sub_{key}', keep=f'@{cls}.sub_{key}', text='\n'.join(lines)))
        continue
    deps, head, body, stubs = r
    head = head.replace('sub_X', 'sub_' + key)
    lines = [f'unit GB{key};', 'interface', *(['type'] + sorted(TYPES) if TYPES else []), head, *stubs, 'implementation']
    for st in stubs:
        lines += [st, 'begin end;' if st.startswith('procedure') else 'begin Result := nil; end;']
    lines += [head, body, 'end.', '']
    out.append(dict(va=c['va'], key=key, size=c['size'], name=c['name'], unit='GB' + key,
                    symbol=f'GB{key}.sub_{key}', keep=f'@sub_{key}', text='\n'.join(lines)))
print(len(out), sum(o['size'] for o in out))
(HERE / 'gen.json').write_text(json.dumps(out, indent=0))
