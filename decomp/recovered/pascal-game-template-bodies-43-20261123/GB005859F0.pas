unit GB005859F0;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW005859F0_0 = class;
TV005859F0 = class;
TW005859F0_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV005859F0 = class(TObject)
  F4: TW005859F0_0;
  function sub_005859F0(A: Integer): Integer;
end;
implementation
function TV005859F0.sub_005859F0(A: Integer): Integer;
begin
  Result := PA4(F4.F8)^[A];
end;
end.
