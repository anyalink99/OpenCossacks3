unit GB006E9D4C;
interface
type
TW006E9D4C_0 = class;
TW006E9D4C_1 = class;
TW006E9D4C_0 = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: TW006E9D4C_1;
  F74: Integer;
end;
TW006E9D4C_1 = class(TObject)
  procedure dep_00895878;
end;
TV006E9D4C = class(TObject) function sub_006E9D4C: Integer; end;
function dep_00705944: TW006E9D4C_0;
implementation
procedure TW006E9D4C_1.dep_00895878;
begin end;
function dep_00705944: TW006E9D4C_0;
begin Result := nil; end;
function TV006E9D4C.sub_006E9D4C: Integer;
var T0: TW006E9D4C_0;
begin
  dep_00705944.F70.dep_00895878;
  T0 := dep_00705944;
  T0.F74 := 0;
  Result := Integer(T0);
end;
end.
