unit GB00704758;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW00704758_0 = class;
TV00704758 = class;
TW00704758_2 = class;
TW00704758_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV00704758 = class(TObject)
  Pad0: array[0..631] of Byte;
  F27C: TW00704758_0;
  F280: TW00704758_2;
  function sub_00704758(A: Integer): Integer;
end;
TW00704758_2 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Integer;
end;
implementation
function TV00704758.sub_00704758(A: Integer): Integer;
begin
  if (A >= 0) and (A < F27C.F8) then begin
Result := PA4(F280.F24)^[A];
Exit;
end;
  Result := 0;
end;
end.
