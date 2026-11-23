unit GB006577D4;
interface
type
TW006577D4_0 = class;
TW006577D4_1 = class;
TW006577D4_0 = class(TObject)
  Pad0: array[0..123] of Byte;
  F80: TW006577D4_1;
end;
TW006577D4_1 = class(TObject)
  function dep_004EEC64: Integer;
end;
function dep_00705944: Integer;
function dep_00706484(P0: Integer; P1: Integer): TW006577D4_0;
function sub_006577D4(S0: Integer): Integer; stdcall;
implementation
function TW006577D4_1.dep_004EEC64: Integer;
begin Result := 0; end;
function dep_00705944: Integer;
begin Result := 0; end;
function dep_00706484(P0: Integer; P1: Integer): TW006577D4_0;
begin Result := nil; end;
function sub_006577D4(S0: Integer): Integer; stdcall;
var T0: TW006577D4_0;
begin
  T0 := dep_00706484(dep_00705944, S0);
  if (T0 <> nil) and (T0.F80 <> nil) then begin
Result := T0.F80.dep_004EEC64;
end else begin
Result := 0;
end;
end;
end.
