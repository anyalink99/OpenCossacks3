"""Final bounded feedback round; no changes to the acceptance checker."""
import json
from pathlib import Path
from propose import make, TYPES

HERE = Path(__file__).parent
items = []


def add(va, sig, body, locals='', types=''):
    item = make('sub_'+va, sig, body, locals)
    if types:
        item['source'] = item['source'].replace(TYPES, TYPES + types + '\n')
    items.append(item)


add('005F9B88', 'function @(A, B: Byte): Integer', 'Result := Ord(ByteBool(A and B));')
add('007D75C8', 'procedure @(var A: TPtrs; B: Cardinal; C: Pointer)', 'C := A[22]; if C <> nil then PU(C)^[22] := B;')
add('007D75D4', 'procedure @(var A: TPtrs; B: Byte; C: Pointer)', 'C := A[22]; if C <> nil then PB(C)^[92] := B;')
add('0054B434', 'function @(A: Pointer; B: Word): Pointer', 'Result := PP(A)^[1]; if Result <> nil then repeat if B = PW(Result)^[0] then Exit; Result := PP(Result)^[4]; until Result = nil;')
add('007452B8', 'procedure @(A: Pointer; var B: TVector)', 'for I := 0 to 2 do B[I] := 20000.0;', 'var I: Integer;', 'TVector = array[0..2] of Single;')
add('008D3948', 'procedure @(A, B: PWord; C: Integer)', 'for I := C downto 1 do begin A^ := B^; Inc(B); Inc(A); end;', 'var I: Integer;')
add('004D5524', 'function @(A: Pointer): Cardinal', 'Result := dep_004D2F20(A);')
items[-1]['dependencies'] = [dict(name='dep_004D2F20', va=0x004D2F20)]
items[-1]['source'] = items[-1]['source'].replace('implementation', 'function dep_004D2F20(A: Pointer): Cardinal;\nimplementation\nfunction dep_004D2F20(A: Pointer): Cardinal; begin Result := 0; end;')

# Ghidra resolves the target as the glGenLists import wrapper. Correct the ABI
# hypothesis even though the first round's more generic stub happened to match.
item = make('sub_004C084C', 'function @: Cardinal', 'Result := dep_004AFD0C(1);',
    dependencies=[dict(name='dep_004AFD0C', va=0x004AFD0C,
                      declaration='function dep_004AFD0C(Count: Integer): Cardinal; stdcall;')],
    stubs='function dep_004AFD0C(Count: Integer): Cardinal; stdcall; begin Result := 0; end;')
items.append(item)

if __name__ == '__main__':
    path = HERE/'round3-submissions.json'
    if path.exists():
        raise SystemExit('Do not overwrite recorded proposals')
    path.write_text(json.dumps(items, indent=2) + '\n', encoding='utf-8')
