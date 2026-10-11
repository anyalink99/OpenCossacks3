"""Agent-authored Pascal hypotheses from frozen Ghidra + native evidence.

These are source hypotheses, not an automated C-to-Pascal decompiler. No ASM,
native byte arrays, or original code injection is used. Stub bodies only give
the compiler a calling convention; the checker binds their call sites separately.
"""
import json
from pathlib import Path

TYPES = '''type
  TBytes = array[0..4095] of Byte; PB = ^TBytes;
  TWords = array[0..2047] of Word; PW = ^TWords;
  TInts = array[0..1023] of Integer; PI = ^TInts;
  TUInts = array[0..1023] of Cardinal; PU = ^TUInts;
  TPtrs = array[0..1023] of Pointer; PP = ^TPtrs;
  TField6 = packed record Pad: array[0..5] of Byte; Value: Cardinal; end;
  PField6 = ^TField6;
'''


def make(name, signature, body, locals='', dependencies=(), stubs=''):
    decl = signature.replace('@', name) + ';'
    return dict(name=name, dependencies=list(dependencies), source=
        'unit PilotUnit;\ninterface\n' + TYPES + decl + '\n' +
        '\n'.join(d['declaration'] for d in dependencies) + '\nimplementation\n' +
        stubs + '\n' + decl + '\n' + locals + '\nbegin\n  ' + body + '\nend;\nend.\n')


def proposals():
    out = []
    def add(hexva, sig, body, **kw):
        out.append(make('sub_'+hexva, sig, body, **kw))
    add('004C00DC', 'function @(A: Pointer): Boolean', 'Result := PI(A)^[11] > 0;')
    add('004C9DE8', 'function @(A: Pointer): Boolean', 'Result := (PB(A)^[60] and $10) <> 0;')
    add('004CAC98', 'function @(A: Pointer): Boolean', 'Result := PI(A)^[26] <> 0;')
    add('004EB578', 'function @(A: Pointer; B: Cardinal): Cardinal', 'Result := PU(A)^[12 + (B and $7F)];')
    add('004ED284', 'function @(A: Pointer): Boolean', 'Result := PB(A)^[32] > 1;')
    add('0051B298', 'procedure @(A: Pointer)', 'PB(A)^[0] := 0; PB(A)^[1] := 0;')
    add('0055602C', 'function @(A: Pointer; B: Integer): Word', 'Result := PW(PP(A)^[8])^[B];')
    add('005F9B88', 'function @(A, B: Byte): Boolean', 'Result := (A and B) <> 0;')
    add('006ECC04', 'function @(A: Pointer): Byte', 'Result := PB(A)^[6] shr 4;')
    add('007175B8', 'function @(A: Pointer): Boolean', 'Result := PB(A)^[116] = 1;')
    add('0078E498', 'procedure @(A: Pointer; B: Integer)', 'if B > 0 then PI(A)^[13] := B;')
    add('00820B8C', 'procedure @(A: Pointer; B: Integer)', 'if B >= 0 then PI(A)^[12] := B;')
    add('004CB6C4', 'procedure @(A: Pointer; B: Byte)', 'if B <> PB(A)^[108] then PB(A)^[108] := B;')
    add('004F89E0', 'procedure @(A: Pointer; B: Integer)', 'if B <> PI(A)^[3] then PI(A)^[3] := B;')
    add('007FFEBC', 'function @(A: Pointer; B: Integer): Boolean', 'Result := False; if B <> 0 then Result := True;')
    add('008DCD48', 'function @(A: Word): AnsiChar', "if A > 255 then Result := '*' else Result := AnsiChar(A);")
    add('004CFEE0', 'procedure @(A: Pointer)', 'if PI(A)^[13] >= 1 then Dec(PI(A)^[13]);')
    add('0050FC1C', 'function @(A: Byte): Boolean', 'if A <> 0 then Result := True else Result := False;')
    add('0050FC28', 'function @(A: Byte): Boolean', 'if A = 0 then Result := True else Result := False;')
    add('0070716C', 'function @(A: Pointer; B, C: Integer): Integer', 'if C = B then Result := 0 else Result := B;')
    add('008460BC', 'procedure @(A: Pointer; B: Integer)', 'if PI(A)^[1] = 0 then PI(A)^[24] := B;')
    add('008A6C8C', 'procedure @(A: Pointer)', 'if PI(A)^[5] > 0 then Dec(PI(A)^[5]);')
    add('005B3E08', 'procedure @(A: Pointer; B: Cardinal)', 'A := PP(A)^[2]; if A <> nil then PField6(A)^.Value := B;')
    add('00707178', 'function @(A: Pointer; B, C: Integer): Integer', 'if C = B then Result := C - 1 else Result := C;')
    add('007D75C8', 'procedure @(A: Pointer; B: Cardinal)', 'C := PP(A)^[22]; if C <> nil then PU(C)^[22] := B;', locals='var C: Pointer;')
    add('007D75D4', 'procedure @(A: Pointer; B: Byte)', 'C := PP(A)^[22]; if C <> nil then PB(C)^[92] := B;', locals='var C: Pointer;')
    add('008A7A38', 'procedure @(A: Pointer; B: Word)', 'if B <> PW(A)^[10] then PW(A)^[10] := B;')
    add('004B0160', 'function @(A: AnsiChar): Boolean', "if A in ['0'..'9'] then Result := True else Result := False;")
    add('0051B28C', 'function @(A: Integer): Integer', 'Result := A; if (A < 0) or (A > 7) then Result := 0;')
    add('008712BC', 'function @(A: Pointer): Boolean', 'if PI(A)^[16] <> 0 then Result := True else Result := False;')
    add('0089A218', 'function @(A: Integer): Integer', 'B := 1; while A > B do B := B + B; Result := B;', locals='var B: Integer;')
    add('0054B434', 'function @(A: Pointer; B: Word): Pointer', 'A := PP(A)^[1]; while (A <> nil) and (PW(A)^[0] <> B) do A := PP(A)^[4]; Result := A;')
    add('0088F8DC', 'procedure @(A: Pointer)', 'I := 0; repeat PI(A)^[36 + I] := -1; Inc(I); until I = 8;', locals='var I: Integer;')
    add('007452B8', 'procedure @(A: Pointer; B: PCardinal)', 'for I := 2 downto 0 do begin B^ := $469C4000; Inc(B); end;', locals='var I: Integer;')
    add('008D3948', 'procedure @(A, B: PWord; C: Integer)', 'while C > 0 do begin A^ := B^; Inc(B); Inc(A); Dec(C); end;')
    def call(va, sig, body, target, declaration, implementation, locals=''):
        name = 'dep_' + target
        decl = declaration.replace('@', name) + ';'
        add(va, sig, body.replace('@', name), locals=locals,
            dependencies=[dict(name=name, va=int(target, 16), declaration=decl)],
            stubs=decl + '\nbegin ' + implementation + ' end;\n')
    call('004C084C', 'procedure @(A, B, C: Cardinal)', '@(A, B, C, 1);',
         '004AFD0C', 'procedure @(A, B, C, D: Cardinal)', '')
    call('004D5524', 'procedure @(A: Pointer)', '@(A);',
         '004D2F20', 'procedure @(A: Pointer)', '')
    call('00516594', 'procedure @(A, B: Cardinal)', '@(A, B, 0);',
         '00515C80', 'procedure @(A, B, C: Cardinal)', '')
    call('0057A978', 'procedure @(A, B: Integer)', '@(A, B);',
         '00408D74', 'procedure @(A, B: Integer); stdcall', '')
    call('005AD258', 'procedure @(A: Pointer)', '@(A, True);',
         '005AD05C', 'procedure @(A: Pointer; B: Boolean)', '')
    return out


if __name__ == '__main__':
    path = Path(__file__).with_name('round1-submissions.json')
    if path.exists():
        raise SystemExit('Do not overwrite recorded proposals')
    path.write_text(json.dumps(proposals(), indent=2) + '\n', encoding='utf-8')
    print(path)
