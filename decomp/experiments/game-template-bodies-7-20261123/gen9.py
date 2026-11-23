"""Round 3: hand-written variants for short singleton shapes. Writes r{ROUND}.json for prove.py."""
import json, re, sys
from pathlib import Path
HERE = Path(__file__).parent
R = int(sys.argv[1])
C = {('%08X' % c['va']): c for c in json.loads((HERE / 'cands.json').read_bytes())}
DONE = set()
if sys.argv[2:] != ['all']:
    import glob
    for f in glob.glob(str(HERE / 'proved-9r*.json')):
        DONE |= {x['key'] for x in json.loads(open(f).read())['results'] if x['ok']}


def cls(fields, members, name='TV', parent='TObject'):
    parts, pos, k = [], 4, 0
    for off in sorted(fields):
        nm, typ = fields[off]
        assert off >= pos, (off, pos, fields)
        if off > pos:
            parts.append(f'Pad{k}: array[0..{off - pos - 1}] of Byte;'); k += 1
        parts.append(f'{nm}: {typ};')
        pos = off + {'Boolean': 1, 'Byte': 1, 'TBits8': 1, 'Word': 2}.get(typ, 4)
    return f'{name} = class({parent}) ' + ' '.join(parts) + ' ' + ' '.join(members) + ' end;'


def body_for(head):
    hd = head.replace(' stdcall;', '').rstrip().rstrip(';')
    if not hd.startswith('function'):
        return 'begin end;'
    rt = hd.rsplit(':', 1)[1].strip()
    return {'Integer': 'begin Result := 0; end;', 'Boolean': 'begin Result := False; end;', 'Byte': 'begin Result := 0; end;',
            'AnsiString': "begin Result := ''; end;"}.get(rt, 'begin Result := nil; end;')


def M(fields, head, body, meths=(), wfields=None, wmeths=(), stubs=(), types=()):
    """Method sub_K of TV; meths are static TV methods; W is a second borrowed view; stubs are plain routines."""
    return ('m', fields, head, body, list(meths), wfields, list(wmeths), list(stubs), list(types))


def P(head, body, stubs=(), types=()):
    return ('p', head, body, list(stubs), list(types))


REC = 'TR = packed record Pad: array[0..$17] of Byte; F: Integer; end; PTR = ^TR;'
PA = ['TPA = array[0..$FFFFFF] of Pointer;', 'PTPA = ^TPA;']
V4 = ['TV4 = array[0..3] of Single;']
B8 = ['TBits8 = set of 0..7;']


def variants(k, a):
    s = ' ; '.join(x.strip() for x in a)
    t = [int(x, 16) for x in re.findall(r'call (0x[0-9a-f]+)', s)]
    d = [f'dep_{x:08X}' for x in t]
    o = [int(x, 16) for x in re.findall(r'\+ (0x[0-9a-f]+)\]', s)]
    sub = f'sub_{k}'
    # ---- round 9: wide-pool clusters ----
    if s == 'push ebp ; mov ebp, esp ; pop ebp ; ret 4':
        return [P(f'procedure {sub}(V: Pointer); stdcall;', 'begin end;'), P(f'procedure {sub}(V: Single);', 'begin end;')]
    if s == 'push ebp ; mov ebp, esp ; mov eax, dword ptr [ebp + 8] ; pop ebp ; ret 4':
        return [P(f'function {sub}(V: Pointer): Pointer; stdcall;', 'begin Result := V; end;'),
                P(f'function {sub}(V: Integer): Integer; stdcall;', 'begin Result := V; end;')]
    m = re.fullmatch(r'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; lea eax, \[ebx \+ (0x[0-9a-f]+)\] ; mov edx, esi ; call 0x405454 ; mov dword ptr \[ebx \+ (0x[0-9a-f]+)\], (0x[0-9a-f]+) ; pop esi ; pop ebx ; ret', s)
    if m:
        f, g, v = int(m[1], 16), int(m[2], 16), int(m[3], 16)
        val = v - (1 << 32) if v & 0x80000000 else v
        return [M({f: ('FS', 'AnsiString'), g: ('FI', 'Integer')}, f'procedure {sub}(const Value: AnsiString);', f'begin FS := Value; FI := {val}; end;')]
    m = re.fullmatch(r'push ecx ; mov eax, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; mov eax, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; mov eax, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; mov dword ptr \[esp\], eax ; fld dword ptr \[esp\] ; pop edx ; ret', s)
    if m:
        a, b, c_ = (int(x, 16) for x in m.groups())
        return [M({a: ('FX', 'TW')}, f'function {sub}: Single;', 'begin Result := FX.FY.FV; end;', wfields={b: ('FY', 'TW'), c_: ('FV', 'Single')} if b != c_ else None)] if b != c_ else []
    m = re.fullmatch(r'push ecx ; test dl, dl ; jne 0x[0-9a-f]+ ; mov eax, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; mov dword ptr \[esp\], eax ; jmp 0x[0-9a-f]+ ; mov eax, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; mov dword ptr \[esp\], eax ; fld dword ptr \[esp\] ; pop edx ; ret', s)
    if m:
        f_false, f_true = int(m[1], 16), int(m[2], 16)
        return [M({f_false: ('FA', 'Single'), f_true: ('FB', 'Single')}, f'function {sub}(V: Boolean): Single;', 'begin if V then Result := FB else Result := FA; end;'),
                M({f_false: ('FA', 'Single'), f_true: ('FB', 'Single')}, f'function {sub}(V: Boolean): Single;', 'begin if not V then Result := FA else Result := FB; end;')]
    m = re.fullmatch(r'push ecx ; call 0x[0-9a-f]+ ; mov eax, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; call 0x[0-9a-f]+ ; mov eax, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; mov dword ptr \[esp\], eax ; fld dword ptr \[esp\] ; pop edx ; ret', s)
    if m:
        a, b = int(m[1], 16), int(m[2], 16)
        return [P(f'function {sub}: Single;', f'begin Result := {d[0]}.FX.{d[1]}.FV; end;', stubs=[f'function {d[0]}: TW;'],
                  types=[f'TW = class;', cls({a: ('FX', 'TW'), b: ('FV', 'Single')} if a < b else {b: ('FV', 'Single'), a: ('FX', 'TW')}, [f'function {d[1]}: TW;'], 'TW')])]
    m = re.fullmatch(r'push ecx ; call 0x[0-9a-f]+ ; test eax, eax ; je 0x[0-9a-f]+ ; call 0x[0-9a-f]+ ; mov eax, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; mov dword ptr \[esp\], eax ; jmp 0x[0-9a-f]+ ; mov dword ptr \[esp\], (0x[0-9a-f]+) ; fld dword ptr \[esp\] ; pop edx ; ret', s)
    if m and d[0] == d[1]:
        import struct
        f = int(m[1], 16)
        lit = repr(struct.unpack('<f', int(m[2], 16).to_bytes(4, 'little'))[0])
        return [P(f'function {sub}: Single;', f'begin if {d[0]} <> nil then Result := {d[0]}.FV else Result := {lit}; end;', stubs=[f'function {d[0]}: TW;'],
                  types=[cls({f: ('FV', 'Single')}, [], 'TW')]),
                M({}, f'function {sub}: Single;', f'begin if {d[0]} <> nil then Result := {d[0]}.FV else Result := {lit}; end;', stubs=[f'function {d[0]}: TW;'],
                  wfields={f: ('FV', 'Single')})]
    if re.fullmatch(r'push ebx ; push esi ; mov esi, edx ; mov ebx, eax ; mov eax, ebx ; call 0x[0-9a-f]+ ; mov edx, esi ; call 0x[0-9a-f]+ ; pop esi ; pop ebx ; ret', s):
        return [M({}, f'procedure {sub}(P: Pointer);', f'begin {d[0]}.{d[1]}(P); end;', meths=[f'function {d[0]}: TW;'], wmeths=[f'procedure {d[1]}(P: Pointer);']),
                M({}, f'procedure {sub}(P: Integer);', f'begin {d[0]}.{d[1]}(P); end;', meths=[f'function {d[0]}: TW;'], wmeths=[f'procedure {d[1]}(P: Integer);'])]
    m = re.fullmatch(r'push ebx ; mov ebx, eax ; mov eax, ebx ; call 0x[0-9a-f]+ ; test eax, eax ; je 0x[0-9a-f]+ ; mov eax, ebx ; call 0x[0-9a-f]+ ; mov eax, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; pop ebx ; ret ; xor eax, eax ; pop ebx ; ret', s)
    if m and d[0] == d[1]:
        f = int(m[1], 16)
        return [M({}, f'function {sub}: Pointer;', f'begin if {d[0]} <> nil then Result := {d[0]}.FX else Result := nil; end;', meths=[f'function {d[0]}: TW;'],
                  wfields={f: ('FX', 'Pointer')})]
    m = re.fullmatch(r'push ebx ; push esi ; call 0x404954 ; mov ebx, edx ; mov esi, eax ;((?: mov eax, dword ptr \[esi \+ 0x[0-9a-f]+\] ; call 0x404574 ;)*) mov edx, ebx ; and dl, 0xfc ; mov eax, esi ; call (0x[0-9a-f]+) ; test bl, bl ; jle 0x[0-9a-f]+ ; mov eax, esi ; call 0x40493c ; pop esi ; pop ebx ; ret', s)
    if m:
        offs = [int(x, 16) for x in re.findall(r'\[esi \+ (0x[0-9a-f]+)\]', m[1])]
        if len(set(offs)) != len(offs):
            return []
        return [('dtor', offs, int(m[2], 16))]
    # ---- round 8: typed property accessors ----
    m = re.fullmatch(r'push ecx ; mov eax, dword ptr \[eax \+ (0x[0-9a-f]+)\] ;(?: mov eax, dword ptr \[eax \+ (0x[0-9a-f]+)\] ;)? mov dword ptr \[esp\], eax ; fld dword ptr \[esp\] ; pop edx ; ret', s)
    if m:
        a = int(m[1], 16)
        if m[2]:
            return [M({a: ('FX', 'TW')}, f'function {sub}: Single;', 'begin Result := FX.FV; end;', wfields={int(m[2], 16): ('FV', 'Single')})]
        return [M({a: ('FV', 'Single')}, f'function {sub}: Single;', 'begin Result := FV; end;')]
    m = re.fullmatch(r'add edx, (0x[0-9a-f]+) ; mov eax, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; call 0x[0-9a-f]+ ; ret', s)
    if m:
        f, a = int(m[1], 16), int(m[2], 16)
        V = ['TV4 = record X, Y, Z, W: Single; end;']
        return [M({a: ('FX', 'TW')}, f'procedure {sub}(Value: TW);', f'begin FX.{d[0]}(Value.FC); end;',
                  wfields={f: ('FC', 'TV4')}, wmeths=[f'procedure {d[0]}(const C: TV4);'], types=V)]
    m = re.fullmatch(r'mov ecx, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; cmp edx, ecx ; je 0x[0-9a-f]+ ; add edx, (0x[0-9a-f]+) ; mov eax, ecx ; call 0x[0-9a-f]+ ; ret', s)
    if m:
        a, f = int(m[1], 16), int(m[2], 16)
        V = ['TV4 = record X, Y, Z, W: Single; end;']
        return [M({a: ('FX', 'TW')}, f'procedure {sub}(Value: TW);', f'begin if Value <> FX then FX.{d[0]}(Value.FC); end;',
                  wfields={f: ('FC', 'TV4')}, wmeths=[f'procedure {d[0]}(const C: TV4);'], types=V)]
    m = re.fullmatch(r'cmp dl, byte ptr \[eax \+ (0x[0-9a-f]+)\] ; je 0x[0-9a-f]+ ; mov byte ptr \[eax \+ (0x[0-9a-f]+)\], dl ; ret', s)
    if m and m[1] == m[2]:
        f = int(m[1], 16)
        return [M({f: ('FB', 'Byte')}, f'procedure {sub}(Value: Byte);', 'begin if FB <> Value then FB := Value; end;'),
                M({f: ('FB', 'Byte')}, f'procedure {sub}(Value: Byte);', 'begin if Value <> FB then FB := Value; end;')]
    m = re.fullmatch(r'cmp edx, (0x[0-9a-f]+) ; jge 0x[0-9a-f]+ ; mov dword ptr \[eax \+ (0x[0-9a-f]+)\], edx ; ret ; mov dword ptr \[eax \+ (0x[0-9a-f]+)\], (0x[0-9a-f]+) ; ret', s)
    if m and m[2] == m[3] and m[1] == m[4]:
        lim, f = int(m[1], 16), int(m[2], 16)
        return [M({f: ('FV', 'Integer')}, f'procedure {sub}(Value: Integer);', f'begin if Value < {lim} then FV := Value else FV := {lim}; end;')]
    if re.fullmatch(r'call 0x[0-9a-f]+ ; ret', s):
        return [P(f'function {sub}: Pointer;', f'begin Result := {d[0]}; end;', stubs=[f'function {d[0]}: Pointer;'])]
    m = re.fullmatch(r'mov edx, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; test edx, edx ; jl 0x[0-9a-f]+ ; mov ecx, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; mov eax, ecx ; call 0x[0-9a-f]+ ; ret ; xor eax, eax ; ret', s)
    if m:
        i, l = int(m[1], 16), int(m[2], 16)
        return [M({l: ('FL', 'TW'), i: ('FI', 'Integer')}, f'function {sub}: Pointer;', f'begin if FI >= 0 then Result := FL.{d[0]}(FI) else Result := nil; end;',
                  wmeths=[f'function {d[0]}(I: Integer): Pointer;'])]
    m = re.fullmatch(r'push ebx ; mov ebx, eax ; mov eax, ebx ; call 0x[0-9a-f]+ ; call 0x[0-9a-f]+ ; pop ebx ; ret', s)
    if m:
        return [M({}, f'function {sub}: Integer;', f'begin Result := {d[0]}.{d[1]}; end;', meths=[f'function {d[0]}: TW;'], wmeths=[f'function {d[1]}: Integer;']),
                M({}, f'function {sub}: TObject;', f'begin Result := TObject({d[0]}.{d[1]}); end;', meths=[f'function {d[0]}: TW;'], wmeths=[f'function {d[1]}: Pointer;'])]
    m = re.fullmatch(r'mov edx, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; test edx, edx ; jne 0x[0-9a-f]+ ; mov ecx, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; test ecx, ecx ; je 0x[0-9a-f]+ ; mov edx, dword ptr \[ecx \+ (0x[0-9a-f]+)\] ; mov eax, edx ; ret', s)
    if m:
        a, b, c_ = (int(x, 16) for x in m.groups())
        return [M({a: ('FA', 'Pointer'), b: ('FB', 'TW')}, f'function {sub}: Pointer;',
                  'begin Result := FA; if (Result = nil) and (FB <> nil) then Result := FB.FC; end;', wfields={c_: ('FC', 'Pointer')}),
                M({a: ('FA', 'Pointer'), b: ('FB', 'TW')}, f'function {sub}: Pointer;',
                  'var P: Pointer;\nbegin P := FA; if (P = nil) and (FB <> nil) then P := FB.FC; Result := P; end;', wfields={c_: ('FC', 'Pointer')})]
    # ---- round 7: property accessors (class/property/type from VMT RTTI) and field read-back ----
    if k == '00717A64':
        return [M({0x1d0: ('FClipCursor', 'Boolean')}, f'procedure {sub}(Value: Boolean);', f'begin FClipCursor := Value; {d[0]}(FClipCursor); end;',
                  meths=[f'procedure {d[0]}(Value: Boolean);'])]
    if k == '0079ABC8':
        return [M({0x38: ('FX', 'TW'), 0x3c: ('FV', 'Integer')}, f'procedure {sub}(Value: Integer);', 'begin FV := Value; FX.FY := FV; end;',
                  wfields={0x64: ('FY', 'Integer')}),
                M({0x38: ('FX', 'TW'), 0x3c: ('FV', 'Pointer')}, f'procedure {sub}(Value: Pointer);', 'begin FV := Value; FX.FY := FV; end;',
                  wfields={0x64: ('FY', 'Pointer')})]
    if k == '0080C9D8':
        return [M({8: ('FX', 'TW')}, f'procedure {sub}(Value: TW);', 'begin FX := Value; FX.FO := Self; end;', wfields={0x24: ('FO', 'TObject')})]
    if k == '00761174':
        return [M({4: ('FX', 'TW'), 0x14: ('FS', 'AnsiString')}, f'function {sub}: Pointer;', f'begin Result := FX.FY.{d[0]}(FS); end;',
                  wfields={0x18: ('FY', 'TW')}, wmeths=[f'function {d[0]}(const S: AnsiString): Pointer;']),
                M({4: ('FX', 'TW'), 0x14: ('FS', 'Integer')}, f'function {sub}: Pointer;', f'begin Result := FX.FY.{d[0]}(FS); end;',
                  wfields={0x18: ('FY', 'TW')}, wmeths=[f'function {d[0]}(I: Integer): Pointer;'])]
    if k == '00573ADC':
        return [M({0x10: ('FX', 'TW')}, f'function {sub}: Integer;', 'begin if FX.FY <> nil then Result := FX.FY.FP else Result := 0; end;',
                  wfields={8: ('FY', 'TW'), 0x20: ('FP', 'Integer')})]
    if k == '0057C5B4':
        return [M({0x30: ('FA', 'TW'), 0x3c: ('FMode', 'Byte'), 0x44: ('FH', 'Integer')}, f'function {sub}: Integer;',
                  f'begin if FMode = 2 then Result := FA.{d[0]} else Result := FH; end;', wmeths=[f'function {d[0]}: Integer;'])]
    if k == '00599890':
        return [M({0x34: ('FCurrent', 'Integer')}, f'procedure {sub}(Value: Integer);', f'begin if (Value >= 0) and (Value < {d[0]}) then FCurrent := Value; end;',
                  meths=[f'function {d[0]}: Integer;'])]
    if k == '0057C630':
        return [M({0x30: ('FA', 'TW'), 0x34: ('FB', 'TW')}, f'procedure {sub}(Value: Integer);', f'begin FA.{d[0]}(Value); FB.{d[1]}(Value); end;',
                  wmeths=[f'procedure {d[0]}(Value: Integer);', f'procedure {d[1]}(Value: Integer);']),
                M({0x30: ('FA', 'TW'), 0x34: ('FB', 'TW')}, f'procedure {sub}(Value: SmallInt);', f'begin FA.{d[0]}(Value); FB.{d[1]}(Value); end;',
                  wmeths=[f'procedure {d[0]}(Value: SmallInt);', f'procedure {d[1]}(Value: SmallInt);'])]
    m = re.fullmatch(r'push ebx ; push esi ; push edi ; mov edi, edx ; mov ebx, eax ; mov eax, dword ptr \[ebx \+ (0x[0-9a-f]+)\] ; mov esi, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; test esi, esi ; je 0x[0-9a-f]+ ; lea eax, \[esi \+ (0x[0-9a-f]+)\] ; mov edx, edi ; call 0x405454 ; pop edi ; pop esi ; pop ebx ; ret', s)
    if m:
        a, b, f = (int(x, 16) for x in m.groups())
        wf = {b: ('FY', 'TW'), f: ('FS', 'AnsiString')} if b != f else None
        if wf:
            return [M({a: ('FX', 'TW')}, f'procedure {sub}(const Value: AnsiString);', "begin if FX.FY <> nil then FX.FY.FS := Value; end;", wfields=wf)]
    m = re.fullmatch(r'push ebx ; push esi ; push edi ; mov esi, edx ; mov ebx, eax ; mov eax, dword ptr \[ebx \+ (0x[0-9a-f]+)\] ; mov edi, dword ptr \[eax \+ (0x[0-9a-f]+)\] ; test edi, edi ; je 0x[0-9a-f]+ ; mov eax, esi ; mov edx, dword ptr \[edi \+ (0x[0-9a-f]+)\] ; call 0x405454 ; jmp 0x[0-9a-f]+ ; mov eax, esi ; call 0x405400 ; pop edi ; pop esi ; pop ebx ; ret', s)
    if m:
        a, b, f = (int(x, 16) for x in m.groups())
        if b != f:
            return [M({a: ('FX', 'TW')}, f'function {sub}: AnsiString;', "begin if FX.FY <> nil then Result := FX.FY.FS else Result := ''; end;",
                      wfields={b: ('FY', 'TW'), f: ('FS', 'AnsiString')})]
    if k == '005A4140':
        return [M({0xc: ('FX', 'TW'), 0x10: ('FName', 'AnsiString')}, f'procedure {sub}(const Value: AnsiString);', 'begin FName := Value; FX.FS := Value; end;',
                  wfields={0x50: ('FS', 'AnsiString')})]
    if k == '00573A88':
        return [M({}, f'procedure {sub}(Value: Boolean);', f'begin if {d[0]} <> nil then {d[0]}.{d[2]}(Value); end;',
                  meths=[f'function {d[0]}: TW;'], wmeths=[f'procedure {d[2]}(Value: Boolean);'])]
    if k == '007EB6A4':
        return [M({}, f'function {sub}: AnsiString;', f"begin if {d[0]} <> nil then Result := {d[0]}.FS else Result := ''; end;",
                  meths=[f'function {d[0]}: TW;'], wfields={0xc: ('FS', 'AnsiString')})]
    if k == '0081EA78':
        return [M({0xb4: ('FA', 'Integer'), 0xb8: ('FB', 'Integer'), 0x18c: ('FDirty', 'Boolean')}, f'procedure {sub}(Value: Integer);',
                  f'begin if Value < 128 then Value := 128; Value := {d[0]}(Value); FA := Value; FB := Value; FDirty := True; end;',
                  meths=[f'function {d[0]}(Value: Integer): Integer;']),
                M({0xb4: ('FA', 'Integer'), 0xb8: ('FB', 'Integer'), 0x18c: ('FDirty', 'Boolean')}, f'procedure {sub}(Value: Integer);',
                  f'var V: Integer;\nbegin if Value < 128 then Value := 128; V := {d[0]}(Value); FA := V; FB := V; FDirty := True; end;',
                  meths=[f'function {d[0]}(Value: Integer): Integer;'])]
    if re.fullmatch(r'cmp dword ptr \[eax \+ 0x[0-9a-f]+\], 0 ; setne al ; ret', s):
        return [M({o[0]: ('FX', 'Pointer')}, f'function {sub}: Boolean;', 'begin Result := FX <> nil; end;'),
                M({o[0]: ('FX', 'Integer')}, f'function {sub}: Boolean;', 'begin Result := FX <> 0; end;')]
    if re.fullmatch(r'test byte ptr \[eax \+ 0x[0-9a-f]+\], 1 ; setne al ; ret', s):
        return [M({o[0]: ('FS', 'TBits8')}, f'function {sub}: Boolean;', 'begin Result := 0 in FS; end;', types=B8),
                M({o[0]: ('FS', 'Byte')}, f'function {sub}: Boolean;', 'begin Result := (FS and 1) <> 0; end;')]
    if re.fullmatch(r'xor edx, edx ; mov dword ptr \[eax \+ 0x[0-9a-f]+\], edx ; ret', s):
        return [M({o[0]: ('FX', 'Pointer')}, f'procedure {sub};', 'begin FX := nil; end;'),
                M({o[0]: ('FX', 'Integer')}, f'procedure {sub};', 'begin FX := 0; end;')]
    if re.fullmatch(r'xor edx, edx ; mov dword ptr \[eax \+ 0x[0-9a-f]+\], edx ; xor edx, edx ; mov dword ptr \[eax \+ 0x[0-9a-f]+\], edx ; ret', s):
        return [M({o[0]: ('FA', 'Pointer'), o[1]: ('FB', 'Pointer')}, f'procedure {sub};', 'begin FA := nil; FB := nil; end;'),
                M({o[0]: ('FA', 'Integer'), o[1]: ('FB', 'Integer')}, f'procedure {sub};', 'begin FA := 0; FB := 0; end;')]
    if k == '00770E7C':
        return [M({o[0]: ('FB', 'Byte'), o[1]: ('FC', 'Integer')}, f'procedure {sub}(B: Byte; C: Integer);', 'begin FB := B; FC := C; end;')]
    if k == '007A93EC':
        return [M({o[0]: ('FB', 'Byte'), o[1]: ('FC', 'Integer')}, f'procedure {sub}(B: Byte);', 'begin FB := B; FC := -1; end;')]
    if k == '0059D064':
        return [M({o[0]: ('FV', 'Integer'), o[1]: ('FX', 'TW')}, f'procedure {sub}(V: Integer);', 'begin FV := V; FX.FY := V; end;', wfields={o[2]: ('FY', 'Integer')})]
    if k == '007764B8':
        return [M({o[0]: ('FA', 'Single'), o[1]: ('FB', 'Single')}, f'procedure {sub};', 'begin FA := -1; FB := 0; end;'),
                M({o[0]: ('FA', 'Single'), o[1]: ('FB', 'Integer')}, f'procedure {sub};', 'begin FA := -1; FB := 0; end;')]
    if k == '008519A0':
        return [M({}, f'procedure {sub}(var V: TV4);', 'begin V[0] := 0.5; V[1] := 0.5; V[2] := 0.5; V[3] := 0; end;', types=V4),
                P(f'procedure {sub}(A: Pointer; var V: TV4);', 'begin V[0] := 0.5; V[1] := 0.5; V[2] := 0.5; V[3] := 0; end;', types=V4)]
    if k == '0079ABC8':
        return [M({0x38: ('FX', 'TW'), 0x3c: ('FV', 'Integer')}, f'procedure {sub}(V: Integer);', 'begin FV := V; FX.FY := V; end;', wfields={0x64: ('FY', 'Integer')})]
    if k == '0080C9D8':
        return [M({8: ('FX', 'TW')}, f'procedure {sub}(V: TW);', 'begin FX := V; V.FO := Self; end;', wfields={0x24: ('FO', 'TObject')})]
    if re.fullmatch(r'xor edx, edx ; mov dl, byte ptr \[eax \+ 0x[0-9a-f]+\] ; imul edx, dword ptr \[eax \+ 0x[0-9a-f]+\] ; mov eax, edx ; ret', s):
        return [M({o[0]: ('FA', 'Byte'), o[1]: ('FB', 'Integer')}, f'function {sub}: Integer;', 'begin Result := FA * FB; end;')]
    if re.fullmatch(r'mov eax, dword ptr \[eax \+ 0x[0-9a-f]+\] ; mov eax, dword ptr \[eax \+ 0x[0-9a-f]+\] ; mov eax, dword ptr \[eax \+ edx\*4\] ; ret', s):
        return [M({o[0]: ('FX', 'TW')}, f'function {sub}(I: Integer): Pointer;', 'begin Result := FX.FL^[I]; end;', wfields={o[1]: ('FL', 'PTPA')}, types=PA)]
    if re.fullmatch(r'mov eax, dword ptr \[eax \+ 0x[0-9a-f]+\] ; mov eax, dword ptr \[eax \+ 0x[0-9a-f]+\] ; call 0x[0-9a-f]+ ; ret', s):
        return [M({o[0]: ('FX', 'TW')}, f'procedure {sub};', f'begin FX.FY.{d[0]}; end;', wfields={o[1]: ('FY', 'TW')}, wmeths=[f'procedure {d[0]};']),
                P(f'procedure {sub}(A: Pointer);', f'begin {d[0]}(TV(TV(A).FX).FY); end;', stubs=[f'procedure {d[0]}(P: Pointer);'])]
    if re.fullmatch(r'mov eax, dword ptr \[eax \+ 0x[0-9a-f]+\] ; mov eax, dword ptr \[eax \+ 0x[0-9a-f]+\] ; mov eax, dword ptr \[eax \+ 0x[0-9a-f]+\] ; call 0x[0-9a-f]+ ; ret', s):
        return [M({o[0]: ('FX', 'TW')}, f'procedure {sub};', f'begin FX.FY.FZ.{d[0]}; end;', wfields={o[1]: ('FY', 'TW'), o[2]: ('FZ', 'TW')}, wmeths=[f'procedure {d[0]};'])]
    if re.fullmatch(r'mov edx, dword ptr \[eax \+ 0x[0-9a-f]+\] ; call 0x[0-9a-f]+ ; ret', s):
        return [M({o[0]: ('FX', 'Pointer')}, f'procedure {sub};', f'begin {d[0]}(FX); end;', meths=[f'procedure {d[0]}(P: Pointer);']),
                M({o[0]: ('FX', 'Integer')}, f'procedure {sub};', f'begin {d[0]}(FX); end;', meths=[f'procedure {d[0]}(P: Integer);'])]
    if k == '008CF73C':
        return [M({}, f'procedure {sub}(B: TW);', f'begin {d[0]}(B.FX); end;', meths=[f'procedure {d[0]}(P: Pointer);'], wfields={0x30: ('FX', 'Pointer')})]
    if re.fullmatch(r'mov eax, edx ; call 0x[0-9a-f]+ ; ret', s):
        return [P(f'procedure {sub}(A, B: Pointer);', f'begin {d[0]}(B); end;', stubs=[f'procedure {d[0]}(P: Pointer);'])]
    if re.fullmatch(r'mov edx, ecx ; call 0x[0-9a-f]+ ; ret', s):
        return [P(f'procedure {sub}(A, B, C: Pointer);', f'begin {d[0]}(A, C); end;', stubs=[f'procedure {d[0]}(A, B: Pointer);'])]
    if re.fullmatch(r'mov cl, 1 ; call 0x[0-9a-f]+ ; ret', s):
        return [P(f'procedure {sub}(A, B: Pointer);', f'begin {d[0]}(A, B, True); end;', stubs=[f'procedure {d[0]}(A, B: Pointer; C: Boolean);'])]
    if re.fullmatch(r'xor edx, edx ; call 0x[0-9a-f]+ ; ret', s):
        return [P(f'procedure {sub}(A: Pointer);', f'begin {d[0]}(A, False); end;', stubs=[f'procedure {d[0]}(A: Pointer; B: Boolean);'])]
    if k == '007182A0':
        return [P(f'function {sub}: Boolean;', f'begin Result := {d[0]}.FB; end;', stubs=[f'function {d[0]}: TW;'], types=[cls({0xfa: ('FB', 'Boolean')}, [], 'TW')]),
                M({}, f'function {sub}: Boolean;', f'begin Result := {d[0]}.FB; end;', meths=[f'function {d[0]}: TW;'], wfields={0xfa: ('FB', 'Boolean')})]
    if k == '007182AC':
        return [P(f'procedure {sub};', f'begin {d[0]}.FB := False; end;', stubs=[f'function {d[0]}: TW;'], types=[cls({0xfa: ('FB', 'Boolean')}, [], 'TW')]),
                M({}, f'procedure {sub};', f'begin {d[0]}.FB := False; end;', meths=[f'function {d[0]}: TW;'], wfields={0xfa: ('FB', 'Boolean')})]
    m = re.fullmatch(r'push ebp ; mov ebp, esp ; (mov al, 1|xor eax, eax) ; pop ebp ; ret (4|8)', s)
    if m:
        val = 'True' if m[1].startswith('mov') else 'False'
        ival = '1' if val == 'True' else '0'
        if m[2] == '4':
            return [P(f'function {sub}(V: Single): Boolean;', f'begin Result := {val}; end;'),
                    P(f'function {sub}(V: Pointer): Boolean; stdcall;', f'begin Result := {val}; end;'),
                    P(f'function {sub}(V: Pointer): Integer; stdcall;', f'begin Result := {ival}; end;')]
        return [P(f'function {sub}(A, B: Pointer): Integer; stdcall;', f'begin Result := {ival}; end;'),
                P(f'function {sub}(A, B: Single): Boolean;', f'begin Result := {val}; end;')]
    if k == '0076DFA8':
        return [P(f'procedure {sub}(A, B, C: Pointer; D, E, F: Integer);', f'begin {d[0]}(A, B, C); end;', stubs=[f'procedure {d[0]}(A, B, C: Pointer);'])]
    if k == '0044B99C':
        return [P(f'function {sub}(A, B: Pointer): AnsiString;', "begin Result := ''; end;")]
    if k == '0051FB9C':
        return [P(f'function {sub}(A: Pointer): AnsiString;', "begin Result := ''; end;")]
    if k == '007CCA74':
        return [P(f'procedure {sub}(A: Pointer; V: Single);', f'begin {d[0]}(A, V); end;', stubs=[f'procedure {d[0]}(A: Pointer; V: Single);']),
                P(f'function {sub}(A: Pointer; V: Single): Pointer;', f'begin Result := {d[0]}(A, V); end;', stubs=[f'function {d[0]}(A: Pointer; V: Single): Pointer;'])]
    if re.fullmatch(r'push ebx ; mov ebx, eax ; mov eax, ebx ; call 0x[0-9a-f]+ ; dec eax ; pop ebx ; ret', s):
        return [M({}, f'function {sub}: Integer;', f'begin Result := {d[0]} - 1; end;', meths=[f'function {d[0]}: Integer;'])]
    if k == '0079AFAC':
        return [M({0xc: ('FA', 'array of Pointer')}, f'function {sub}: Integer;', 'begin Result := High(FA) + 1; end;')]
    if k == '008CEF54':
        return [M({0xc: ('FX', 'Integer')}, f'procedure {sub};', f'begin FX := {d[0]}; end;', meths=[f'function {d[0]}: Integer;']),
                M({0xc: ('FX', 'Pointer')}, f'procedure {sub};', f'begin FX := {d[0]}; end;', meths=[f'function {d[0]}: Pointer;'])]
    if k == '00567E24':
        return [M({0x14: ('FS', 'TBits8'), 0x15: ('FB', 'Boolean')}, f'procedure {sub};', 'begin if not FB then Include(FS, 1); end;', types=B8)]
    m = re.fullmatch(r'test dl, dl ; je 0x[0-9a-f]+ ; mov byte ptr \[eax \+ 0x[0-9a-f]+\], 1 ; ret ; mov byte ptr \[eax \+ 0x[0-9a-f]+\], 0 ; ret', s)
    if m:
        return [M({o[0]: ('FB', 'Boolean')}, f'procedure {sub}(V: Boolean);', 'begin if V then FB := True else FB := False; end;')]
    if re.fullmatch(r'test dl, dl ; je 0x[0-9a-f]+ ; call 0x[0-9a-f]+ ; ret ; call 0x[0-9a-f]+ ; ret', s):
        return [M({}, f'procedure {sub}(V: Boolean);', f'begin if V then {d[0]} else {d[1]}; end;', meths=[f'procedure {d[0]};', f'procedure {d[1]};'])]
    if re.fullmatch(r'cmp dword ptr \[eax \+ 0x[0-9a-f]+\], 0 ; je 0x[0-9a-f]+ ; mov al, byte ptr \[eax \+ 0x[0-9a-f]+\] ; ret ; xor eax, eax ; ret', s):
        return [M({o[0]: ('FX', 'Pointer'), o[1]: ('FB', 'Boolean')}, f'function {sub}: Boolean;', 'begin Result := (FX <> nil) and FB; end;'),
                M({o[0]: ('FX', 'Pointer'), o[1]: ('FB', 'Boolean')}, f'function {sub}: Boolean;', 'begin if FX <> nil then Result := FB else Result := False; end;')]
    if re.fullmatch(r'cmp byte ptr \[eax \+ 0x[0-9a-f]+\], 0 ; je 0x[0-9a-f]+ ; mov al, byte ptr \[eax \+ 0x[0-9a-f]+\] ; ret ; xor eax, eax ; ret', s):
        return [M({o[0]: ('FA', 'Boolean'), o[1]: ('FB', 'Boolean')}, f'function {sub}: Boolean;', 'begin Result := FA and FB; end;'),
                M({o[0]: ('FA', 'Boolean'), o[1]: ('FB', 'Boolean')}, f'function {sub}: Boolean;', 'begin if FA then Result := FB else Result := False; end;')]
    if re.fullmatch(r'cmp byte ptr \[eax \+ 0x[0-9a-f]+\], 0 ; je 0x[0-9a-f]+ ; mov byte ptr \[eax \+ 0x[0-9a-f]+\], 0 ; ret', s):
        return [M({o[0]: ('FA', 'Boolean'), o[1]: ('FB', 'Boolean')}, f'procedure {sub};', 'begin if FA then FB := False; end;')]
    if k == '00795E68':
        return [M({0xc8: ('FB', 'Byte')}, f'procedure {sub}(V: Byte);', 'begin if V <> FB then FB := V; end;'),
                M({0xc8: ('FB', 'Byte')}, f'procedure {sub}(V: Byte);', 'begin if FB <> V then FB := V; end;'),
                M({0xc8: ('FB', 'Boolean')}, f'procedure {sub}(V: Boolean);', 'begin if V <> FB then FB := V; end;')]
    if k == '007CFEBC':
        return [M({0x98: ('FX', 'TW'), 0xa0: ('FB', 'Boolean')}, f'procedure {sub}(V: Integer);', 'begin if FB then FX.FY := V; end;', wfields={0x78: ('FY', 'Integer')})]
    if k == '0078EB28':
        return [M({0x2d: ('FB', 'Boolean'), 0x30: ('FX', 'TW')}, f'procedure {sub};', f'begin if FB then FX.{d[0]}; end;', wmeths=[f'procedure {d[0]};'])]
    if k == '007C7170':
        return [M({0xa8: ('FX', 'Pointer')}, f'procedure {sub};', f'begin if FX <> nil then {d[0]}; end;', meths=[f'procedure {d[0]};'])]
    if k == '007CFD08':
        return [M({0x58: ('FX', 'TV'), 0xa0: ('FB', 'Boolean')}, f'procedure {sub};', f'begin if not FB then FX.{sub}; end;')]
    if k == '0078E4A0':
        return [M({0x38: ('FV', 'Integer')}, f'procedure {sub}(V: Integer);', 'begin if V > 0 then FV := V; end;')]
    if re.fullmatch(r'test edx, edx ; jl 0x[0-9a-f]+ ; mov dword ptr \[eax \+ 0x[0-9a-f]+\], edx ; ret', s):
        return [M({o[0]: ('FV', 'Integer')}, f'procedure {sub}(V: Integer);', 'begin if V >= 0 then FV := V; end;')]
    if k == '0057C9F4':
        return [M({0x30: ('FB', 'TW'), 0x34: ('FA', 'TW'), 0xb9: ('FC', 'Byte')}, f'procedure {sub}(V: Byte);', 'begin FA.FX := V; FB.FY := V; FC := V; end;',
                  wfields={0xe1: ('FY', 'Byte'), 0x20c: ('FX', 'Byte')}),
                M({0x30: ('FB', 'TW'), 0x34: ('FA', 'TW'), 0xb9: ('FC', 'Boolean')}, f'procedure {sub}(V: Boolean);', 'begin FA.FX := V; FB.FY := V; FC := V; end;',
                  wfields={0xe1: ('FY', 'Boolean'), 0x20c: ('FX', 'Boolean')})]
    if k == '005DC58C':
        return [M({0xc4: ('FX', 'TW'), 0xd3: ('FB', 'Boolean')}, f'procedure {sub}(V: Boolean);', 'begin FB := V; if not V then FX.FY := False; end;', wfields={0xa0: ('FY', 'Boolean')})]
    if k == '00568904':
        return [M({0xa0: ('FX', 'TW'), 0xb4: ('FB', 'Integer')}, f'procedure {sub};', 'begin if FX.FO = Self then FX.FZ := FB; end;', wfields={0x98: ('FO', 'TObject'), 0xf0: ('FZ', 'Integer')})]
    if k == '00717A64':
        return [M({0x1d0: ('FB', 'Byte')}, f'procedure {sub}(V: Byte);', f'begin FB := V; {d[0]}(V); end;', meths=[f'procedure {d[0]}(V: Byte);']),
                M({0x1d0: ('FB', 'Boolean')}, f'procedure {sub}(V: Boolean);', f'begin FB := V; {d[0]}(V); end;', meths=[f'procedure {d[0]}(V: Boolean);'])]
    if k == '0058DE3C':
        return [M({0xbc: ('FV', 'Integer'), 0xc4: ('FX', 'TW')}, f'procedure {sub}(V: Integer);', f'begin FV := V; FX.{d[0]}; end;', wmeths=[f'procedure {d[0]};'])]
    if k == '007C7CE4':
        return [M({0xa4: ('FX', 'TW')}, f'procedure {sub}(V: Integer);', f'begin FX.FY := V; {d[0]}; end;', meths=[f'procedure {d[0]};'], wfields={0xf4: ('FY', 'Integer')})]
    if k == '0081B8CC':
        return [M({0xe0: ('FX', 'TW')}, f'procedure {sub}(P: PTR);', f'begin FX.{d[0]}(@P^.F); end;', wmeths=[f'procedure {d[0]}(Q: Pointer);'], types=[REC])]
    if k == '008D1C5C':
        return [('d',)]
    if k == '00565E18':
        return [M({}, f'procedure {sub}(P: TW);', 'begin Dec(P.FR); if P.FR <= 0 then P.Free; end;', wfields={4: ('FR', 'Integer')}),
                P(f'procedure {sub}(A: Pointer; P: TW);', 'begin Dec(P.FR); if P.FR <= 0 then P.Free; end;', types=[cls({4: ('FR', 'Integer')}, [], 'TW')])]
    if re.fullmatch(r'push ebx ; xor ebx, ebx ; mov eax, dword ptr \[eax \+ 0x[0-9a-f]+\] ; call 0x[0-9a-f]+ ; mov eax, ebx ; pop ebx ; ret', s):
        return [M({o[0]: ('FX', 'TW')}, f'function {sub}: Boolean;', f'begin Result := False; FX.{d[0]}; end;', wmeths=[f'procedure {d[0]};']),
                M({o[0]: ('FX', 'TW')}, f'function {sub}: Integer;', f'begin Result := 0; FX.{d[0]}; end;', wmeths=[f'procedure {d[0]};'])]
    if k == '00705C3C':
        return [M({0xfc: ('FX', 'TObject')}, f'procedure {sub};', 'begin if FX <> nil then dep_00412B18(FX); end;', stubs=['procedure dep_00412B18(var Obj);'])]
    return []


def render(k, v):
    unit = 'GB' + k
    TV, TW = 'TV' + k, 'TW' + k
    sub = f'sub_{k}'
    if v[0] == 'dtor':
        _, offs, parent = v
        TP = 'TP' + k
        flds = ' '.join(f'F{o:X}: TObject;' for o in sorted(offs))
        pad, pos, parts = 0, 4, []
        for o in sorted(offs):
            if o > pos:
                parts.append(f'Pad{pad}: array[0..{o - pos - 1}] of Byte;'); pad += 1
            parts.append(f'F{o:X}: TObject;'); pos = o + 4
        frees = ' '.join(f'F{o:X}.Free;' for o in offs)
        text = chr(10).join([f'unit {unit};', 'interface', 'type', f'{TP} = class(TObject) destructor Destroy; override; end;',
                          f'{TV} = class({TP}) ' + ' '.join(parts) + ' destructor Destroy; override; end;', 'implementation',
                          f'destructor {TP}.Destroy;', 'begin end;', f'destructor {TV}.Destroy;', f'begin {frees} inherited Destroy; end;', 'end.', ''])
        return dict(text=text, symbol=f'{unit}.{TV}.Destroy', keep=f'@{TV}.Destroy', binds={f'{unit}.{TP}.Destroy': parent})
    if v[0] == 'd':
        text = '\n'.join([f'unit {unit};', 'interface', 'type', f'{TV} = class(TObject) destructor Destroy; override; end;',
                          'implementation', f'destructor {TV}.Destroy;', 'begin end;', 'end.', ''])
        return dict(text=text, symbol=f'{unit}.{TV}.Destroy', keep=f'@{TV}.Destroy')
    if v[0] == 'p':
        _, head, body, stubs, types = v
        head, body = head.replace('TW', TW), body.replace('TW', TW).replace('TV', TV)
        types = [x.replace('TW', TW) for x in types]
        if 'TV(' in body:
            types.append(f'{TV} = class(TObject) Pad: array[0..3] of Byte; FX: {TV}; end;')
        stubs = [x.replace('TW', TW) for x in stubs]
        lines = [f'unit {unit};', 'interface'] + (['type'] + types if types else []) + [head] + stubs + ['implementation']
        for x in stubs:
            lines += [x, body_for(x)]
        lines += [head, body, 'end.', '']
        return dict(text='\n'.join(lines), symbol=f'{unit}.{sub}', keep=f'@{sub}')
    _, fields, head, body, meths, wfields, wmeths, stubs, types = v
    rep = lambda x: x.replace('TW', TW).replace('TV', TV)
    fields = {o: (n_, rep(t_)) for o, (n_, t_) in fields.items()}
    classes = []
    if wfields is not None or wmeths:
        classes.append(cls({o: (n_, rep(t_)) for o, (n_, t_) in (wfields or {}).items()}, [rep(x) for x in wmeths], TW))
    classes.insert(0, cls(fields, [rep(x) for x in meths] + [rep(head)], TV))
    fwd = [f'{TV} = class;'] + ([f'{TW} = class;'] if len(classes) > 1 else [])
    stubs = [rep(x) for x in stubs]
    lines = [f'unit {unit};', 'interface', 'type'] + types + fwd + classes + stubs + ['implementation']
    for x in stubs:
        lines += [x, body_for(x)]
    for x in meths:
        x = rep(x)
        lines += [re.sub(r'^(function|procedure) ', rf'\1 {TV}.', x), body_for(x)]
    for x in wmeths:
        x = rep(x)
        lines += [re.sub(r'^(function|procedure) ', rf'\1 {TW}.', x), body_for(x)]
    lines += [re.sub(r'^(function|procedure) ', rf'\1 {TV}.', rep(head)), rep(body), 'end.', '']
    return dict(text='\n'.join(lines), symbol=f'{unit}.{TV}.{sub}', keep=f'@{TV}.{sub}')


out = []
TAKEN = {x['key'] for x in json.loads((HERE / 'gen.json').read_bytes())} - set(json.loads((HERE / 'fail1.json').read_bytes())) | {x['key'] for x in json.loads((HERE / 'final.json').read_bytes())} | {x['key'] for x in json.loads((HERE / 'final3.json').read_bytes())} | {x['key'] for x in json.loads((HERE / 'final4.json').read_bytes())} | {x['key'] for x in json.loads((HERE / 'final5.json').read_bytes())} | {x['key'] for x in json.loads((HERE / 'final6.json').read_bytes())}
for k, c in C.items():
    if k in TAKEN or k in DONE:
        continue
    vs = variants(k, c['asm'])
    if R < len(vs):
        out.append(dict(va=c['va'], key=k, size=c['size'], name=c['name'], unit='GB' + k, **render(k, vs[R])))
print(len(out), sum(o['size'] for o in out))
(HERE / f'r{R}.json').write_text(json.dumps(out, indent=0))
