unit GB006C43AC;
interface
type
TW006C43AC_0 = class;
TW006C43AC_0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
end;
TV006C43AC = class(TObject) function sub_006C43AC(A: Integer; B: Integer; S0: Integer): Integer; end;
function dep_00705944: Integer;
function dep_0070E9FC(P0: Integer; P1: Integer): TW006C43AC_0;
implementation
function dep_00705944: Integer;
begin Result := 0; end;
function dep_0070E9FC(P0: Integer; P1: Integer): TW006C43AC_0;
begin Result := nil; end;
function TV006C43AC.sub_006C43AC(A: Integer; B: Integer; S0: Integer): Integer;
var T0: TW006C43AC_0;
begin
  if S0 <> 0 then begin
T0 := dep_0070E9FC(dep_00705944, S0);
if T0 <> nil then begin
Result := T0.F14;
Exit;
end;
Result := 0;
end else begin
Result := 0;
end;
end;
end.
