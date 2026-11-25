unit GB006BC288;
interface
type
TW3 = class(TObject)
  procedure dep_005167D8(A: Byte; P: Pointer; B: Byte);
end;
TW2 = class(TObject)
  Pad0: array[0..$88-5] of Byte;
  F88: TObject;
end;
TW1 = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TW2;
end;
function dep_00705944: TW1;
function dep_008351CC(O: TObject): TW3;
function dep_0040BE30(S1: Pointer; const S2: AnsiString): Boolean;
procedure sub_006BC288(A1, A2, A3: Integer; B: Byte; const S: AnsiString);
implementation
procedure TW3.dep_005167D8(A: Byte; P: Pointer; B: Byte); begin end;
function dep_00705944: TW1; begin Result := nil; end;
function dep_008351CC(O: TObject): TW3; begin Result := nil; end;
function dep_0040BE30(S1: Pointer; const S2: AnsiString): Boolean; begin Result := False; end;
procedure sub_006BC288(A1, A2, A3: Integer; B: Byte; const S: AnsiString);
var T: Pointer;
begin
  T := Pointer(S);
  if dep_008351CC(dep_00705944.F4C.F88) <> nil then
    if dep_0040BE30(T, 'svgMusic') then
      dep_008351CC(dep_00705944.F4C.F88).dep_005167D8(2, nil, B)
    else if dep_0040BE30(T, 'svgAmbient') then
      dep_008351CC(dep_00705944.F4C.F88).dep_005167D8(1, nil, B)
    else if dep_0040BE30(T, 'svgSFX') then
      dep_008351CC(dep_00705944.F4C.F88).dep_005167D8(0, nil, B)
    else if dep_0040BE30(T, 'svgVoice') then
      dep_008351CC(dep_00705944.F4C.F88).dep_005167D8(4, nil, B)
    else if dep_0040BE30(T, 'svgInterface') then
      dep_008351CC(dep_00705944.F4C.F88).dep_005167D8(3, nil, B);
end;
end.
