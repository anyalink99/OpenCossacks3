"""Round 9: frequent global/class/literal/accessor forms over the remaining pools. Writes r{R}.json."""
import json, re, sys, struct
from pathlib import Path
HERE = Path(__file__).parent
R = int(sys.argv[1])
POOL = json.loads((HERE.parent / 'g6pool.json').read_bytes())
from gen10 import kind, unit, stub, H
from lits import lit, pas
X = r'(0x[0-9a-f]+)'


def cls_unit(k, fields, members, impls, extra=(), types=()):
    TV = 'TV' + k
    parts, pos, i = [], 4, 0
    for off in sorted(fields):
        nm, typ = fields[off]
        if off > pos:
            parts.append(f'Pad{i}: array[0..{off - pos - 1}] of Byte;'); i += 1
        parts.append(f'{nm}: {typ};'); pos = off + (1 if typ in ('Byte', 'Boolean', 'TBits8') else 4)
    iface = ['type', *types, f'{TV} = class(TObject) ' + ' '.join(parts) + ' ' + ' '.join(members) + ' end;', *extra]
    return unit(k, iface, impls, cls=True)


def variants(x):
    s = ' ; '.join(a.strip() for a in x['asm'])
    k = H(x['va']); TV = 'TV' + k; TD = 'TD' + k; sub = f'sub_{k}'
    calls = [H(int(c, 16)) for c in re.findall(r'call (0x[0-9a-f]+)', s)]
    def plain(decls, head, body, stubs=()):
        impl = []
        for st in stubs:
            impl += [st, stub(st)]
        return unit(k, [*decls, *stubs, head], impl + [head, body])
    m = re.fullmatch(rf'mov eax, dword ptr \[{X}\] ; ret', s)
    if m and kind(int(m[1], 16)) == 'G':
        g = H(int(m[1], 16))
        return [plain([f'var dep_{g}: Pointer;'], f'function {sub}: Pointer;', f'begin Result := dep_{g}; end;')]
    m = re.fullmatch(rf'mov eax, dword ptr \[{X}\] ; mov (al, byte|eax, dword) ptr \[eax\] ; ret', s)
    if m and kind(int(m[1], 16)) == 'G':
        g = H(int(m[1], 16)); t = 'Boolean' if m[2].startswith('al') else 'Pointer'
        return [plain([f'type P{k} = ^{t};', f'var dep_{g}: P{k};'], f'function {sub}: {t};', f'begin Result := dep_{g}^; end;')]
    m = re.fullmatch(rf'mov al, byte ptr \[{X}\] ; ret', s)
    if m and kind(int(m[1], 16)) == 'G':
        g = H(int(m[1], 16))
        return [plain([f'var dep_{g}: Boolean;'], f'function {sub}: Boolean;', f'begin Result := dep_{g}; end;')]
    m = re.fullmatch(rf'mov byte ptr \[{X}\], al ; ret', s)
    if m and kind(int(m[1], 16)) == 'G':
        g = H(int(m[1], 16))
        return [plain([f'var dep_{g}: Boolean;'], f'procedure {sub}(V: Boolean);', f'begin dep_{g} := V; end;')]
    m = re.fullmatch(rf'cmp dword ptr \[{X}\], 0 ; setne al ; ret', s)
    if m and kind(int(m[1], 16)) == 'G':
        g = H(int(m[1], 16))
        return [plain([f'var dep_{g}: Pointer;'], f'function {sub}: Boolean;', f'begin Result := dep_{g} <> nil; end;')]
    m = re.fullmatch(r'push ebp ; mov ebp, esp ; pop ebp ; ret (0x10|8)', s)
    if m:
        n = int(m[1], 16) // 4
        ps = ', '.join(f'P{i}' for i in range(n))
        return [plain([], f'procedure {sub}({ps}: Pointer); stdcall;', 'begin end;')]
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; mov eax, {X} ; mov edx, ebx ; call 0x405454 ; pop ebx ; ret', s)
    if m and kind(int(m[1], 16)) == 'G':
        g = H(int(m[1], 16))
        return [plain([f'var dep_{g}: AnsiString;'], f'procedure {sub}(const V: AnsiString);', f'begin dep_{g} := V; end;')]
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; mov eax, dword ptr \[{X}\] ; mov (edx, dword|dl, byte) ptr \[ebp \+ 8\] ; mov (dword|byte) ptr \[eax\], (edx|dl) ; pop ebp ; ret 4', s)
    if m and kind(int(m[1], 16)) == 'G':
        g = H(int(m[1], 16)); t = 'Integer' if m[2].startswith('edx') else 'Byte'
        return [plain([f'type P{k} = ^{t};', f'var dep_{g}: P{k};'], f'procedure {sub}(V: {t}); stdcall;', f'begin dep_{g}^ := V; end;')]
    m = re.fullmatch(rf'push ecx ; mov eax, dword ptr \[{X}\] ; mov eax, dword ptr \[eax\] ; mov dword ptr \[esp\], eax ; fld dword ptr \[esp\] ; pop edx ; ret', s)
    if m and kind(int(m[1], 16)) == 'G':
        g = H(int(m[1], 16))
        return [plain([f'type P{k} = ^Single;', f'var dep_{g}: P{k};'], f'function {sub}: Single;', f'begin Result := dep_{g}^; end;')]
    m = re.fullmatch(rf'push ebp ; mov ebp, esp ; mov eax, dword ptr \[ebp \+ 8\] ; mov edx, dword ptr \[{X}\] ; mov edx, dword ptr \[edx\] ; call 0x405454 ; pop ebp ; ret 4', s)
    if m and kind(int(m[1], 16)) == 'G':
        g = H(int(m[1], 16))
        return [plain([f'type P{k} = ^AnsiString;', f'var dep_{g}: P{k};'], f'procedure {sub}(var S: AnsiString); stdcall;', f'begin S := dep_{g}^; end;'),
                plain([f'type P{k} = ^AnsiString;', f'var dep_{g}: P{k};'], f'function {sub}: AnsiString; stdcall;', f'begin Result := dep_{g}^; end;')]
    m = re.fullmatch(rf'cmp dword ptr \[{X}\], 0 ; je {X} ; mov eax, dword ptr \[{X}\] ; push eax ; call {X} ; xor eax, eax ; mov dword ptr \[{X}\], eax ; ret', s)
    if m and m[1] == m[3] == m[5]:
        g, t = H(int(m[1], 16)), H(int(m[4], 16))
        return [plain([f'var dep_{g}: Pointer;'], f'procedure {sub};', f'begin if dep_{g} <> nil then begin dep_{t}(dep_{g}); dep_{g} := nil; end; end;',
                      stubs=[f'procedure dep_{t}(P: Pointer); stdcall;'])]
    m = re.fullmatch(rf'cmp dword ptr \[{X}\], 0 ; jne {X} ; (xor ecx, ecx ; )?mov dl, 1 ; mov eax, dword ptr \[{X}\] ; call {X} ; mov dword ptr \[{X}\], eax ; mov eax, dword ptr \[{X}\] ; ret', s)
    if m and m[1] == m[6] == m[7] and kind(int(m[4], 16)) == 'CLS':
        g, c, ctor = H(int(m[1], 16)), H(int(m[4], 16)), H(int(m[5], 16))
        arg, cdecl = ('(nil)', '(AOwner: TObject)') if m[3] else ('', '')
        return [unit(k, ['type', f'{TD} = class(TObject) constructor dep_{ctor}{cdecl}; end;', f'{TD}C = class of {TD};',
                         f'var dep_{c}: {TD}C;', f'var dep_{g}: {TD};', f'function {sub}: {TD};'],
                     [f'constructor {TD}.dep_{ctor}{cdecl};', 'begin end;', f'function {sub}: {TD};',
                      f'begin if dep_{g} = nil then dep_{g} := dep_{c}.dep_{ctor}{arg}; Result := dep_{g}; end;'])]
    m = re.fullmatch(rf'(mov ecx, eax ; )?mov dl, 1 ; mov eax, dword ptr \[{X}\] ; call {X} ; ret', s)
    if m and kind(int(m[2], 16)) == 'CLS':
        c, ctor = H(int(m[2], 16)), H(int(m[3], 16))
        if m[1]:
            return [unit(k, ['type', f'{TD} = class(TObject) constructor dep_{ctor}(A: Pointer); end;', f'{TD}C = class of {TD};', f'var dep_{c}: {TD}C;',
                             f'function {sub}(A: Pointer): {TD};'],
                         [f'constructor {TD}.dep_{ctor}(A: Pointer);', 'begin end;', f'function {sub}(A: Pointer): {TD};', f'begin Result := dep_{c}.dep_{ctor}(A); end;'])]
        return [unit(k, ['type', f'{TD} = class(TObject) constructor dep_{ctor}; end;', f'{TD}C = class of {TD};', f'var dep_{c}: {TD}C;', f'function {sub}: {TD};'],
                     [f'constructor {TD}.dep_{ctor};', 'begin end;', f'function {sub}: {TD};', f'begin Result := dep_{c}.dep_{ctor}; end;'])]
    m = re.fullmatch(rf'push ebx ; mov ebx, eax ; cmp dword ptr \[ebx \+ {X}\], 0 ; jne {X} ; mov dl, 1 ; mov eax, dword ptr \[{X}\] ; call {X} ; mov dword ptr \[ebx \+ {X}\], eax ; pop ebx ; ret', s)
    if m and m[1] == m[5] and kind(int(m[3], 16)) == 'CLS':
        f, c, ctor = int(m[1], 16), H(int(m[3], 16)), H(int(m[4], 16))
        return [cls_unit(k, {f: ('FX', TD)}, [f'procedure {sub};'],
                         [f'constructor {TD}.dep_{ctor};', 'begin end;', f'procedure {TV}.{sub};', f'begin if FX = nil then FX := dep_{c}.dep_{ctor}; end;'],
                         extra=[f'var dep_{c}: {TD}C;'], types=[f'{TD} = class(TObject) constructor dep_{ctor}; end;', f'{TD}C = class of {TD};'])]
    m = re.fullmatch(r'cmp edx, eax ; sete al ; ret', s)
    if m:
        return [plain([], f'function {sub}(A, B: Pointer): Boolean;', 'begin Result := B = A; end;'),
                plain([], f'function {sub}(A, B: Pointer): Boolean;', 'begin Result := A = B; end;')]
    m = re.fullmatch(r'test byte ptr \[eax \+ (0x[0-9a-f]+)\], (0x[0-9a-f]+) ; setne al ; ret', s)
    if m:
        f, bit = int(m[1], 16), int(m[2], 16).bit_length() - 1
        return [cls_unit(k, {f: ('FS', 'TBits8')}, [f'function {sub}: Boolean;'], [f'function {TV}.{sub}: Boolean;', f'begin Result := {bit} in FS; end;'],
                         types=['TBits8 = set of 0..7;'])]
    m = re.fullmatch(r'xor eax, eax ; test edx, edx ; je 0x[0-9a-f]+ ; mov al, 1 ; ret', s)
    if m:
        return [plain([], f'function {sub}(A, B: Pointer): Boolean;', 'begin Result := False; if B <> nil then Result := True; end;'),
                plain([], f'function {sub}(A, B: Pointer): Boolean;', 'begin Result := B <> nil; end;')]
    m = re.fullmatch(r'push (eax|edx) ; call (0x[0-9a-f]+) ; ret', s)
    if m:
        t = H(int(m[2], 16)); arg = 'A' if m[1] == 'eax' else 'B'
        return [plain([], f'procedure {sub}(A, B: Pointer);', f'begin dep_{t}({arg}); end;', stubs=[f'procedure dep_{t}(P: Pointer); stdcall;'])]
    m = re.fullmatch(rf'mov eax, {X} ; call {X} ; ret', s)
    if m and kind(int(m[1], 16)) == 'LIT':
        t = H(int(m[2], 16))
        return [plain([], f'procedure {sub};', f'begin dep_{t}({pas(lit(int(m[1], 16)))}); end;', stubs=[f'procedure dep_{t}(const S: AnsiString);'])]
    m = re.fullmatch(r'cmp edx, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; je 0x[0-9a-f]+ ; mov dword ptr \[eax \+ (0x[0-9a-f]+)\], edx ; mov byte ptr \[eax \+ (0x[0-9a-f]+)\], 0 ; ret', s)
    if m and m[1] == m[2]:
        f, b = int(m[1], 16), int(m[3], 16)
        return [cls_unit(k, {f: ('FV', 'Integer'), b: ('FB', 'Boolean')}, [f'procedure {sub}(V: Integer);'],
                         [f'procedure {TV}.{sub}(V: Integer);', 'begin if V <> FV then begin FV := V; FB := False; end; end;']),
                cls_unit(k, {f: ('FV', 'Integer'), b: ('FB', 'Boolean')}, [f'procedure {sub}(V: Integer);'],
                         [f'procedure {TV}.{sub}(V: Integer);', 'begin if FV <> V then begin FV := V; FB := False; end; end;'])]
    m = re.fullmatch(r'mov edx, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; test edx, edx ; je 0x[0-9a-f]+ ; mov eax, edx ; call (0x[0-9a-f]+) ; ret', s)
    if m:
        f, t = int(m[1], 16), H(int(m[2], 16))
        return [cls_unit(k, {f: ('FX', 'TW' + k)}, [f'procedure {sub};'], [f'procedure TW{k}.dep_{t};', 'begin end;', f'procedure {TV}.{sub};', f'begin if FX <> nil then FX.dep_{t}; end;'],
                         types=[f'TW{k} = class(TObject) procedure dep_{t}; end;'])]
    m = re.fullmatch(r'cmp dword ptr \[eax \+ (0x[0-9a-f]+)\], 0 ; je 0x[0-9a-f]+ ; add eax, (0x[0-9a-f]+) ; call (0x[0-9a-f]+) ; ret', s)
    if m and m[1] == m[2]:
        f, t = int(m[1], 16), H(int(m[3], 16))
        return [cls_unit(k, {f: ('FX', 'Pointer')}, [f'procedure {sub};'], [f'procedure dep_{t}(var P);', 'begin end;', f'procedure {TV}.{sub};', f'begin if FX <> nil then dep_{t}(FX); end;'],
                         extra=[f'procedure dep_{t}(var P);']),
                cls_unit(k, {f: ('FX', 'AnsiString')}, [f'procedure {sub};'], [f'procedure dep_{t}(var P);', 'begin end;', f'procedure {TV}.{sub};', f"begin if FX <> '' then dep_{t}(FX); end;"],
                         extra=[f'procedure dep_{t}(var P);'])]
    m = re.fullmatch(r'push ebx ; mov ebx, eax ; mov eax, dword ptr \[ebx \+ (0x[0-9a-f]+)\] ; test eax, eax ; je 0x[0-9a-f]+ ; call 0x404574 ; xor eax, eax ; mov dword ptr \[ebx \+ (0x[0-9a-f]+)\], eax ; pop ebx ; ret', s)
    if m and m[1] == m[2]:
        f = int(m[1], 16)
        return [cls_unit(k, {f: ('FX', 'TObject')}, [f'procedure {sub};'], [f'procedure {TV}.{sub};', 'begin if FX <> nil then begin FX.Free; FX := nil; end; end;'])]
    return []


out = []
for x in POOL:
    try:
        vs = variants(x)
    except AssertionError:
        vs = []
    if R < len(vs):
        out.append(dict(va=x['va'], key=H(x['va']), size=x['size'], name=x['name'], unit='GB' + H(x['va']), **vs[R]))
print(len(out), sum(o['size'] for o in out))
(HERE / f'r{R}.json').write_text(json.dumps(out, indent=0))
