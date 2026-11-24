unit GB006BBDC4;
interface
type
TW006BBDC4_0 = class;
TW006BBDC4_1 = class;
TW006BBDC4_2 = class;
TW006BBDC4_3 = class;
TW006BBDC4_0 = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: TW006BBDC4_1;
  function dep_007101F0: TW006BBDC4_3;
end;
TW006BBDC4_1 = class(TObject)
  function dep_00835268: Integer;
end;
TW006BBDC4_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006BBDC4_0;
end;
TW006BBDC4_3 = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: Integer;
end;
TV006BBDC4 = class(TObject) function sub_006BBDC4: Boolean; end;
function dep_00705944: TW006BBDC4_2;
implementation
function TW006BBDC4_0.dep_007101F0: TW006BBDC4_3;
begin Result := nil; end;
function TW006BBDC4_1.dep_00835268: Integer;
begin Result := 0; end;
function dep_00705944: TW006BBDC4_2;
begin Result := nil; end;
function TV006BBDC4.sub_006BBDC4: Boolean;
var L0: Integer;
begin
  L0 := dep_00705944.F4C.F88.dep_00835268;
  Result := (L0 = dep_00705944.F4C.dep_007101F0.FC0);
end;
end.
