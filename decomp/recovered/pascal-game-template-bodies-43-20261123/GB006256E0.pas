unit GB006256E0;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW006256E0_0 = class;
TV006256E0 = class;
TW006256E0_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV006256E0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW006256E0_0;
  function sub_006256E0(A: Integer): Integer;
end;
implementation
function TV006256E0.sub_006256E0(A: Integer): Integer;
begin
  Result := PA4(FC.F8)^[A];
end;
end.
