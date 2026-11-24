unit GB00866B98;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TV00866B98 = class;
TW00866B98_1 = class;
TV00866B98 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00866B98_1;
  function sub_00866B98(A: Integer): Integer;
end;
TW00866B98_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..23] of Byte;
  F24: Integer;
end;
implementation
function TV00866B98.sub_00866B98(A: Integer): Integer;
begin
  if (FC <> nil) and (A >= 0) and (A < FC.F8) then begin
Result := PA4(FC.F24)^[A];
Exit;
end;
  Result := 0;
end;
end.
