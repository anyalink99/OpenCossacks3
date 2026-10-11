"""Recorded agent refinements, limited to two feedback rounds on frozen inputs."""
import json
from pathlib import Path
from propose import make, TYPES

HERE = Path(__file__).parent
original = {r['name']: r for r in json.loads((HERE/'round1-submissions.json').read_text())}


def second_round():
    out = []
    def add(va, sig, body, locals='', types=''):
        item = make('sub_'+va, sig, body, locals)
        if types:
            item['source'] = item['source'].replace(TYPES, TYPES + types + '\n')
        out.append(item)
    add('004EB578', 'function @(A: Pointer; B: Cardinal): Cardinal',
        'Result := PR(A)^.Values[B and $7F];', types='TR = record Pad: array[0..47] of Byte; Values: TUInts; end; PR = ^TR;')
    add('0051B298', 'procedure @(var A: TBytes)', 'A[0] := 0; A[1] := 0;')
    add('005F9B88', 'function @(A, B: Byte): Integer', 'Result := Ord((A and B) <> 0);')
    add('004CB6C4', 'procedure @(var A: TBytes; B: Byte)', 'if B <> A[108] then A[108] := B;')
    add('004F89E0', 'procedure @(var A: TInts; B: Integer)', 'if B <> A[3] then A[3] := B;')
    add('004CFEE0', 'procedure @(var A: TInts)', 'if A[13] >= 1 then Dec(A[13]);')
    add('0070716C', 'function @(A: Pointer; B, C: Integer): Integer', 'if B = C then Result := 0 else Result := B;')
    add('008460BC', 'procedure @(var A: TInts; B: Integer)', 'if A[1] = 0 then A[24] := B;')
    add('008A6C8C', 'procedure @(var A: TInts)', 'if A[5] > 0 then Dec(A[5]);')
    add('00707178', 'function @(A: Pointer; B, C: Integer): Integer', 'if B = C then Result := C - 1 else Result := C;')
    add('007D75C8', 'function @(A: Pointer; B: Cardinal): Pointer', 'Result := A; C := PP(A)^[22]; if C <> nil then PU(C)^[22] := B;', 'var C: Pointer;')
    add('007D75D4', 'function @(A: Pointer; B: Byte): Pointer', 'Result := A; C := PP(A)^[22]; if C <> nil then PB(C)^[92] := B;', 'var C: Pointer;')
    add('008A7A38', 'procedure @(var A: TWords; B: Word)', 'if B <> A[10] then A[10] := B;')
    add('0051B28C', 'function @(A: Integer): Integer', 'if (A < 0) or (A > 7) then A := 0; Result := A;')
    add('0089A218', 'function @(A: Integer): Integer', 'B := 1; while B < A do B := B + B; Result := B;', 'var B: Integer;')
    add('0054B434', 'function @(A: Pointer; B: Word): Pointer', 'A := PP(A)^[1]; if A <> nil then repeat if B = PW(A)^[0] then Break; A := PP(A)^[4]; until A = nil; Result := A;')
    add('0088F8DC', 'procedure @(var A: TR)', 'I := 0; repeat A.Values[I] := -1; Inc(I); until I = 8;', 'var I: Integer;', 'TR = record Pad: array[0..143] of Byte; Values: TInts; end;')
    add('007452B8', 'function @(A: Pointer; B: PCardinal): PCardinal', 'Result := B; I := 3; repeat Result^ := $469C4000; Inc(Result); Dec(I); until I = 0;', 'var I: Integer;')
    add('008D3948', 'procedure @(A, B: PWord; C: Integer)', 'if C > 0 then repeat A^ := B^; Inc(B); Inc(A); Dec(C); until C = 0;')
    item = original['sub_004D5524'].copy()
    item['source'] = item['source'].replace('procedure sub_004D5524(A: Pointer);', 'function sub_004D5524(A: Pointer): Double;').replace('  dep_004D2F20(A);', '  dep_004D2F20(A); Result := 0;')
    # A hypothesis for the unexplained stack slot; intentionally subject to the same gate.
    out.append(item)
    return out


if __name__ == '__main__':
    path = HERE/'round2-submissions.json'
    if path.exists():
        raise SystemExit('Do not overwrite recorded proposals')
    path.write_text(json.dumps(second_round(), indent=2) + '\n', encoding='utf-8')
