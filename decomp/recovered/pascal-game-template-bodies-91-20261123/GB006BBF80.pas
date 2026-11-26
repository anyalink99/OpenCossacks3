unit GB006BBF80;
interface
type
TW3 = class(TObject)
  procedure dep_005167D8(A: Byte; B: Boolean; C: Byte);
end;
TW7 = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: TObject;
end;
TW6 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW7;
end;
function dep_00705944: TW6;
function dep_008351CC(O: TObject): TW3;
procedure sub_006BBF80(A, B, C: Integer; V: Byte; const Name: AnsiString);
function dep_0040BE30(S1: Pointer; const S2: AnsiString): Boolean;
implementation
function dep_0040BE30(S1: Pointer; const S2: AnsiString): Boolean;
begin Result := False; end;
procedure TW3.dep_005167D8(A: Byte; B: Boolean; C: Byte); begin end;
function dep_00705944: TW6; begin Result := nil; end;
function dep_008351CC(O: TObject): TW3; begin Result := nil; end;
procedure sub_006BBF80(A, B, C: Integer; V: Byte; const Name: AnsiString);
var N: Pointer;
begin
  N := Pointer(Name);
  if dep_008351CC(dep_00705944.F4C.F88) <> nil then
    if dep_0040BE30(N, 'svgMusic') then dep_008351CC(dep_00705944.F4C.F88).dep_005167D8(2, True, V)
    else if dep_0040BE30(N, 'svgAmbient') then dep_008351CC(dep_00705944.F4C.F88).dep_005167D8(1, True, V)
    else if dep_0040BE30(N, 'svgSFX') then dep_008351CC(dep_00705944.F4C.F88).dep_005167D8(0, True, V)
    else if dep_0040BE30(N, 'svgVoice') then dep_008351CC(dep_00705944.F4C.F88).dep_005167D8(4, True, V)
    else if dep_0040BE30(N, 'svgInterface') then dep_008351CC(dep_00705944.F4C.F88).dep_005167D8(3, True, V);
end;
end.
