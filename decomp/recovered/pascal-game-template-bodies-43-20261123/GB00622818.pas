unit GB00622818;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW00622818_0 = class;
TV00622818 = class;
TW00622818_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV00622818 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00622818_0;
  function sub_00622818(A: Integer): Integer;
end;
implementation
function TV00622818.sub_00622818(A: Integer): Integer;
begin
  Result := PA4(FC.F8)^[A];
end;
end.
