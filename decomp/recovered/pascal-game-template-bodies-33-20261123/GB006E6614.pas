unit GB006E6614;
interface
type
TW006E6614_0 = class;
TW006E6614_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Byte;
end;
TV006E6614 = class(TObject) function sub_006E6614(A: Integer; B: Integer; S0: Integer): Byte; end;
function dep_00705944: Integer;
function dep_00705FB8(P0: Integer; P1: Integer): TW006E6614_0;
implementation
function dep_00705944: Integer;
begin Result := 0; end;
function dep_00705FB8(P0: Integer; P1: Integer): TW006E6614_0;
begin Result := nil; end;
function TV006E6614.sub_006E6614(A: Integer; B: Integer; S0: Integer): Byte;
var T0: TW006E6614_0;
begin
  T0 := dep_00705FB8(dep_00705944, S0);
  if T0 <> nil then begin
Result := T0.F18;
end else begin
Result := 1;
end;
end;
end.
