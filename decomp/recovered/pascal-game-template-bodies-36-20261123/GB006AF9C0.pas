unit GB006AF9C0;
interface
type
TW006AF9C0_0 = class;
TW006AF9C0_2 = class;
TW006AF9C0_3 = class;
TW006AF9C0_4 = class;
TW006AF9C0_0 = class(TObject)

end;
TW006AF9C0_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006AF9C0_3;
end;
TW006AF9C0_3 = class(TObject)
  function dep_00710270: Integer;
end;
TW006AF9C0_4 = class(TObject)

end;
TV006AF9C0 = class(TObject) procedure sub_006AF9C0(A: Integer; B: Integer; S0: Byte; S1: TW006AF9C0_4); end;
function dep_004C32FC(P0: TObject; P1: Integer; P2: Integer): TW006AF9C0_0;
function dep_00705944: TW006AF9C0_2;
procedure dep_007AA8AC(P0: Integer; P1: TObject; P2: Byte);
implementation
function TW006AF9C0_3.dep_00710270: Integer;
begin Result := 0; end;
function dep_004C32FC(P0: TObject; P1: Integer; P2: Integer): TW006AF9C0_0;
begin Result := nil; end;
function dep_00705944: TW006AF9C0_2;
begin Result := nil; end;
procedure dep_007AA8AC(P0: Integer; P1: TObject; P2: Byte);
begin end;
procedure TV006AF9C0.sub_006AF9C0(A: Integer; B: Integer; S0: Byte; S1: TW006AF9C0_4);
var L4: TW006AF9C0_0;
begin
  L4 := dep_004C32FC(S1, 0, 0);
  try
dep_007AA8AC(dep_00705944.F4C.dep_00710270, L4, S0);
finally
L4.Free;
end;
end;
end.
