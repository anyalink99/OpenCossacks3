unit GB00866D3C;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW00866D3C_0 = class;
TV00866D3C = class;
TW00866D3C_2 = class;
TW00866D3C_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00866D3C_2;
end;
TV00866D3C = class(TObject)
  function dep_00866C64: TW00866D3C_0;
  function sub_00866D3C(A: Integer): Integer;
end;
TW00866D3C_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
implementation
function TV00866D3C.dep_00866C64: TW00866D3C_0;
begin Result := nil; end;
function TV00866D3C.sub_00866D3C(A: Integer): Integer;
var T0: TW00866D3C_0;
begin
  T0 := dep_00866C64;
  if (T0.F8 <> nil) and (A >= 0) and (A < T0.F8.FC) then begin
Result := PA4(T0.F8.F8)^[A];
Exit;
end;
  Result := 0;
end;
end.
