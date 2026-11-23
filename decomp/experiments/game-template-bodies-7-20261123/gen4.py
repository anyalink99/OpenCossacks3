"""Round 3: hand-written variants for short singleton shapes. Writes r{ROUND}.json for prove.py."""
import json, re, sys
from pathlib import Path
HERE = Path(__file__).parent
R = int(sys.argv[1])
C = {('%08X' % c['va']): c for c in json.loads((HERE / 'cands.json').read_bytes())}
DONE = set()
if sys.argv[2:] != ['all']:
    import glob
    for f in glob.glob(str(HERE / 'proved-4r*.json')):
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
    # ---- round 4 ----
    if re.fullmatch(r'push ebx ; mov ebx, eax ; cmp dword ptr \[ebx \+ 0x[0-9a-f]+\], 0 ; je 0x[0-9a-f]+ ; mov cl, \d+ ; mov edx, dword ptr \[ebx \+ 0x[0-9a-f]+\] ; mov eax, ebx ; call 0x[0-9a-f]+ ; pop ebx ; ret', s) and o[0] == o[1]:
        c_ = int(re.search(r'mov cl, (\d+)', s)[1])
        return [M({o[0]: ('FX', 'Pointer')}, f'procedure {sub};', f'begin if FX <> nil then {d[0]}(FX, {c_}); end;', meths=[f'procedure {d[0]}(P: Pointer; K: Byte);']),
                M({o[0]: ('FX', 'Pointer')}, f'procedure {sub};', f'begin if Assigned(FX) then {d[0]}(FX, {c_}); end;', meths=[f'procedure {d[0]}(P: Pointer; K: Byte);']),
                M({o[0]: ('FX', 'TObject')}, f'procedure {sub};', f'begin if Assigned(FX) then {d[0]}(FX, {c_}); end;', meths=[f'procedure {d[0]}(P: TObject; K: Byte);'])]
    m = re.fullmatch(r'push ebx ; mov ebx, eax ; test dl, dl ; je 0x[0-9a-f]+ ; or byte ptr \[ebx \+ (0x[0-9a-f]+)\], (\d+) ; pop ebx ; ret ; and byte ptr \[ebx \+ 0x[0-9a-f]+\], 0x[0-9a-f]+ ; pop ebx ; ret', s)
    if m:
        bit = int(m[2]).bit_length() - 1
        return [M({int(m[1], 16): ('FS', 'TBits8')}, f'procedure {sub}(V: Boolean);', f'begin if V then Include(FS, {bit}) else Exclude(FS, {bit}); end;', types=B8),
                M({int(m[1], 16): ('FS', 'TBits8')}, f'procedure {sub}(V: Boolean);', f'begin if V then FS := FS + [{bit}] else FS := FS - [{bit}]; end;', types=B8)]
    if re.fullmatch(r'push ebx ; mov ebx, eax ; xor edx, edx ; mov eax, ebx ; call 0x[0-9a-f]+ ; xor edx, edx ; mov eax, ebx ; call 0x[0-9a-f]+ ; pop ebx ; ret', s):
        return [M({}, f'procedure {sub};', f'begin {d[0]}(nil); {d[1]}(nil); end;', meths=[f'procedure {d[0]}(P: Pointer);', f'procedure {d[1]}(P: Pointer);']),
                M({}, f'procedure {sub};', f'begin {d[0]}(False); {d[1]}(False); end;', meths=[f'procedure {d[0]}(P: Boolean);', f'procedure {d[1]}(P: Boolean);'])]
    if re.fullmatch(r'push ebx ; mov ebx, eax ; mov eax, ebx ; call 0x[0-9a-f]+ ; mov edx, eax ; mov cl, 1 ; mov eax, ebx ; call 0x[0-9a-f]+ ; pop ebx ; ret', s):
        return [M({}, f'procedure {sub};', f'begin {d[1]}({d[0]}, True); end;', meths=[f'function {d[0]}: Pointer;', f'procedure {d[1]}(P: Pointer; B: Boolean);'])]
    m = re.fullmatch(r'push ebx ; mov ebx, eax ; mov dl, (\d+) ; mov eax, dword ptr \[ebx \+ (0x[0-9a-f]+)\] ; call 0x[0-9a-f]+ ; mov dl, (\d+) ; mov eax, dword ptr \[ebx \+ 0x[0-9a-f]+\] ; call 0x[0-9a-f]+ ; pop ebx ; ret', s)
    if m:
        return [M({int(m[2], 16): ('FX', 'TW')}, f'procedure {sub};', f'begin FX.{d[0]}({m[1]}); FX.{d[1]}({m[3]}); end;', wmeths=[f'procedure {d[0]}(K: Byte);', f'procedure {d[1]}(K: Byte);'])]
    if re.fullmatch(r'push ebx ; mov ebx, eax ; cmp byte ptr \[ebx \+ 0x[0-9a-f]+\], 0 ; je 0x[0-9a-f]+ ; mov eax, ebx ; call 0x[0-9a-f]+ ; mov eax, ebx ; call 0x[0-9a-f]+ ; pop ebx ; ret', s):
        return [M({o[0]: ('FB', 'Boolean')}, f'procedure {sub};', f'begin if FB then begin {d[0]}; {d[1]}; end; end;', meths=[f'procedure {d[0]};', f'procedure {d[1]};'])]
    if k == '0078F670':
        return [M({0x24: ('FX', 'TW')}, f'procedure {sub};', f'begin FX.FO := Self; {d[0]}; FX.{d[1]}; end;', meths=[f'procedure {d[0]};'], wfields={0x10: ('FO', 'TObject')}, wmeths=[f'procedure {d[1]};'])]
    if k == '007AD7E0':
        return [M({0x334: ('FX', 'TW')}, f'procedure {sub};', f'begin FX.{d[0]}; {d[1]}; {d[2]}; end;', meths=[f'procedure {d[1]};', f'procedure {d[2]};'], wmeths=[f'procedure {d[0]};'])]
    if k == '00764AC8':
        return [M({0xa0: ('FA', 'TW'), 0xa4: ('FB', 'TW'), 0xa8: ('FC', 'TW')}, f'procedure {sub};', f'begin FA.{d[0]}; FB.{d[0]}; FC.{d[0]}; end;', wmeths=[f'procedure {d[0]};'])]
    if k == '00705D10':
        return [M({0xa8: ('FX', 'TObject'), 0xac: ('FY', 'Pointer')}, f'procedure {sub};', 'begin if FX <> nil then begin dep_00412B18(FX); FY := nil; end; end;', stubs=['procedure dep_00412B18(var Obj);']),
                M({0xa8: ('FX', 'TObject'), 0xac: ('FY', 'Integer')}, f'procedure {sub};', 'begin if FX <> nil then begin dep_00412B18(FX); FY := 0; end; end;', stubs=['procedure dep_00412B18(var Obj);'])]
    if k == '0085AF08':
        return [M({0x90: ('FX', 'TW')}, f'function {sub}: Integer;', f'begin if FX <> nil then FX.{d[0]}; FX := nil; Result := 0; end;', wmeths=[f'procedure {d[0]};']),
                M({0x90: ('FX', 'TW')}, f'function {sub}: Pointer;', f'begin if FX <> nil then FX.{d[0]}; FX := nil; Result := nil; end;', wmeths=[f'procedure {d[0]};'])]
    if k == '00618C1C':
        return [M({0xc: ('FC', 'Pointer'), 0x1c: ('FB', 'Boolean')}, f'procedure {sub}(P: Pointer);', f'begin {d[0]}; FC := P; FB := True; end;', meths=[f'procedure {d[0]};'])]
    if k == '0057DC54':
        return [M({8: ('FS', 'AnsiString'), 0x20: ('FX', 'Integer')}, f'procedure {sub}(const S: AnsiString);', 'begin FS := S; FX := 0; end;'),
                M({8: ('FS', 'AnsiString'), 0x20: ('FX', 'Pointer')}, f'procedure {sub}(const S: AnsiString);', 'begin FS := S; FX := nil; end;')]
    if k == '0078F880':
        return [M({0x34: ('FX', 'Pointer')}, f'procedure {sub}(P: Pointer);', f'begin if P <> FX then begin {d[0]}; FX := P; end; end;', meths=[f'procedure {d[0]};']),
                M({0x34: ('FX', 'Integer')}, f'procedure {sub}(P: Integer);', f'begin if P <> FX then begin {d[0]}; FX := P; end; end;', meths=[f'procedure {d[0]};'])]
    if k == '00849500':
        return [M({}, f'function {sub}(P: TW): Boolean;', f'begin Result := {d[0]}(P.FC) <> nil; end;', meths=[f'function {d[0]}(X: Pointer): Pointer;'], wfields={0xc: ('FC', 'Pointer')})]
    if k == '007EB718':
        return [M({}, f'procedure {sub}(P: Pointer);', f'begin {d[1]}({d[0]}(P)); end;', meths=[f'procedure {d[1]}(X: Pointer);'], stubs=[f'function {d[0]}(P: Pointer): Pointer;'])]
    if k == '0081C014':
        return [M({0xa0: ('FB', 'Boolean')}, f'function {sub}: Boolean;', f'begin if {d[0]} then Result := FB else Result := False; end;', meths=[f'function {d[0]}: Boolean;']),
                M({0xa0: ('FB', 'Boolean')}, f'function {sub}: Boolean;', f'begin Result := {d[0]} and FB; end;', meths=[f'function {d[0]}: Boolean;'])]
    if k == '00770FD4':
        return [M({0x394: ('FL', 'TW')}, f'function {sub}(P: Pointer): Boolean;', f'begin Result := FL.{d[0]}(P) >= 0; end;', wmeths=[f'function {d[0]}(P: Pointer): Integer;'])]
    if k == '0078FA0C':
        return [M({}, f'procedure {sub}(P: Pointer);', f'begin {d[0]}.{d[1]}(P); end;', meths=[f'function {d[0]}: TW;'], wmeths=[f'procedure {d[1]}(P: Pointer);'])]
    if k == '00597F2C':
        return [M({}, f'function {sub}: Integer;', f'begin if {d[0]} > 0 then Result := -1 else Result := 0; end;', meths=[f'function {d[0]}: Integer;']),
                M({}, f'function {sub}: Integer;', f'begin if {d[0]} <= 0 then Result := 0 else Result := -1; end;', meths=[f'function {d[0]}: Integer;'])]
    if k == '00730DC4':
        return [M({0xc: ('FC', 'Integer'), 0x1c: ('FS', 'Integer')}, f'procedure {sub};', f'var I: Integer;\nbegin I := {d[0]}; if (I >= 0) and (I < FC) then FS := I; end;', meths=[f'function {d[0]}: Integer;'])]
    if k == '005FB194':
        return [P(f'procedure {sub}(A, B, C: Pointer); stdcall;', f'begin {d[1]}({d[0]}(C), A, B); end;', stubs=[f'function {d[0]}(P: Pointer): Pointer; stdcall;', f'procedure {d[1]}(P, A, B: Pointer);'])]
    if k == '006FB060':
        return [P(f'procedure {sub}(V: Byte); stdcall;', f'begin if {d[0]} <> nil then {d[0]}.FB := V; end;', stubs=[f'function {d[0]}: TW;'], types=[cls({0x2c0: ('FB', 'Byte')}, [], 'TW')]),
                P(f'procedure {sub}(V: Boolean); stdcall;', f'begin if {d[0]} <> nil then {d[0]}.FB := V; end;', stubs=[f'function {d[0]}: TW;'], types=[cls({0x2c0: ('FB', 'Boolean')}, [], 'TW')])]
    if k in ('0076F8FC', '0076F9FC'):
        return [M({0x2b0: ('FX', 'Pointer')}, f'procedure {sub}(V: Single);', f'begin {d[0]}(FX, V); end;', stubs=[f'procedure {d[0]}(P: Pointer; V: Single); stdcall;'])]
    if k == '007CD1E0':
        return [M({0xa4: ('FX', 'TW')}, f'procedure {sub}(A, B: Single);', f'begin FX.{d[0]}(A, B); end;', wmeths=[f'procedure {d[0]}(A, B: Single);'])]
    if k == '007CDAF8':
        return [M({0x98: ('FX', 'TW'), 0xa0: ('FB', 'Boolean'), 0x168: ('FA', 'Integer'), 0x16c: ('FC', 'Integer')}, f'procedure {sub}(V: Single);',
                  f'begin FA := -1; FC := -1; if FB then FX.{d[0]}(V); end;', wmeths=[f'procedure {d[0]}(V: Single);'])]
    if k == '0074B74C':
        return [M({0x14: ('FA', 'Integer'), 0x20: ('FB', 'Integer')}, f'procedure {sub}(P: Pointer);', f'begin {d[0]}(FA, FB, P); end;', stubs=[f'procedure {d[0]}(var A, B; P: Pointer);']),
                M({0x14: ('FA', 'Integer'), 0x20: ('FB', 'Integer')}, f'function {sub}(P: Pointer): TObject;', f'begin Result := TObject({d[0]}(FA, FB, P)); end;', stubs=[f'function {d[0]}(var A, B; P: Pointer): Pointer;'])]
    if k == '007B4F3C':
        return [M({0xf8: ('FA', 'Integer')}, f'procedure {sub}(P: Pointer);', f'begin {d[0]}(FA, P, -1.5707963705062866); end;', stubs=[f'procedure {d[0]}(var A; P: Pointer; S: Single);']),
                M({0xf8: ('FA', 'Integer')}, f'function {sub}(P: Pointer): TObject;', f'begin Result := TObject({d[0]}(FA, P, -1.5707963705062866)); end;', stubs=[f'function {d[0]}(var A; P: Pointer; S: Single): Pointer;'])]
    return []


def render(k, v):
    unit = 'GB' + k
    TV, TW = 'TV' + k, 'TW' + k
    sub = f'sub_{k}'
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
TAKEN = {x['key'] for x in json.loads((HERE / 'gen.json').read_bytes())} | {x['key'] for x in json.loads((HERE / 'final.json').read_bytes())} | {x['key'] for x in json.loads((HERE / 'final3.json').read_bytes())}
for k, c in C.items():
    if k in TAKEN or k in DONE:
        continue
    vs = variants(k, c['asm'])
    if R < len(vs):
        out.append(dict(va=c['va'], key=k, size=c['size'], name=c['name'], unit='GB' + k, **render(k, vs[R])))
print(len(out), sum(o['size'] for o in out))
(HERE / f'r{R}.json').write_text(json.dumps(out, indent=0))
