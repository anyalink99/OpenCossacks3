unit GB00678760;
interface
type
TW00678760_0 = class;
TW00678760_1 = class;
TW00678760_2 = class;
TW00678760_0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW00678760_2;
end;
TW00678760_1 = class(TObject)
  Pad0: array[0..679] of Byte;
  F2AC: Integer;
end;
TW00678760_2 = class(TObject)
  function dep_00710248: TW00678760_1;
end;
TV00678760 = class(TObject) function sub_00678760(A: Integer; B: Integer; S0: Integer): Integer; end;
function dep_00705944: TW00678760_0;
function dep_007061C8(P0: TObject; P1: Integer): Integer;
implementation
function TW00678760_2.dep_00710248: TW00678760_1;
begin Result := nil; end;
function dep_00705944: TW00678760_0;
begin Result := nil; end;
function dep_007061C8(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
function TV00678760.sub_00678760(A: Integer; B: Integer; S0: Integer): Integer;
var L0: Integer; T0: TW00678760_1;
begin
  L0 := dep_007061C8(dep_00705944, S0);
  T0 := dep_00705944.F4C.dep_00710248;
  T0.F2AC := L0;
  Result := Integer(T0);
end;
end.
