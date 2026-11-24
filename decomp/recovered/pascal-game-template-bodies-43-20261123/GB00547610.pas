unit GB00547610;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW00547610_0 = class;
TW00547610_1 = class;
TV00547610 = class;
TW00547610_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TW00547610_1 = class(TObject)
  F4: TW00547610_0;
end;
TV00547610 = class(TObject)
  F4: TW00547610_1;
  function sub_00547610(A: Integer): Integer;
end;
implementation
function TV00547610.sub_00547610(A: Integer): Integer;
begin
  Result := PA4(F4.F4.F8)^[A];
end;
end.
