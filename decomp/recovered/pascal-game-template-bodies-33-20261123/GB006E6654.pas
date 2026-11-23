unit GB006E6654;
interface
type
TW006E6654_0 = class;
TW006E6654_0 = class(TObject)
  Pad0: array[0..20] of Byte;
  F19: Byte;
end;
TV006E6654 = class(TObject) function sub_006E6654(A: Integer; B: Integer; S0: Integer): Byte; end;
function dep_00705944: Integer;
function dep_00705FB8(P0: Integer; P1: Integer): TW006E6654_0;
implementation
function dep_00705944: Integer;
begin Result := 0; end;
function dep_00705FB8(P0: Integer; P1: Integer): TW006E6654_0;
begin Result := nil; end;
function TV006E6654.sub_006E6654(A: Integer; B: Integer; S0: Integer): Byte;
var T0: TW006E6654_0;
begin
  T0 := dep_00705FB8(dep_00705944, S0);
  if T0 <> nil then begin
Result := T0.F19;
end else begin
Result := 1;
end;
end;
end.
